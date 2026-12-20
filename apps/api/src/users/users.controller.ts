import {
  Body,
  Controller,
  Delete,
  Get,
  HttpCode,
  Patch,
  Res,
} from '@nestjs/common';
import { Throttle } from '@nestjs/throttler';
import type { Response } from 'express';
import {
  ApiBearerAuth,
  ApiCookieAuth,
  ApiOperation,
  ApiTags,
} from '@nestjs/swagger';
import {
  accountExportSchema,
  deleteAccountSchema,
  updateProfileSchema,
  userSchema,
  type DeleteAccountInput,
  type UpdateProfileInput,
} from '@lifeos/shared';
import {
  ACCESS_COOKIE,
  REFRESH_COOKIE,
  REFRESH_PATH,
} from '../auth/auth-cookies';
import { CurrentUser } from '../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../common/openapi';
import { strictLimit } from '../common/throttle.module';
import { ZodValidationPipe } from '../common/zod-validation.pipe';
import { AccountService } from './account.service';
import { UsersService } from './users.service';

@ApiTags('users')
@Controller('users')
export class UsersController {
  constructor(
    private readonly users: UsersService,
    private readonly account: AccountService,
  ) {}

  @Patch('me')
  @ApiOperation({
    summary: "Update the signed-in user's profile and preferences",
  })
  @ApiBearerAuth()
  @ApiCookieAuth('access_token')
  @ZodBody(updateProfileSchema)
  @ZodResponse(200, userSchema)
  @ApiErrors(400, 401)
  async updateMe(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(updateProfileSchema)) body: UpdateProfileInput,
  ) {
    const { onboardingCompleted, ...profile } = body;
    const updated = await this.users.update(user.id, {
      ...profile,
      ...(onboardingCompleted !== undefined && {
        onboardingCompletedAt: onboardingCompleted ? new Date() : null,
      }),
    });
    return this.users.toPublic(updated);
  }

  @Get('me/export')
  @Throttle(strictLimit(5))
  @ApiOperation({
    summary: 'Download everything stored about the signed-in user as JSON',
  })
  @ApiBearerAuth()
  @ApiCookieAuth('access_token')
  @ZodResponse(200, accountExportSchema)
  @ApiErrors(401, 429)
  exportMe(@CurrentUser() user: { id: string }) {
    return this.account.export(user.id);
  }

  @Delete('me')
  @HttpCode(204)
  @Throttle(strictLimit(3))
  @ApiOperation({
    summary: 'Permanently delete the account and all of its data',
  })
  @ApiBearerAuth()
  @ApiCookieAuth('access_token')
  @ZodBody(deleteAccountSchema)
  @ApiErrors(400, 401, 429)
  async deleteMe(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(deleteAccountSchema)) body: DeleteAccountInput,
    @Res({ passthrough: true }) res: Response,
  ) {
    await this.account.delete(user.id, body.password);
    res.clearCookie(ACCESS_COOKIE, { path: '/' });
    res.clearCookie(REFRESH_COOKIE, { path: REFRESH_PATH });
  }
}
