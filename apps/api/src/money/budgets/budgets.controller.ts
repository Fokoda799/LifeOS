import {
  Body,
  Controller,
  Delete,
  Get,
  HttpCode,
  Param,
  Put,
  Query,
} from '@nestjs/common';
import {
  ApiBearerAuth,
  ApiCookieAuth,
  ApiQuery,
  ApiTags,
} from '@nestjs/swagger';
import {
  budgetHistoryQuerySchema,
  budgetHistorySchema,
  budgetIdSchema,
  budgetSchema,
  budgetsResponseSchema,
  listBudgetsQuerySchema,
  removeBudgetQuerySchema,
  setBudgetSchema,
  type BudgetHistoryQuery,
  type ListBudgetsQuery,
  type RemoveBudgetQuery,
  type SetBudgetInput,
} from '@lifeos/shared';
import { CurrentUser } from '../../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../../common/openapi';
import { ZodValidationPipe } from '../../common/zod-validation.pipe';
import { RequireTool } from '../../users/tools/tool-access';
import { BudgetsService } from './budgets.service';

@ApiTags('money')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('money')
@Controller('money/budgets')
export class BudgetsController {
  constructor(private readonly budgets: BudgetsService) {}

  @Get()
  @ApiQuery({ name: 'month', required: true, description: 'YYYY-MM' })
  @ZodResponse(200, budgetsResponseSchema)
  @ApiErrors(400, 401, 403)
  list(
    @CurrentUser() user: { id: string },
    @Query(new ZodValidationPipe(listBudgetsQuerySchema))
    query: ListBudgetsQuery,
  ) {
    return this.budgets.list(user.id, query.month);
  }

  @Get('history')
  @ApiQuery({
    name: 'month',
    required: true,
    description: 'Last month to include, YYYY-MM',
  })
  @ApiQuery({
    name: 'months',
    required: false,
    description: '1 to 12, default 6',
  })
  @ZodResponse(200, budgetHistorySchema)
  @ApiErrors(400, 401, 403)
  history(
    @CurrentUser() user: { id: string },
    @Query(new ZodValidationPipe(budgetHistoryQuerySchema))
    query: BudgetHistoryQuery,
  ) {
    return this.budgets.history(user.id, query);
  }

  @Put()
  @ZodBody(setBudgetSchema)
  @ZodResponse(200, budgetSchema)
  @ApiErrors(400, 401, 403, 404, 409)
  set(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(setBudgetSchema)) body: SetBudgetInput,
  ) {
    return this.budgets.set(user.id, body);
  }

  @Delete(':id')
  @HttpCode(204)
  @ApiQuery({
    name: 'from',
    required: true,
    description: 'First month without the budget, YYYY-MM',
  })
  @ApiErrors(400, 401, 403, 404)
  async remove(
    @CurrentUser() user: { id: string },
    @Param('id', new ZodValidationPipe(budgetIdSchema)) id: string,
    @Query(new ZodValidationPipe(removeBudgetQuerySchema))
    query: RemoveBudgetQuery,
  ) {
    await this.budgets.remove(user.id, id, query.from);
  }
}
