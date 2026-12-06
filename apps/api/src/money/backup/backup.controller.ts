import { Body, Controller, Get, HttpCode, Post } from '@nestjs/common';
import { ApiBearerAuth, ApiCookieAuth, ApiTags } from '@nestjs/swagger';
import {
  backupFileSchema,
  restoreBackupSchema,
  restoreResultSchema,
  type RestoreBackupInput,
} from '@lifeos/shared';
import { CurrentUser } from '../../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../../common/openapi';
import { ZodValidationPipe } from '../../common/zod-validation.pipe';
import { RequireTool } from '../../users/tools/tool-access';
import { BackupService } from './backup.service';

@ApiTags('money')
@ApiBearerAuth()
@ApiCookieAuth('access_token')
@RequireTool('money')
@Controller('money/backup')
export class BackupController {
  constructor(private readonly backup: BackupService) {}

  /** Everything the user stored in Money, as one file. */
  @Get()
  @ZodResponse(200, backupFileSchema)
  @ApiErrors(401, 403)
  export(@CurrentUser() user: { id: string }) {
    return this.backup.export(user.id);
  }

  /** Loads a backup file. `merge` adds what is missing; `replace` erases current data first. */
  @Post('restore')
  @HttpCode(200)
  @ZodBody(restoreBackupSchema)
  @ZodResponse(200, restoreResultSchema)
  @ApiErrors(400, 401, 403, 409)
  restore(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(restoreBackupSchema))
    body: RestoreBackupInput,
  ) {
    return this.backup.restore(user.id, body);
  }
}
