import { Body, Controller, HttpCode, Post, Req } from '@nestjs/common';
import { Throttle } from '@nestjs/throttler';
import {
  ApiBearerAuth,
  ApiCookieAuth,
  ApiOperation,
  ApiTags,
} from '@nestjs/swagger';
import type { Request } from 'express';
import {
  createFeedbackSchema,
  feedbackReceivedSchema,
  type CreateFeedbackInput,
} from '@lifeos/shared';
import { CurrentUser } from '../auth/current-user.decorator';
import { ApiErrors, ZodBody, ZodResponse } from '../common/openapi';
import { strictLimit } from '../common/throttle.module';
import { ZodValidationPipe } from '../common/zod-validation.pipe';
import { FeedbackService } from './feedback.service';

@ApiTags('feedback')
@Controller('feedback')
export class FeedbackController {
  constructor(private readonly feedback: FeedbackService) {}

  @Post()
  @HttpCode(201)
  // Plenty for a person typing, too little for a script.
  @Throttle(strictLimit(5))
  @ApiOperation({ summary: 'Send feedback about the app (beta)' })
  @ApiBearerAuth()
  @ApiCookieAuth('access_token')
  @ZodBody(createFeedbackSchema)
  @ZodResponse(201, feedbackReceivedSchema)
  @ApiErrors(400, 401, 429)
  create(
    @CurrentUser() user: { id: string },
    @Body(new ZodValidationPipe(createFeedbackSchema))
    body: CreateFeedbackInput,
    @Req() req: Request,
  ) {
    return this.feedback.create(user.id, body, req.headers['user-agent']);
  }
}
