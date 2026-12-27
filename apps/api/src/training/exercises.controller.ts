import { Body, Controller, Get, Param, Patch, Post } from '@nestjs/common';
import { ApiBearerAuth, ApiCookieAuth, ApiTags } from '@nestjs/swagger';
import {
  addCatalogExercisesSchema,
  createExerciseSchema,
  exerciseIdSchema,
  exerciseSchema,
  exercisesResponseSchema,
  updateExerciseSchema,
  type AddCatalogExercisesInput,
  type CreateExerciseInput,
  type UpdateExerciseInput,
} from '@lifeos/shared';
import { CurrentUser } from '../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../common/openapi';
import { ZodValidationPipe } from '../common/zod-validation.pipe';
import { RequireTool } from '../users/tools/tool-access';
import { ExercisesService } from './exercises.service';

const idPipe = new ZodValidationPipe(exerciseIdSchema);

@ApiTags('training')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('training')
@Controller('training/exercises')
export class ExercisesController {
  constructor(private readonly exercises: ExercisesService) {}

  @Get()
  @ZodResponse(200, exercisesResponseSchema)
  @ApiErrors(401, 403)
  async list(@CurrentUser() user: { id: string }) {
    return { exercises: await this.exercises.list(user.id) };
  }

  @Post()
  @ZodBody(createExerciseSchema)
  @ZodResponse(201, exerciseSchema)
  @ApiErrors(400, 401, 403, 409)
  create(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(createExerciseSchema))
    body: CreateExerciseInput,
  ) {
    return this.exercises.create(user.id, body);
  }

  @Post('catalog')
  @ZodBody(addCatalogExercisesSchema)
  @ZodResponse(201, exercisesResponseSchema)
  @ApiErrors(400, 401, 403, 409)
  async addFromCatalog(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(addCatalogExercisesSchema))
    body: AddCatalogExercisesInput,
  ) {
    return { exercises: await this.exercises.addFromCatalog(user.id, body) };
  }

  @Patch(':id')
  @ZodBody(updateExerciseSchema)
  @ZodResponse(200, exerciseSchema)
  @ApiErrors(400, 401, 403, 404)
  update(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
    @Body(new ZodValidationPipe(updateExerciseSchema))
    body: UpdateExerciseInput,
  ) {
    return this.exercises.update(user.id, id, body);
  }
}
