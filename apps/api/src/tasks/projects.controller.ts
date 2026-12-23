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
  createProjectSchema,
  projectIdSchema,
  projectSchema,
  projectsResponseSchema,
  updateProjectSchema,
  type CreateProjectInput,
  type UpdateProjectInput,
} from '@lifeos/shared';
import { CurrentUser } from '../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../common/openapi';
import { ZodValidationPipe } from '../common/zod-validation.pipe';
import { RequireTool } from '../users/tools/tool-access';
import { ProjectsService } from './projects.service';

const idPipe = new ZodValidationPipe(projectIdSchema);

@ApiTags('tasks')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('tasks')
@Controller('tasks/projects')
export class ProjectsController {
  constructor(private readonly projects: ProjectsService) {}

  /** Every project, archived ones included, so showing them needs no refetch. */
  @Get()
  @ZodResponse(200, projectsResponseSchema)
  @ApiErrors(401, 403)
  async list(@CurrentUser() user: { id: string }) {
    return { projects: await this.projects.list(user.id) };
  }

  @Post()
  @ZodBody(createProjectSchema)
  @ZodResponse(201, projectSchema)
  @ApiErrors(400, 401, 403, 409)
  create(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(createProjectSchema)) body: CreateProjectInput,
  ) {
    return this.projects.create(user.id, body);
  }

  @Patch(':id')
  @ZodBody(updateProjectSchema)
  @ZodResponse(200, projectSchema)
  @ApiErrors(400, 401, 403, 404)
  update(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
    @Body(new ZodValidationPipe(updateProjectSchema)) body: UpdateProjectInput,
  ) {
    return this.projects.update(user.id, id, body);
  }

  /** Also deletes the tasks in the project. */
  @Delete(':id')
  @HttpCode(204)
  @ApiErrors(401, 403, 404)
  async remove(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
  ) {
    await this.projects.remove(user.id, id);
  }
}
