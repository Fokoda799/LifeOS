import {
  Body,
  Controller,
  Delete,
  Get,
  HttpCode,
  Param,
  Post,
  Put,
} from '@nestjs/common';
import { ApiBearerAuth, ApiCookieAuth, ApiTags } from '@nestjs/swagger';
import {
  bodyEntryIdSchema,
  bodyEntrySchema,
  bodyResponseSchema,
  saveBodyEntrySchema,
  trainingGoalsSchema,
  updateTrainingGoalsSchema,
  type SaveBodyEntryInput,
  type UpdateTrainingGoalsInput,
} from '@lifeos/shared';
import { CurrentUser } from '../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../common/openapi';
import { ZodValidationPipe } from '../common/zod-validation.pipe';
import { RequireTool } from '../users/tools/tool-access';
import { BodyService } from './body.service';

const idPipe = new ZodValidationPipe(bodyEntryIdSchema);

@ApiTags('training')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('training')
@Controller('training')
export class BodyController {
  constructor(private readonly body: BodyService) {}

  @Get('goals')
  @ZodResponse(200, trainingGoalsSchema)
  @ApiErrors(401, 403)
  getGoals(@CurrentUser() user: { id: string }) {
    return this.body.getGoals(user.id);
  }

  @Put('goals')
  @ZodBody(updateTrainingGoalsSchema)
  @ZodResponse(200, trainingGoalsSchema)
  @ApiErrors(400, 401, 403)
  saveGoals(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(updateTrainingGoalsSchema))
    input: UpdateTrainingGoalsInput,
  ) {
    return this.body.saveGoals(user.id, input);
  }

  @Get('body')
  @ZodResponse(200, bodyResponseSchema)
  @ApiErrors(401, 403)
  list(@CurrentUser() user: { id: string }) {
    return this.body.list(user.id);
  }

  @Post('body')
  @ZodBody(saveBodyEntrySchema)
  @ZodResponse(201, bodyEntrySchema)
  @ApiErrors(400, 401, 403, 409)
  save(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(saveBodyEntrySchema)) input: SaveBodyEntryInput,
  ) {
    return this.body.save(user.id, input);
  }

  @Delete('body/:id')
  @HttpCode(204)
  @ApiErrors(401, 403, 404)
  async remove(
    @CurrentUser() user: { id: string },
    @Param('id', idPipe) id: string,
  ) {
    await this.body.remove(user.id, id);
  }
}
