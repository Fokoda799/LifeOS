import { Injectable, Logger } from '@nestjs/common';
import type { CreateFeedbackInput } from '@lifeos/shared';
import { PrismaService } from '../prisma/prisma.service';

@Injectable()
export class FeedbackService {
  private readonly logger = new Logger(FeedbackService.name);

  constructor(private readonly prisma: PrismaService) {}

  async create(
    userId: string,
    input: CreateFeedbackInput,
    userAgent: string | undefined,
  ) {
    const row = await this.prisma.feedback.create({
      data: {
        userId,
        category: input.category,
        message: input.message,
        page: input.page,
        // Only to see which browser or phone a bug came from; capped so it stays small.
        userAgent: userAgent?.slice(0, 300),
      },
      select: { id: true },
    });
    // The message itself stays out of the logs: it is the user's text.
    this.logger.log(`Feedback ${row.id} received (${input.category})`);
    return row;
  }
}
