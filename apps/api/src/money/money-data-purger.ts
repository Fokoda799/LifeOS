import { Injectable, OnModuleInit } from '@nestjs/common';
import {
  ToolDataRegistry,
  type ToolDataPurger,
} from '../users/tools/tool-data';
import { BackupService } from './backup/backup.service';
import { AccountsService } from './accounts/accounts.service';
import { CategoriesService } from './categories/categories.service';
import { BudgetsService } from './budgets/budgets.service';
import { GoalsService } from './goals/goals.service';
import { RatesService } from './rates/rates.service';
import { RecurringService } from './recurring/recurring.service';
import { TransactionsService } from './transactions/transactions.service';

@Injectable()
export class MoneyDataPurger implements ToolDataPurger, OnModuleInit {
  readonly toolId = 'money' as const;

  constructor(
    private readonly registry: ToolDataRegistry,
    private readonly accounts: AccountsService,
    private readonly categories: CategoriesService,
    private readonly transactions: TransactionsService,
    private readonly budgets: BudgetsService,
    private readonly recurring: RecurringService,
    private readonly goals: GoalsService,
    private readonly rates: RatesService,
    private readonly backup: BackupService,
  ) {}

  onModuleInit() {
    this.registry.register(this);
  }

  /** The same file as Money's own backup, so one format covers both. */
  export(userId: string) {
    return this.backup.export(userId);
  }

  /** Erases everything the user stored in Money. New Money tables go here (children first). */
  async purge(userId: string) {
    // Children first: transactions and recurring rules reference both accounts and categories.
    await this.recurring.removeAllForUser(userId);
    await this.transactions.removeAllForUser(userId);
    await this.budgets.removeAllForUser(userId);
    await this.goals.removeAllForUser(userId);
    await this.categories.removeAllForUser(userId);
    await this.accounts.removeAllForUser(userId);
    await this.rates.removeAllForUser(userId);
  }
}
