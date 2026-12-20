import { Injectable, Logger, OnModuleInit, Optional } from '@nestjs/common';
import { Cron } from '@nestjs/schedule';
import { CronRegistry } from '../../common/cron';
import { RecurringService } from './recurring.service';

@Injectable()
export class RecurringScheduler implements OnModuleInit {
  private readonly logger = new Logger(RecurringScheduler.name);

  constructor(
    private readonly recurring: RecurringService,
    @Optional() private readonly cron?: CronRegistry,
  ) {}

  onModuleInit() {
    // Also reachable as GET /api/v1/cron/recurring for hosts without a long-running process.
    this.cron?.register('recurring', () => this.handleCron());
  }

  // Every day at 00:05 UTC. Opening the app also catches up (see POST /money/recurring/run).
  @Cron('5 0 * * *', { name: 'recurring-transactions', timeZone: 'UTC' })
  async handleCron() {
    const created = await this.recurring.runAllDue();
    if (created > 0) {
      this.logger.log(`Created ${created} recurring transaction(s)`);
    }
  }
}
