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
  contributionIdSchema,
  contributionSchema,
  contributionsResponseSchema,
  createContributionSchema,
  createGoalSchema,
  goalIdSchema,
  goalSchema,
  goalsResponseSchema,
  listGoalsQuerySchema,
  updateGoalSchema,
  type CreateContributionInput,
  type CreateGoalInput,
  type UpdateGoalInput,
} from '@lifeos/shared';
import { CurrentUser } from '../../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../../common/openapi';
import { ZodValidationPipe } from '../../common/zod-validation.pipe';
import { RequireTool } from '../../users/tools/tool-access';
import { GoalsService } from './goals.service';

const idPipe = new ZodValidationPipe(goalIdSchema);
const contributionIdPipe = new ZodValidationPipe(contributionIdSchema);

@ApiTags('money')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('money')
@Controller('money/goals')
export class GoalsController {
  constructor(private readonly goals: GoalsService) {}

  @Get()
  @ApiQuery({
    name: 'includeArchived',
    required: false,
    enum: ['true', 'false'],
  })
  @ZodResponse(200, goalsResponseSchema)
  @ApiErrors(400, 401, 403)
  async list(
    @CurrentUser() user: { id: string },
    @Query(new ZodValidationPipe(listGoalsQuerySchema))
    query: { includeArchived: boolean },
  ) {
    return { goals: await this.goals.list(user.id, query.includeArchived) };
  }

  @Post()
  @ZodBody(createGoalSchema)
  @ZodResponse(201, goalSchema)
  @ApiErrors(400, 401, 403, 409)
  create(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(createGoalSchema)) body: CreateGoalInput,
  ) {
    return this.goals.create(user.id, body);
  }

  @Get(':id')
  @ZodResponse(200, goalSchema)
  @ApiErrors(401, 403, 404)
  get(@CurrentUser() user: { id: string }, @Param('id', idPipe) id: string) {
    return this.goals.get(user.id, id);
  }

  @Patch(':id')
  @ZodBody(updateGoalSchema)
  @ZodResponse(200, goalSchema)
  @ApiErrors(400, 401, 403, 404)
  update(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
    @Body(new ZodValidationPipe(updateGoalSchema)) body: UpdateGoalInput,
  ) {
    return this.goals.update(user.id, id, body);
  }

  @Delete(':id')
  @HttpCode(204)
  @ApiErrors(401, 403, 404)
  async remove(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
  ) {
    await this.goals.remove(user.id, id);
  }

  @Get(':id/contributions')
  @ZodResponse(200, contributionsResponseSchema)
  @ApiErrors(401, 403, 404)
  async contributions(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
  ) {
    return { contributions: await this.goals.contributions(user.id, id) };
  }

  @Post(':id/contributions')
  @ZodBody(createContributionSchema)
  @ZodResponse(201, contributionSchema)
  @ApiErrors(400, 401, 403, 404, 409)
  addContribution(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
    @Body(new ZodValidationPipe(createContributionSchema))
    body: CreateContributionInput,
  ) {
    return this.goals.addContribution(user.id, id, body);
  }

  @Delete(':id/contributions/:contributionId')
  @HttpCode(204)
  @ApiErrors(401, 403, 404, 409)
  async removeContribution(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
    @Param('contributionId', contributionIdPipe) contributionId: string,
  ) {
    await this.goals.removeContribution(user.id, id, contributionId);
  }
}
