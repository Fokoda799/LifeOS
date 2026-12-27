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
  addSessionExerciseSchema,
  createSetSchema,
  sessionExerciseIdSchema,
  sessionIdSchema,
  sessionSchema,
  sessionsResponseSchema,
  setIdSchema,
  startSessionSchema,
  updateSessionSchema,
  updateSetSchema,
  type AddSessionExerciseInput,
  type CreateSetInput,
  type StartSessionInput,
  type UpdateSessionInput,
  type UpdateSetInput,
} from '@lifeos/shared';
import { CurrentUser } from '../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../common/openapi';
import { ZodValidationPipe } from '../common/zod-validation.pipe';
import { RequireTool } from '../users/tools/tool-access';
import { SessionsService } from './sessions.service';

const sessionPipe = new ZodValidationPipe(sessionIdSchema);
const exercisePipe = new ZodValidationPipe(sessionExerciseIdSchema);
const setPipe = new ZodValidationPipe(setIdSchema);

type User = { id: string };

@ApiTags('training')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('training')
@Controller('training/sessions')
export class SessionsController {
  constructor(private readonly sessions: SessionsService) {}

  @Get()
  @ZodResponse(200, sessionsResponseSchema)
  @ApiErrors(401, 403)
  list(@CurrentUser() user: User) {
    return this.sessions.list(user.id);
  }

  // Before ":id" so "active" is not read as an id. Answers 200 with null when nothing is in progress.
  @Get('active')
  @ApiErrors(401, 403)
  async active(@CurrentUser() user: User) {
    return { session: await this.sessions.active(user.id) };
  }

  @Post()
  @ZodBody(startSessionSchema)
  @ZodResponse(201, sessionSchema)
  @ApiErrors(400, 401, 403, 404, 409)
  start(
    @CurrentUser() user: User,
    @Body(new ZodValidationPipe(startSessionSchema)) body: StartSessionInput,
  ) {
    return this.sessions.start(user.id, body);
  }

  @Get(':id')
  @ZodResponse(200, sessionSchema)
  @ApiErrors(401, 403, 404)
  get(@CurrentUser() user: User, @Param('id', sessionPipe) id: string) {
    return this.sessions.get(user.id, id);
  }

  @Patch(':id')
  @ZodBody(updateSessionSchema)
  @ZodResponse(200, sessionSchema)
  @ApiErrors(400, 401, 403, 404)
  update(
    @CurrentUser() user: User,
    @Param('id', sessionPipe) id: string,
    @Body(new ZodValidationPipe(updateSessionSchema)) body: UpdateSessionInput,
  ) {
    return this.sessions.update(user.id, id, body);
  }

  @Delete(':id')
  @HttpCode(204)
  @ApiErrors(401, 403, 404)
  async remove(
    @CurrentUser() user: User,
    @Param('id', sessionPipe) id: string,
  ) {
    await this.sessions.remove(user.id, id);
  }

  @Post(':id/exercises')
  @ZodBody(addSessionExerciseSchema)
  @ZodResponse(201, sessionSchema)
  @ApiErrors(400, 401, 403, 404, 409)
  addExercise(
    @CurrentUser() user: User,
    @Param('id', sessionPipe) id: string,
    @Body(new ZodValidationPipe(addSessionExerciseSchema))
    body: AddSessionExerciseInput,
  ) {
    return this.sessions.addExercise(user.id, id, body);
  }

  @Delete(':id/exercises/:exerciseId')
  @ZodResponse(200, sessionSchema)
  @ApiErrors(401, 403, 404)
  removeExercise(
    @CurrentUser() user: User,
    @Param('id', sessionPipe) id: string,
    @Param('exerciseId', exercisePipe) exerciseId: string,
  ) {
    return this.sessions.removeExercise(user.id, id, exerciseId);
  }

  @Post(':id/exercises/:exerciseId/sets')
  @ZodBody(createSetSchema)
  @ZodResponse(201, sessionSchema)
  @ApiErrors(400, 401, 403, 404, 409)
  addSet(
    @CurrentUser() user: User,
    @Param('id', sessionPipe) id: string,
    @Param('exerciseId', exercisePipe) exerciseId: string,
    @Body(new ZodValidationPipe(createSetSchema)) body: CreateSetInput,
  ) {
    return this.sessions.addSet(user.id, id, exerciseId, body);
  }

  @Patch(':id/sets/:setId')
  @ZodBody(updateSetSchema)
  @ZodResponse(200, sessionSchema)
  @ApiErrors(400, 401, 403, 404)
  updateSet(
    @CurrentUser() user: User,
    @Param('id', sessionPipe) id: string,
    @Param('setId', setPipe) setId: string,
    @Body(new ZodValidationPipe(updateSetSchema)) body: UpdateSetInput,
  ) {
    return this.sessions.updateSet(user.id, id, setId, body);
  }

  @Delete(':id/sets/:setId')
  @ZodResponse(200, sessionSchema)
  @ApiErrors(401, 403, 404)
  removeSet(
    @CurrentUser() user: User,
    @Param('id', sessionPipe) id: string,
    @Param('setId', setPipe) setId: string,
  ) {
    return this.sessions.removeSet(user.id, id, setId);
  }
}
