import {
  ConflictException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import {
  MAX_LABELS_PER_USER,
  type CreateLabelInput,
  type Label,
  type UpdateLabelInput,
} from '@lifeos/shared';
import { PrismaService } from '../prisma/prisma.service';
import { toLabelDto } from './tasks.mapper';

@Injectable()
export class LabelsService {
  constructor(private readonly prisma: PrismaService) {}

  async list(userId: string): Promise<Label[]> {
    const rows = await this.prisma.taskLabel.findMany({
      where: { userId },
      orderBy: { name: 'asc' },
    });
    return rows.map((r: Parameters<typeof toLabelDto>[0]) => toLabelDto(r));
  }

  async create(userId: string, input: CreateLabelInput): Promise<Label> {
    const count = await this.prisma.taskLabel.count({ where: { userId } });
    if (count >= MAX_LABELS_PER_USER) {
      throw new ConflictException(
        `You can have up to ${MAX_LABELS_PER_USER} labels.`,
      );
    }
    const row = await this.prisma.taskLabel.create({
      data: { userId, name: input.name, color: input.color ?? 'slate' },
    });
    return toLabelDto(row);
  }

  async update(
    userId: string,
    id: string,
    input: UpdateLabelInput,
  ): Promise<Label> {
    await this.getOwned(userId, id);
    await this.prisma.taskLabel.updateMany({
      where: { id, userId },
      data: input,
    });
    return toLabelDto(await this.getOwned(userId, id));
  }

  /** Removes the label from every task that had it (the link rows cascade). */
  async remove(userId: string, id: string): Promise<void> {
    await this.getOwned(userId, id);
    await this.prisma.taskLabel.deleteMany({ where: { id, userId } });
  }

  async removeAllForUser(userId: string): Promise<void> {
    await this.prisma.taskLabel.deleteMany({ where: { userId } });
  }

  private async getOwned(userId: string, id: string) {
    const row = await this.prisma.taskLabel.findFirst({
      where: { id, userId },
    });
    if (!row) throw new NotFoundException('Label not found');
    return row;
  }
}
