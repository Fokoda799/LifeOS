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
  createTemplateSchema,
  templateIdSchema,
  templateSchema,
  templatesResponseSchema,
  updateTemplateSchema,
  type CreateTemplateInput,
  type UpdateTemplateInput,
} from '@lifeos/shared';
import { CurrentUser } from '../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../common/openapi';
import { ZodValidationPipe } from '../common/zod-validation.pipe';
import { RequireTool } from '../users/tools/tool-access';
import { TemplatesService } from './templates.service';

const idPipe = new ZodValidationPipe(templateIdSchema);

@ApiTags('training')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('training')
@Controller('training/templates')
export class TemplatesController {
  constructor(private readonly templates: TemplatesService) {}

  @Get()
  @ZodResponse(200, templatesResponseSchema)
  @ApiErrors(401, 403)
  async list(@CurrentUser() user: { id: string }) {
    return { templates: await this.templates.list(user.id) };
  }

  @Post()
  @ZodBody(createTemplateSchema)
  @ZodResponse(201, templateSchema)
  @ApiErrors(400, 401, 403, 404, 409)
  create(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(createTemplateSchema))
    body: CreateTemplateInput,
  ) {
    return this.templates.create(user.id, body);
  }

  @Patch(':id')
  @ZodBody(updateTemplateSchema)
  @ZodResponse(200, templateSchema)
  @ApiErrors(400, 401, 403, 404)
  update(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
    @Body(new ZodValidationPipe(updateTemplateSchema))
    body: UpdateTemplateInput,
  ) {
    return this.templates.update(user.id, id, body);
  }

  @Delete(':id')
  @HttpCode(204)
  @ApiErrors(401, 403, 404)
  async remove(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
  ) {
    await this.templates.remove(user.id, id);
  }
}
