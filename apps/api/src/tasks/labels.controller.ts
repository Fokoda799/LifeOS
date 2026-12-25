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
  createLabelSchema,
  labelIdSchema,
  labelSchema,
  labelsResponseSchema,
  updateLabelSchema,
  type CreateLabelInput,
  type UpdateLabelInput,
} from '@lifeos/shared';
import { CurrentUser } from '../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../common/openapi';
import { ZodValidationPipe } from '../common/zod-validation.pipe';
import { RequireTool } from '../users/tools/tool-access';
import { LabelsService } from './labels.service';

const idPipe = new ZodValidationPipe(labelIdSchema);

@ApiTags('tasks')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('tasks')
@Controller('tasks/labels')
export class LabelsController {
  constructor(private readonly labels: LabelsService) {}

  @Get()
  @ZodResponse(200, labelsResponseSchema)
  @ApiErrors(401, 403)
  async list(@CurrentUser() user: { id: string }) {
    return { labels: await this.labels.list(user.id) };
  }

  @Post()
  @ZodBody(createLabelSchema)
  @ZodResponse(201, labelSchema)
  @ApiErrors(400, 401, 403, 409)
  create(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(createLabelSchema)) body: CreateLabelInput,
  ) {
    return this.labels.create(user.id, body);
  }

  @Patch(':id')
  @ZodBody(updateLabelSchema)
  @ZodResponse(200, labelSchema)
  @ApiErrors(400, 401, 403, 404)
  update(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
    @Body(new ZodValidationPipe(updateLabelSchema)) body: UpdateLabelInput,
  ) {
    return this.labels.update(user.id, id, body);
  }

  @Delete(':id')
  @HttpCode(204)
  @ApiErrors(401, 403, 404)
  async remove(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
  ) {
    await this.labels.remove(user.id, id);
  }
}
