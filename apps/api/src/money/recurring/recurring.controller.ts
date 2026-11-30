import {
  Body,
  Controller,
  Delete,
  Get,
  HttpCode,
  Param,
  Patch,
  Post,
} from '@nestjs/common';
import { ApiBearerAuth, ApiCookieAuth, ApiTags } from '@nestjs/swagger';
import {
  createRecurringSchema,
  recurringIdSchema,
  recurringListSchema,
  recurringSchema,
  runRecurringResultSchema,
  updateRecurringSchema,
  type CreateRecurringInput,
  type UpdateRecurringInput,
} from '@lifeos/shared';
import { CurrentUser } from '../../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../../common/openapi';
import { ZodValidationPipe } from '../../common/zod-validation.pipe';
import { RequireTool } from '../../users/tools/tool-access';
import { RecurringService } from './recurring.service';

const idPipe = new ZodValidationPipe(recurringIdSchema);

@ApiTags('money')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('money')
@Controller('money/recurring')
export class RecurringController {
  constructor(private readonly recurring: RecurringService) {}

  @Get()
  @ZodResponse(200, recurringListSchema)
  @ApiErrors(401, 403)
  list(@CurrentUser() user: { id: string }) {
    return this.recurring.list(user.id);
  }

  /** Creates anything that is due now. The app calls it on open so nothing waits for the daily job. */
  @Post('run')
  @HttpCode(200)
  @ZodResponse(200, runRecurringResultSchema)
  @ApiErrors(401, 403)
  async run(@CurrentUser() user: { id: string }) {
    return { created: await this.recurring.runDue(user.id) };
  }

  @Post()
  @ZodBody(createRecurringSchema)
  @ZodResponse(201, recurringSchema)
  @ApiErrors(400, 401, 403, 404, 409)
  create(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(createRecurringSchema))
    body: CreateRecurringInput,
  ) {
    return this.recurring.create(user.id, body);
  }

  @Patch(':id')
  @ZodBody(updateRecurringSchema)
  @ZodResponse(200, recurringSchema)
  @ApiErrors(400, 401, 403, 404, 409)
  update(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
    @Body(new ZodValidationPipe(updateRecurringSchema))
    body: UpdateRecurringInput,
  ) {
    return this.recurring.update(user.id, id, body);
  }

  @Delete(':id')
  @HttpCode(204)
  @ApiErrors(401, 403, 404)
  async remove(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
  ) {
    await this.recurring.remove(user.id, id);
  }
}
