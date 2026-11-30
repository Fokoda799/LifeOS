import { Injectable, Logger } from '@nestjs/common';
import { Cron } from '@nestjs/schedule';
import { RecurringService } from './recurring.service';

@Injectable()
export class RecurringScheduler {
  private readonly logger = new Logger(RecurringScheduler.name);

  constructor(private readonly recurring: RecurringService) {}

  // Every day at 00:05 UTC. Opening the app also catches up (see POST /money/recurring/run).
  @Cron('5 0 * * *', { name: 'recurring-transactions', timeZone: 'UTC' })
  async handleCron() {
    const created = await this.recurring.runAllDue();
    if (created > 0) {
      this.logger.log(`Created ${created} recurring transaction(s)`);
    }
  }
}
