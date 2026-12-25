import {
  Body,
  Controller,
  Delete,
  Get,
  HttpCode,
  Param,
  Patch,
  Post,
  Query,
} from '@nestjs/common';
import {
  ApiBearerAuth,
  ApiCookieAuth,
  ApiQuery,
  ApiTags,
} from '@nestjs/swagger';
import {
  createTaskSchema,
  listTasksQuerySchema,
  taskIdSchema,
  taskSchema,
  tasksResponseSchema,
  updateTaskSchema,
  type CreateTaskInput,
  type ListTasksQuery,
  type UpdateTaskInput,
} from '@lifeos/shared';
import { CurrentUser } from '../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../common/openapi';
import { ZodValidationPipe } from '../common/zod-validation.pipe';
import { RequireTool } from '../users/tools/tool-access';
import { TasksService } from './tasks.service';

const idPipe = new ZodValidationPipe(taskIdSchema);

@ApiTags('tasks')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('tasks')
@Controller('tasks/items')
export class TasksController {
  constructor(private readonly tasks: TasksService) {}

  @Get()
  @ApiQuery({ name: 'projectId', required: false })
  @ApiQuery({ name: 'labelId', required: false })
  @ApiQuery({ name: 'status', required: false, enum: ['open', 'done', 'all'] })
  @ZodResponse(200, tasksResponseSchema)
  @ApiErrors(400, 401, 403)
  list(
    @CurrentUser() user: { id: string },
    @Query(new ZodValidationPipe(listTasksQuerySchema)) query: ListTasksQuery,
  ) {
    return this.tasks.list(user.id, query);
  }

  @Get(':id/subtasks')
  @ZodResponse(200, tasksResponseSchema)
  @ApiErrors(401, 403, 404)
  async subtasks(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
  ) {
    return {
      tasks: await this.tasks.subtasks(user.id, id),
      truncated: false,
    };
  }

  @Post()
  @ZodBody(createTaskSchema)
  @ZodResponse(201, taskSchema)
  @ApiErrors(400, 401, 403, 404, 409)
  create(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(createTaskSchema)) body: CreateTaskInput,
  ) {
    return this.tasks.create(user.id, body);
  }

  @Patch(':id')
  @ZodBody(updateTaskSchema)
  @ZodResponse(200, taskSchema)
  @ApiErrors(400, 401, 403, 404)
  update(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
    @Body(new ZodValidationPipe(updateTaskSchema)) body: UpdateTaskInput,
  ) {
    return this.tasks.update(user.id, id, body);
  }

  @Delete(':id')
  @HttpCode(204)
  @ApiErrors(401, 403, 404)
  async remove(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
  ) {
    await this.tasks.remove(user.id, id);
  }
}
