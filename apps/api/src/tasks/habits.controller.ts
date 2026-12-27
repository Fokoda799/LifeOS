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
import { ApiBearerAuth, ApiCookieAuth, ApiTags } from '@nestjs/swagger';
import {
  createHabitSchema,
  habitCheckinSchema,
  habitIdSchema,
  habitSchema,
  habitsResponseSchema,
  listHabitsQuerySchema,
  updateHabitSchema,
  type CreateHabitInput,
  type HabitCheckinInput,
  type ListHabitsQuery,
  type UpdateHabitInput,
} from '@lifeos/shared';
import { CurrentUser } from '../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../common/openapi';
import { ZodValidationPipe } from '../common/zod-validation.pipe';
import { RequireTool } from '../users/tools/tool-access';
import { HabitsService } from './habits.service';

const idPipe = new ZodValidationPipe(habitIdSchema);

@ApiTags('tasks')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('tasks')
@Controller('tasks/habits')
export class HabitsController {
  constructor(private readonly habits: HabitsService) {}

  @Get()
  @ZodResponse(200, habitsResponseSchema)
  @ApiErrors(400, 401, 403)
  async list(
    @CurrentUser() user: { id: string },
    @Query(new ZodValidationPipe(listHabitsQuerySchema))
    query: ListHabitsQuery,
  ) {
    return { habits: await this.habits.list(user.id, query.today) };
  }

  @Post()
  @ZodBody(createHabitSchema)
  @ZodResponse(201, habitSchema)
  @ApiErrors(400, 401, 403, 409)
  create(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(createHabitSchema)) body: CreateHabitInput,
  ) {
    return this.habits.create(user.id, body);
  }

  @Patch(':id')
  @ZodBody(updateHabitSchema)
  @ZodResponse(200, habitSchema)
  @ApiErrors(400, 401, 403, 404)
  update(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
    @Body(new ZodValidationPipe(updateHabitSchema)) body: UpdateHabitInput,
  ) {
    return this.habits.update(user.id, id, body);
  }

  @Post(':id/checkins')
  @HttpCode(204)
  @ZodBody(habitCheckinSchema)
  @ApiErrors(400, 401, 403, 404)
  async checkin(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
    @Body(new ZodValidationPipe(habitCheckinSchema)) body: HabitCheckinInput,
  ) {
    await this.habits.checkin(user.id, id, body);
  }

  @Delete(':id')
  @HttpCode(204)
  @ApiErrors(401, 403, 404)
  async remove(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
  ) {
    await this.habits.remove(user.id, id);
  }
}
