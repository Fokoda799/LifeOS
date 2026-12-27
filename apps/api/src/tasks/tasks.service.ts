import {
  BadRequestException,
  ConflictException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import {
  MAX_SUBTASKS_PER_TASK,
  nextDueDay,
  MAX_TASKS_PER_USER,
  TASKS_LIST_LIMIT,
  type CreateTaskInput,
  type ListTasksQuery,
  type Task,
  type TaskRecurrence,
  type TaskStatus,
  type TasksResponse,
  type UpdateTaskInput,
} from '@lifeos/shared';
import { PrismaService } from '../prisma/prisma.service';
import {
  fromDbDay,
  toDbDay,
  toLabelDto,
  toProjectDto,
  toTaskDto,
} from './tasks.mapper';

const WITH_LABELS = { labels: { select: { labelId: true } } } as const;

@Injectable()
export class TasksService {
  constructor(private readonly prisma: PrismaService) {}

  /** Top-level tasks only: subtasks are read through `subtasks()`. */
  async list(userId: string, query: ListTasksQuery): Promise<TasksResponse> {
    const rows = await this.prisma.task.findMany({
      where: {
        userId,
        parentId: null,
        ...(query.projectId === 'inbox'
          ? { projectId: null }
          : query.projectId
            ? { projectId: query.projectId }
            : {}),
        ...(query.labelId && { labels: { some: { labelId: query.labelId } } }),
        ...(query.status === 'open' && { completedAt: null }),
        ...(query.status === 'done' && { completedAt: { not: null } }),
      },
      orderBy:
        query.status === 'done'
          ? [{ completedAt: 'desc' }]
          : [
              { completedAt: { sort: 'asc', nulls: 'first' } },
              { dueDate: { sort: 'asc', nulls: 'last' } },
              // Within a day, the most important first.
              { priority: 'desc' },
              { createdAt: 'desc' },
            ],
      include: WITH_LABELS,
      // One extra row tells us whether the list was cut.
      take: TASKS_LIST_LIMIT + 1,
    });
    const truncated = rows.length > TASKS_LIST_LIMIT;
    const page = rows.slice(0, TASKS_LIST_LIMIT);
    const counts = await this.subtaskCounts(
      userId,
      page.map((r: { id: string }) => r.id),
    );
    return {
      tasks: page.map((r: Parameters<typeof toTaskDto>[0]) =>
        toTaskDto(r, counts.get(r.id)),
      ),
      truncated,
    };
  }

  async subtasks(userId: string, parentId: string): Promise<Task[]> {
    await this.getOwned(userId, parentId);
    const rows = await this.prisma.task.findMany({
      where: { userId, parentId },
      orderBy: { createdAt: 'asc' },
      take: MAX_SUBTASKS_PER_TASK,
    });
    return rows.map((r: Parameters<typeof toTaskDto>[0]) => toTaskDto(r));
  }

  async create(userId: string, input: CreateTaskInput): Promise<Task> {
    const count = await this.prisma.task.count({ where: { userId } });
    if (count >= MAX_TASKS_PER_USER) {
      throw new ConflictException(
        `You can have up to ${MAX_TASKS_PER_USER} tasks.`,
      );
    }

    if (input.recurrence && !input.dueDate) {
      throw new BadRequestException('A repeating task needs a due date.');
    }
    if (input.parentId) {
      if (input.recurrence) {
        throw new BadRequestException('A subtask cannot repeat.');
      }
      // A subtask: a title and notes, in a top-level task of the user's own.
      const parent = await this.prisma.task.findFirst({
        where: { id: input.parentId, userId, parentId: null },
        select: { id: true },
      });
      if (!parent) throw new NotFoundException('Task not found');
      const siblings = await this.prisma.task.count({
        where: { userId, parentId: input.parentId },
      });
      if (siblings >= MAX_SUBTASKS_PER_TASK) {
        throw new ConflictException(
          `A task can have up to ${MAX_SUBTASKS_PER_TASK} subtasks.`,
        );
      }
      const row = await this.prisma.task.create({
        data: {
          userId,
          parentId: input.parentId,
          title: input.title,
          notes: input.notes || null,
        },
      });
      return toTaskDto(row);
    }

    if (input.projectId) await this.assertProject(userId, input.projectId);
    const labelIds = [...new Set(input.labelIds ?? [])];
    if (labelIds.length) await this.assertLabels(userId, labelIds);
    const row = await this.prisma.task.create({
      data: {
        userId,
        title: input.title,
        notes: input.notes || null,
        projectId: input.projectId ?? null,
        dueDate: input.dueDate ? toDbDay(input.dueDate) : null,
        priority: input.priority ?? 0,
        recurrence: input.recurrence ?? null,
        ...(labelIds.length && {
          labels: { create: labelIds.map((labelId) => ({ labelId })) },
        }),
      },
      include: WITH_LABELS,
    });
    return toTaskDto(row);
  }

  async update(
    userId: string,
    id: string,
    input: UpdateTaskInput,
  ): Promise<Task> {
    const existing = await this.getOwned(userId, id);
    const { completed, status, recurrence, notes, dueDate, labelIds, ...rest } =
      input;

    if (
      existing.parentId &&
      (rest.projectId !== undefined ||
        rest.priority !== undefined ||
        dueDate !== undefined ||
        recurrence !== undefined ||
        labelIds !== undefined)
    ) {
      throw new BadRequestException(
        'A subtask only has a title, notes and a done state.',
      );
    }
    if (existing.parentId && status !== undefined) {
      throw new BadRequestException(
        'A subtask only has a title, notes and a done state.',
      );
    }
    if (completed !== undefined && status !== undefined) {
      throw new BadRequestException(
        'Send either completed or status, not both.',
      );
    }
    const nextRecurrence =
      recurrence !== undefined ? recurrence : existing.recurrence;
    const nextDue =
      dueDate !== undefined
        ? dueDate
        : existing.dueDate
          ? fromDbDay(existing.dueDate)
          : null;
    if (nextRecurrence && !nextDue) {
      throw new BadRequestException('A repeating task needs a due date.');
    }
    if (input.projectId) await this.assertProject(userId, input.projectId);
    const labels = labelIds ? [...new Set(labelIds)] : undefined;
    if (labels?.length) await this.assertLabels(userId, labels);

    const data = {
      ...rest,
      ...(notes !== undefined && { notes: notes || null }),
      ...(dueDate !== undefined && {
        dueDate: dueDate ? toDbDay(dueDate) : null,
      }),
      ...(recurrence !== undefined && { recurrence }),
      ...this.completion(existing, completed, status),
    };
    // Finishing a repeating task starts the next one. The status guard makes a double click
    // (two requests at once) finish it, and so spawn the next one, only once.
    const finishing = data.status === 'done' && existing.status !== 'done';
    const where = finishing
      ? { id, userId, status: { not: 'done' as const } }
      : { id, userId };
    let changed = 1;
    if (labels) {
      const [result] = await this.prisma.$transaction([
        this.prisma.task.updateMany({ where, data }),
        this.prisma.taskLabelLink.deleteMany({ where: { taskId: id } }),
        this.prisma.taskLabelLink.createMany({
          data: labels.map((labelId) => ({ taskId: id, labelId })),
        }),
      ]);
      changed = result?.count ?? 1;
    } else {
      changed = (await this.prisma.task.updateMany({ where, data })).count;
    }

    const row = await this.getOwned(userId, id);
    if (finishing && changed === 1 && row.recurrence && row.dueDate) {
      await this.spawnNext(userId, row);
    }
    const counts = await this.subtaskCounts(userId, [id]);
    return toTaskDto(row, counts.get(id));
  }

  /** Also deletes its subtasks (the foreign key cascades). */
  async remove(userId: string, id: string): Promise<void> {
    await this.getOwned(userId, id);
    await this.prisma.task.deleteMany({ where: { id, userId } });
  }

  async removeAllForUser(userId: string): Promise<void> {
    await this.prisma.task.deleteMany({ where: { userId } });
  }

  /** Everything the user stored, for "download my data". */
  async exportAll(userId: string) {
    const [projects, labels, tasks] = await Promise.all([
      this.prisma.taskProject.findMany({
        where: { userId },
        orderBy: { createdAt: 'asc' },
      }),
      this.prisma.taskLabel.findMany({
        where: { userId },
        orderBy: { createdAt: 'asc' },
      }),
      this.prisma.task.findMany({
        where: { userId },
        orderBy: { createdAt: 'asc' },
        include: WITH_LABELS,
      }),
    ]);
    return {
      projects: projects.map((p: Parameters<typeof toProjectDto>[0]) => ({
        id: p.id,
        name: p.name,
        color: p.color,
        archivedAt: p.archivedAt?.toISOString() ?? null,
        createdAt: p.createdAt.toISOString(),
      })),
      labels: labels.map((l: Parameters<typeof toLabelDto>[0]) =>
        toLabelDto(l),
      ),
      tasks: tasks.map((t: Parameters<typeof toTaskDto>[0]) => toTaskDto(t)),
    };
  }

  /** The next copy of a repeating task that was just finished: same details, next due day, not done. */
  private async spawnNext(
    userId: string,
    done: {
      title: string;
      notes: string | null;
      projectId: string | null;
      dueDate: Date | null;
      priority: number;
      recurrence: TaskRecurrence | null;
      labels?: { labelId: string }[];
    },
  ) {
    if (!done.recurrence || !done.dueDate) return;
    const count = await this.prisma.task.count({ where: { userId } });
    if (count >= MAX_TASKS_PER_USER) return;
    const today = new Date().toISOString().slice(0, 10);
    const labelIds = (done.labels ?? []).map((l) => l.labelId);
    await this.prisma.task.create({
      data: {
        userId,
        title: done.title,
        notes: done.notes,
        projectId: done.projectId,
        priority: done.priority,
        recurrence: done.recurrence,
        dueDate: toDbDay(
          nextDueDay(
            fromDbDay(done.dueDate),
            done.recurrence as 'daily',
            today,
          ),
        ),
        ...(labelIds.length && {
          labels: { create: labelIds.map((labelId) => ({ labelId })) },
        }),
      },
    });
  }

  /**
   * `status` and `completedAt` always move together: done <=> completed.
   * Completing a done task again keeps its original time.
   */
  private completion(
    existing: { status: string; completedAt: Date | null },
    completed: boolean | undefined,
    status: TaskStatus | undefined,
  ) {
    const next: TaskStatus | undefined =
      status ??
      (completed === undefined
        ? undefined
        : completed
          ? 'done'
          : existing.status === 'done'
            ? 'todo'
            : (existing.status as TaskStatus));
    if (next === undefined) return {};
    return {
      status: next,
      completedAt:
        next === 'done' ? (existing.completedAt ?? new Date()) : null,
    };
  }

  private async subtaskCounts(userId: string, parentIds: string[]) {
    const counts = new Map<string, { total: number; done: number }>();
    if (parentIds.length === 0) return counts;
    const rows: { parentId: string | null; completedAt: Date | null }[] =
      await this.prisma.task.findMany({
        where: { userId, parentId: { in: parentIds } },
        select: { parentId: true, completedAt: true },
      });
    for (const { parentId, completedAt } of rows) {
      if (!parentId) continue;
      const c = counts.get(parentId) ?? { total: 0, done: 0 };
      c.total += 1;
      if (completedAt) c.done += 1;
      counts.set(parentId, c);
    }
    return counts;
  }

  private async getOwned(userId: string, id: string) {
    const row = await this.prisma.task.findFirst({
      where: { id, userId },
      include: WITH_LABELS,
    });
    if (!row) throw new NotFoundException('Task not found');
    return row;
  }

  /** A task may only be filed in one of the user's own projects. */
  private async assertProject(userId: string, projectId: string) {
    const found = await this.prisma.taskProject.findFirst({
      where: { id: projectId, userId },
      select: { id: true },
    });
    if (!found) throw new NotFoundException('Project not found');
  }

  /** ...and only given the user's own labels. */
  private async assertLabels(userId: string, labelIds: string[]) {
    const found = await this.prisma.taskLabel.count({
      where: { id: { in: labelIds }, userId },
    });
    if (found !== labelIds.length)
      throw new NotFoundException('Label not found');
  }
}
