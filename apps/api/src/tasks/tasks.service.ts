import {
  ConflictException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import {
  MAX_TASKS_PER_USER,
  TASKS_LIST_LIMIT,
  type CreateTaskInput,
  type ListTasksQuery,
  type Task,
  type TasksResponse,
  type UpdateTaskInput,
} from '@lifeos/shared';
import { PrismaService } from '../prisma/prisma.service';
import { toDbDay, toProjectDto, toTaskDto } from './tasks.mapper';

@Injectable()
export class TasksService {
  constructor(private readonly prisma: PrismaService) {}

  async list(userId: string, query: ListTasksQuery): Promise<TasksResponse> {
    const rows = await this.prisma.task.findMany({
      where: {
        userId,
        ...(query.projectId === 'inbox'
          ? { projectId: null }
          : query.projectId
            ? { projectId: query.projectId }
            : {}),
        ...(query.status === 'open' && { completedAt: null }),
        ...(query.status === 'done' && { completedAt: { not: null } }),
      },
      orderBy:
        query.status === 'done'
          ? [{ completedAt: 'desc' }]
          : [
              { completedAt: { sort: 'asc', nulls: 'first' } },
              { dueDate: { sort: 'asc', nulls: 'last' } },
              { createdAt: 'desc' },
            ],
      // One extra row tells us whether the list was cut.
      take: TASKS_LIST_LIMIT + 1,
    });
    const truncated = rows.length > TASKS_LIST_LIMIT;
    return {
      tasks: rows.slice(0, TASKS_LIST_LIMIT).map(toTaskDto),
      truncated,
    };
  }

  async create(userId: string, input: CreateTaskInput): Promise<Task> {
    const count = await this.prisma.task.count({ where: { userId } });
    if (count >= MAX_TASKS_PER_USER) {
      throw new ConflictException(
        `You can have up to ${MAX_TASKS_PER_USER} tasks.`,
      );
    }
    if (input.projectId) await this.assertProject(userId, input.projectId);
    const row = await this.prisma.task.create({
      data: {
        userId,
        title: input.title,
        notes: input.notes || null,
        projectId: input.projectId ?? null,
        dueDate: input.dueDate ? toDbDay(input.dueDate) : null,
      },
    });
    return toTaskDto(row);
  }

  async update(
    userId: string,
    id: string,
    input: UpdateTaskInput,
  ): Promise<Task> {
    const existing = await this.getOwned(userId, id);
    if (input.projectId) await this.assertProject(userId, input.projectId);
    const { completed, notes, dueDate, ...rest } = input;
    await this.prisma.task.updateMany({
      where: { id, userId },
      data: {
        ...rest,
        ...(notes !== undefined && { notes: notes || null }),
        ...(dueDate !== undefined && {
          dueDate: dueDate ? toDbDay(dueDate) : null,
        }),
        // Completing a done task again keeps its original time.
        ...(completed !== undefined && {
          completedAt: completed ? (existing.completedAt ?? new Date()) : null,
        }),
      },
    });
    return toTaskDto(await this.getOwned(userId, id));
  }

  async remove(userId: string, id: string): Promise<void> {
    await this.getOwned(userId, id);
    await this.prisma.task.deleteMany({ where: { id, userId } });
  }

  async removeAllForUser(userId: string): Promise<void> {
    await this.prisma.task.deleteMany({ where: { userId } });
  }

  /** Everything the user stored, for "download my data". */
  async exportAll(userId: string) {
    const [projects, tasks] = await Promise.all([
      this.prisma.taskProject.findMany({
        where: { userId },
        orderBy: { createdAt: 'asc' },
      }),
      this.prisma.task.findMany({
        where: { userId },
        orderBy: { createdAt: 'asc' },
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
      tasks: tasks.map(toTaskDto),
    };
  }

  private async getOwned(userId: string, id: string) {
    const row = await this.prisma.task.findFirst({ where: { id, userId } });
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
}
