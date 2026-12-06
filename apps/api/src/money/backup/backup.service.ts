import { BadRequestException, Injectable } from '@nestjs/common';
import {
  BACKUP_APP,
  BACKUP_VERSION,
  MAX_BACKUP_ROWS,
  type BackupFile,
  type BackupSectionResult,
  type RestoreBackupInput,
  type RestoreResult,
} from '@lifeos/shared';
import { PrismaService } from '../../prisma/prisma.service';
import { BackupRegistry } from './backup-registry';
import type { RestoreContext } from './backup-section';

@Injectable()
export class BackupService {
  constructor(
    private readonly prisma: PrismaService,
    private readonly registry: BackupRegistry,
  ) {}

  async export(userId: string): Promise<BackupFile> {
    const data: Record<string, unknown[]> = {};
    // One read-only transaction so every section sees the same moment.
    await this.prisma.$transaction(
      async (db) => {
        for (const section of this.registry.sections()) {
          data[section.key] = await section.export(userId, db);
        }
      },
      { timeout: 120_000 },
    );
    return {
      app: BACKUP_APP,
      tool: 'money',
      version: BACKUP_VERSION,
      exportedAt: new Date().toISOString(),
      data,
    };
  }

  /** All or nothing: any error rolls the whole restore back, including a replace's wipe. */
  async restore(
    userId: string,
    input: RestoreBackupInput,
  ): Promise<RestoreResult> {
    const { mode, backup } = input;
    if (backup.version > BACKUP_VERSION) {
      throw new BadRequestException(
        'This backup was made by a newer version of LifeOS',
      );
    }
    const sections = this.registry.sections();
    const known = new Set(sections.map((s) => s.key));
    const ignored = Object.keys(backup.data).filter((k) => !known.has(k));
    const rowCount = sections.reduce(
      (n, s) => n + (backup.data[s.key]?.length ?? 0),
      0,
    );
    if (rowCount === 0) {
      throw new BadRequestException('This backup has no data to restore');
    }
    if (rowCount > MAX_BACKUP_ROWS) {
      throw new BadRequestException(
        `A backup can hold up to ${MAX_BACKUP_ROWS} rows`,
      );
    }

    const results: Record<string, BackupSectionResult> = {};
    await this.prisma.$transaction(
      async (db) => {
        if (mode === 'replace') {
          for (const section of [...sections].reverse()) {
            await section.wipe(userId, db);
          }
        }
        const ctx: RestoreContext = { db, userId, mode, ids: new Map() };
        for (const section of sections) {
          results[section.key] = await section.restore(
            ctx,
            backup.data[section.key] ?? [],
          );
        }
      },
      { timeout: 120_000, maxWait: 10_000 },
    );
    return { mode, sections: results, ignored };
  }
}
