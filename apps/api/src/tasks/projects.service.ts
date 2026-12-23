import {
  ConflictException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import {
  MAX_PROJECTS_PER_USER,
  type CreateProjectInput,
  type Project,
  type UpdateProjectInput,
} from '@lifeos/shared';
import { PrismaService } from '../prisma/prisma.service';
import { toProjectDto } from './tasks.mapper';

@Injectable()
export class ProjectsService {
  constructor(private readonly prisma: PrismaService) {}

  async list(userId: string): Promise<Project[]> {
    const [rows, open] = await Promise.all([
      this.prisma.taskProject.findMany({
        where: { userId },
        orderBy: { createdAt: 'asc' },
      }),
      this.prisma.task.groupBy({
        by: ['projectId'],
        where: { userId, completedAt: null, projectId: { not: null } },
        _count: { _all: true },
      }),
    ]);
    const counts = new Map<string | null, number>(
      open.map((g: { projectId: string | null; _count: { _all: number } }) => [
        g.projectId,
        g._count._all,
      ]),
    );
    return rows.map((r: Parameters<typeof toProjectDto>[0]) =>
      toProjectDto(r, counts.get(r.id) ?? 0),
    );
  }

  async create(userId: string, input: CreateProjectInput): Promise<Project> {
    const count = await this.prisma.taskProject.count({ where: { userId } });
    if (count >= MAX_PROJECTS_PER_USER) {
      throw new ConflictException(
        `You can have up to ${MAX_PROJECTS_PER_USER} projects.`,
      );
    }
    const row = await this.prisma.taskProject.create({
      data: { userId, name: input.name, color: input.color ?? 'teal' },
    });
    return toProjectDto(row);
  }

  async update(
    userId: string,
    id: string,
    input: UpdateProjectInput,
  ): Promise<Project> {
    await this.getOwned(userId, id);
    const { archived, ...rest } = input;
    await this.prisma.taskProject.updateMany({
      where: { id, userId },
      data: {
        ...rest,
        ...(archived !== undefined && {
          archivedAt: archived ? new Date() : null,
        }),
      },
    });
    const projects = await this.list(userId);
    return projects.find((p) => p.id === id) as Project;
  }

  /** Deletes the project and every task in it (the foreign key cascades). */
  async remove(userId: string, id: string): Promise<void> {
    await this.getOwned(userId, id);
    await this.prisma.taskProject.deleteMany({ where: { id, userId } });
  }

  async removeAllForUser(userId: string): Promise<void> {
    await this.prisma.taskProject.deleteMany({ where: { userId } });
  }

  private async getOwned(userId: string, id: string) {
    const row = await this.prisma.taskProject.findFirst({
      where: { id, userId },
    });
    if (!row) throw new NotFoundException('Project not found');
    return row;
  }
}
