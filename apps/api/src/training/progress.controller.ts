import { Controller, Get } from '@nestjs/common';
import { ApiBearerAuth, ApiCookieAuth, ApiTags } from '@nestjs/swagger';
import { progressResponseSchema } from '@lifeos/shared';
import { CurrentUser } from '../auth/current-user.decorator';
import { ApiErrors, ZodResponse } from '../common/openapi';
import { RequireTool } from '../users/tools/tool-access';
import { ProgressService } from './progress.service';

@ApiTags('training')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('training')
@Controller('training/progress')
export class ProgressController {
  constructor(private readonly progress: ProgressService) {}

  @Get()
  @ZodResponse(200, progressResponseSchema)
  @ApiErrors(401, 403)
  get(@CurrentUser() user: { id: string }) {
    return this.progress.get(user.id);
  }
}
