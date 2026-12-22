import { BadRequestException, Injectable, Logger } from '@nestjs/common';
import * as argon2 from 'argon2';
import type { AccountExport } from '@lifeos/shared';
import { PrismaService } from '../prisma/prisma.service';
import { ToolDataRegistry } from './tools/tool-data';

/** Whole-account rights: download everything, erase everything. */
@Injectable()
export class AccountService {
  private readonly logger = new Logger(AccountService.name);

  constructor(
    private readonly prisma: PrismaService,
    private readonly registry: ToolDataRegistry,
  ) {}

  async export(userId: string): Promise<AccountExport> {
    const user = await this.prisma.user.findUniqueOrThrow({
      where: { id: userId },
    });
    const tools: Record<string, unknown> = {};
    for (const purger of this.registry.all()) {
      if (purger.export) tools[purger.toolId] = await purger.export(userId);
    }
    return {
      formatVersion: 1,
      exportedAt: new Date().toISOString(),
      user: {
        id: user.id,
        email: user.email,
        name: user.name,
        locale: user.locale,
        currency: user.currency,
        createdAt: user.createdAt.toISOString(),
      },
      tools,
    };
  }

  /**
   * Erases the account and everything in every tool, immediately. Tool data goes first: if it fails
   * halfway the user still exists and can simply try again (purging is safe to run twice).
   */
  async delete(userId: string, password: string) {
    const user = await this.prisma.user.findUniqueOrThrow({
      where: { id: userId },
    });
    if (!(await argon2.verify(user.passwordHash, password))) {
      // 400, not 401: a 401 would make the web app try to refresh the session.
      throw new BadRequestException('Wrong password');
    }
    for (const purger of this.registry.all()) await purger.purge(userId);
    await this.prisma.verificationCode.deleteMany({
      where: { email: user.email },
    });
    // Refresh tokens and tool rows go with it (onDelete: Cascade).
    await this.prisma.user.delete({ where: { id: userId } });
    this.logger.log(`Account ${userId} deleted by its owner`);
  }
}
