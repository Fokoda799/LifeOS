import { Injectable, Logger } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import type { Env } from '../config/env';
import { MailService } from '../mail/mail.service';
import type { MailLocale } from '../mail/templates';
import { PrismaService } from '../prisma/prisma.service';
import { DIGEST_MAX_TASKS, renderTaskDigest } from './task-digest-mail';
import { fromDbDay, toDbDay } from './tasks.mapper';

const BATCH = 100;
const LOCALES: readonly string[] = ['en', 'fr', 'ar'];

@Injectable()
export class TaskRemindersService {
  private readonly logger = new Logger(TaskRemindersService.name);

  constructor(
    private readonly prisma: PrismaService,
    private readonly mail: MailService,
    private readonly config: ConfigService<Env, true>,
  ) {}

  /** One email per opted-in user who has something due today (UTC) or overdue. Safe to run twice a day. */
  async sendDigests(now = new Date()): Promise<number> {
    const today = now.toISOString().slice(0, 10);
    const todayDb = toDbDay(today);
    const webOrigin = this.config.get('WEB_ORIGIN', { infer: true });
    let sent = 0;
    let cursor: string | undefined;

    for (;;) {
      const batch = await this.prisma.taskSettings.findMany({
        where: {
          emailReminders: true,
          OR: [{ lastReminderOn: null }, { lastReminderOn: { lt: todayDb } }],
        },
        orderBy: { userId: 'asc' },
        take: BATCH,
        ...(cursor && { cursor: { userId: cursor }, skip: 1 }),
      });
      if (batch.length === 0) break;
      cursor = batch[batch.length - 1].userId;

      const users = await this.prisma.user.findMany({
        where: { id: { in: batch.map((b: { userId: string }) => b.userId) } },
        select: { id: true, email: true, locale: true },
      });
      for (const user of users as {
        id: string;
        email: string;
        locale: string;
      }[]) {
        try {
          const due = await this.prisma.task.findMany({
            where: {
              userId: user.id,
              parentId: null,
              completedAt: null,
              dueDate: { lte: todayDb },
            },
            orderBy: [{ dueDate: 'asc' }, { priority: 'desc' }],
            select: { title: true, dueDate: true },
            take: DIGEST_MAX_TASKS + 1,
          });
          if (due.length === 0) continue;
          const locale = (
            LOCALES.includes(user.locale) ? user.locale : 'en'
          ) as MailLocale;
          const mail = renderTaskDigest({
            locale,
            webOrigin,
            today,
            tasks: due
              .slice(0, DIGEST_MAX_TASKS)
              .map((x: { title: string; dueDate: Date | null }) => ({
                title: x.title,
                dueDate: fromDbDay(x.dueDate as Date),
              })),
            more: due.length > DIGEST_MAX_TASKS,
          });
          this.mail.send({ to: user.email, ...mail });
          await this.prisma.taskSettings.update({
            where: { userId: user.id },
            data: { lastReminderOn: todayDb },
          });
          sent += 1;
        } catch (error) {
          // One broken account must not stop everyone else's reminder.
          this.logger.error(
            `Reminder for a user failed: ${error instanceof Error ? error.message : String(error)}`,
          );
        }
      }
    }
    return sent;
  }
}
