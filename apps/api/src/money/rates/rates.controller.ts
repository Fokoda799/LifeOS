import {
  Body,
  Controller,
  Delete,
  Get,
  HttpCode,
  Param,
  Put,
} from '@nestjs/common';
import { ApiBearerAuth, ApiCookieAuth, ApiTags } from '@nestjs/swagger';
import {
  currencySchema,
  exchangeRateSchema,
  ratesResponseSchema,
  setRateSchema,
  type SetRateInput,
} from '@lifeos/shared';
import { CurrentUser } from '../../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../../common/openapi';
import { ZodValidationPipe } from '../../common/zod-validation.pipe';
import { RequireTool } from '../../users/tools/tool-access';
import { RatesService } from './rates.service';

const currencyPipe = new ZodValidationPipe(currencySchema);

@ApiTags('money')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('money')
@Controller('money/rates')
export class RatesController {
  constructor(private readonly rates: RatesService) {}

  /** Your main currency, the rates you set, and the other currencies you use. */
  @Get()
  @ZodResponse(200, ratesResponseSchema)
  @ApiErrors(401, 403)
  list(@CurrentUser() user: { id: string }) {
    return this.rates.list(user.id);
  }

  /** How much 1 unit of `currency` is worth in your main currency. */
  @Put(':currency')
  @ZodBody(setRateSchema)
  @ZodResponse(200, exchangeRateSchema)
  @ApiErrors(400, 401, 403, 409)
  set(
    @CurrentUser() user: { id: string },
    @Param('currency', currencyPipe) currency: string,
    @Body(new ZodValidationPipe(setRateSchema)) body: SetRateInput,
  ) {
    return this.rates.set(user.id, currency, body);
  }

  @Delete(':currency')
  @HttpCode(204)
  @ApiErrors(401, 403, 404)
  async remove(
    @CurrentUser() user: { id: string },
    @Param('currency', currencyPipe) currency: string,
  ) {
    await this.rates.remove(user.id, currency);
  }
}
