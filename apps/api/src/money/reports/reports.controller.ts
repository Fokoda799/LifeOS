import { Controller, Get, Query } from '@nestjs/common';
import {
  ApiBearerAuth,
  ApiCookieAuth,
  ApiQuery,
  ApiTags,
} from '@nestjs/swagger';
import {
  categoryReportQuerySchema,
  categoryReportSchema,
  monthlyReportQuerySchema,
  monthlyReportSchema,
  type CategoryReportQuery,
  type MonthlyReportQuery,
} from '@lifeos/shared';
import { CurrentUser } from '../../auth/current-user.decorator';
import { ApiErrors, ZodResponse } from '../../common/openapi';
import { ZodValidationPipe } from '../../common/zod-validation.pipe';
import { RequireTool } from '../../users/tools/tool-access';
import { ReportsService } from './reports.service';

@ApiTags('money')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('money')
@Controller('money/reports')
export class ReportsController {
  constructor(private readonly reports: ReportsService) {}

  @Get('monthly')
  @ApiQuery({
    name: 'to',
    required: false,
    description: 'YYYY-MM, default this month',
  })
  @ApiQuery({
    name: 'months',
    required: false,
    description: '1 to 24, default 12',
  })
  @ZodResponse(200, monthlyReportSchema)
  @ApiErrors(400, 401, 403)
  monthly(
    @CurrentUser() user: { id: string },
    @Query(new ZodValidationPipe(monthlyReportQuerySchema))
    query: MonthlyReportQuery,
  ) {
    return this.reports.monthly(user.id, query);
  }

  @Get('categories')
  @ApiQuery({ name: 'type', required: false, enum: ['income', 'expense'] })
  @ApiQuery({ name: 'from', required: false, description: 'YYYY-MM-DD' })
  @ApiQuery({ name: 'to', required: false, description: 'YYYY-MM-DD' })
  @ZodResponse(200, categoryReportSchema)
  @ApiErrors(400, 401, 403)
  categories(
    @CurrentUser() user: { id: string },
    @Query(new ZodValidationPipe(categoryReportQuerySchema))
    query: CategoryReportQuery,
  ) {
    return this.reports.categories(user.id, query);
  }
}
