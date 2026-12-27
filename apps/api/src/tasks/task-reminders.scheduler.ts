import { Injectable, Logger, OnModuleInit, Optional } from '@nestjs/common';
import { Cron } from '@nestjs/schedule';
import { CronRegistry } from '../common/cron';
import { TaskRemindersService } from './task-reminders.service';

@Injectable()
export class TaskRemindersScheduler implements OnModuleInit {
  private readonly logger = new Logger(TaskRemindersScheduler.name);

  constructor(
    private readonly reminders: TaskRemindersService,
    @Optional() private readonly cron?: CronRegistry,
  ) {}

  onModuleInit() {
    // Also reachable as GET /api/v1/cron/task-reminders for hosts without a long-running process.
    this.cron?.register('task-reminders', () => this.handleCron());
  }

  // Every day at 07:00 UTC.
  @Cron('0 7 * * *', { name: 'task-reminders', timeZone: 'UTC' })
  async handleCron() {
    const sent = await this.reminders.sendDigests();
    if (sent > 0) this.logger.log(`Sent ${sent} task reminder email(s)`);
    return { sent };
  }
}
