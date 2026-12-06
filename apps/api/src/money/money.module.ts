import { Module } from '@nestjs/common';
import { UsersModule } from '../users/users.module';
import { AccountsController } from './accounts/accounts.controller';
import { AccountsService } from './accounts/accounts.service';
import { BackupController } from './backup/backup.controller';
import { BackupRegistry } from './backup/backup-registry';
import { BackupService } from './backup/backup.service';
import { AccountsSection } from './backup/sections/accounts.section';
import { BudgetsSection } from './backup/sections/budgets.section';
import { CategoriesSection } from './backup/sections/categories.section';
import { GoalsSection } from './backup/sections/goals.section';
import { RecurringSection } from './backup/sections/recurring.section';
import { TransactionsSection } from './backup/sections/transactions.section';
import { BudgetsController } from './budgets/budgets.controller';
import { BudgetsService } from './budgets/budgets.service';
import { GoalsController } from './goals/goals.controller';
import { GoalsService } from './goals/goals.service';
import { MoneyDataPurger } from './money-data-purger';
import { CategoriesController } from './categories/categories.controller';
import { CategoriesService } from './categories/categories.service';
import { RatesController } from './rates/rates.controller';
import { RatesService } from './rates/rates.service';
import { RatesSection } from './backup/sections/rates.section';
import { RecurringController } from './recurring/recurring.controller';
import { RecurringScheduler } from './recurring/recurring.scheduler';
import { RecurringService } from './recurring/recurring.service';
import { ReportsController } from './reports/reports.controller';
import { ReportsService } from './reports/reports.service';
import { TransactionsController } from './transactions/transactions.controller';
import { TransactionsService } from './transactions/transactions.service';

@Module({
  imports: [UsersModule],
  controllers: [
    AccountsController,
    CategoriesController,
    TransactionsController,
    BudgetsController,
    RecurringController,
    GoalsController,
    ReportsController,
    BackupController,
    RatesController,
  ],
  providers: [
    AccountsService,
    MoneyDataPurger,
    CategoriesService,
    TransactionsService,
    BudgetsService,
    RecurringService,
    RecurringScheduler,
    GoalsService,
    ReportsService,
    RatesService,
    BackupRegistry,
    BackupService,
    // A new Money table = one more section here (and its file in backup/sections).
    RatesSection,
    AccountsSection,
    CategoriesSection,
    GoalsSection,
    BudgetsSection,
    TransactionsSection,
    RecurringSection,
  ],
})
export class MoneyModule {}
