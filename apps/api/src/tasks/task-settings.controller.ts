import { Body, Controller, Get, Put } from '@nestjs/common';
import { ApiBearerAuth, ApiCookieAuth, ApiTags } from '@nestjs/swagger';
import {
  taskSettingsSchema,
  updateTaskSettingsSchema,
  type UpdateTaskSettingsInput,
} from '@lifeos/shared';
import { CurrentUser } from '../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../common/openapi';
import { ZodValidationPipe } from '../common/zod-validation.pipe';
import { RequireTool } from '../users/tools/tool-access';
import { TaskSettingsService } from './task-settings.service';

@ApiTags('tasks')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('tasks')
@Controller('tasks/settings')
export class TaskSettingsController {
  constructor(private readonly settings: TaskSettingsService) {}

  @Get()
  @ZodResponse(200, taskSettingsSchema)
  @ApiErrors(401, 403)
  get(@CurrentUser() user: { id: string }) {
    return this.settings.get(user.id);
  }

  @Put()
  @ZodBody(updateTaskSettingsSchema)
  @ZodResponse(200, taskSettingsSchema)
  @ApiErrors(400, 401, 403)
  update(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(updateTaskSettingsSchema))
    body: UpdateTaskSettingsInput,
  ) {
    return this.settings.update(user.id, body);
  }
}
