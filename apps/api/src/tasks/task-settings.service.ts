import { Injectable } from '@nestjs/common';
import type { TaskSettings, UpdateTaskSettingsInput } from '@lifeos/shared';
import { PrismaService } from '../prisma/prisma.service';

@Injectable()
export class TaskSettingsService {
  constructor(private readonly prisma: PrismaService) {}

  async get(userId: string): Promise<TaskSettings> {
    const row = await this.prisma.taskSettings.findUnique({
      where: { userId },
    });
    return { emailReminders: row?.emailReminders ?? false };
  }

  async update(
    userId: string,
    input: UpdateTaskSettingsInput,
  ): Promise<TaskSettings> {
    const row = await this.prisma.taskSettings.upsert({
      where: { userId },
      create: { userId, emailReminders: input.emailReminders },
      update: { emailReminders: input.emailReminders },
    });
    return { emailReminders: row.emailReminders };
  }

  async exportOne(userId: string) {
    return this.get(userId);
  }

  async removeAllForUser(userId: string): Promise<void> {
    await this.prisma.taskSettings.deleteMany({ where: { userId } });
  }
}
