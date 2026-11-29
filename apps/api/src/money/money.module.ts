import { Module } from '@nestjs/common';
import { UsersModule } from '../users/users.module';
import { AccountsController } from './accounts/accounts.controller';
import { AccountsService } from './accounts/accounts.service';
import { BudgetsController } from './budgets/budgets.controller';
import { BudgetsService } from './budgets/budgets.service';
import { MoneyDataPurger } from './money-data-purger';
import { CategoriesController } from './categories/categories.controller';
import { CategoriesService } from './categories/categories.service';
import { TransactionsController } from './transactions/transactions.controller';
import { TransactionsService } from './transactions/transactions.service';

@Module({
  imports: [UsersModule],
  controllers: [
    AccountsController,
    CategoriesController,
    TransactionsController,
    BudgetsController,
  ],
  providers: [
    AccountsService,
    MoneyDataPurger,
    CategoriesService,
    TransactionsService,
    BudgetsService,
  ],
})
export class MoneyModule {}
