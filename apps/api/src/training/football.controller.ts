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
  createFootballSchema,
  footballEntrySchema,
  footballIdSchema,
  footballResponseSchema,
  updateFootballSchema,
  type CreateFootballInput,
  type UpdateFootballInput,
} from '@lifeos/shared';
import { CurrentUser } from '../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../common/openapi';
import { ZodValidationPipe } from '../common/zod-validation.pipe';
import { RequireTool } from '../users/tools/tool-access';
import { FootballService } from './football.service';

const idPipe = new ZodValidationPipe(footballIdSchema);

@ApiTags('training')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('training')
@Controller('training/football')
export class FootballController {
  constructor(private readonly football: FootballService) {}

  @Get()
  @ZodResponse(200, footballResponseSchema)
  @ApiErrors(401, 403)
  list(@CurrentUser() user: { id: string }) {
    return this.football.list(user.id);
  }

  @Post()
  @ZodBody(createFootballSchema)
  @ZodResponse(201, footballEntrySchema)
  @ApiErrors(400, 401, 403, 409)
  create(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(createFootballSchema))
    body: CreateFootballInput,
  ) {
    return this.football.create(user.id, body);
  }

  @Patch(':id')
  @ZodBody(updateFootballSchema)
  @ZodResponse(200, footballEntrySchema)
  @ApiErrors(400, 401, 403, 404)
  update(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
    @Body(new ZodValidationPipe(updateFootballSchema))
    body: UpdateFootballInput,
  ) {
    return this.football.update(user.id, id, body);
  }

  @Delete(':id')
  @HttpCode(204)
  @ApiErrors(401, 403, 404)
  async remove(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
  ) {
    await this.football.remove(user.id, id);
  }
}
