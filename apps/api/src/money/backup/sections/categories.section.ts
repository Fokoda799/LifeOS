import { ConflictException, Injectable } from '@nestjs/common';
import {
  DEFAULT_CATEGORIES,
  MAX_CATEGORIES_PER_USER,
  categoryColorSchema,
  categoryIconSchema,
  categoryKindSchema,
} from '@lifeos/shared';
import { z } from 'zod';
import { BackupRegistry } from '../backup-registry';
import {
  addProblem,
  emptyResult,
  idMap,
  parseRows,
  type BackupSection,
  type Db,
  type RestoreContext,
} from '../backup-section';
import { RegisteredSection } from './section-base';

const rowSchema = z.object({
  id: z.string().min(1),
  kind: categoryKindSchema,
  systemKey: z.string().nullable().default(null),
  name: z.string().trim().min(1).max(60).nullable().default(null),
  icon: categoryIconSchema,
  color: categoryColorSchema,
  archivedAt: z.iso.datetime().nullable().default(null),
});

const customKey = (kind: string, name: string) =>
  `${kind}|${name.toLowerCase()}`;

@Injectable()
export class CategoriesSection
  extends RegisteredSection
  implements BackupSection
{
  readonly key = 'categories';
  readonly order = 20;

  constructor(registry: BackupRegistry) {
    super(registry);
  }

  async export(userId: string, db: Db) {
    const rows = await db.category.findMany({
      where: { userId },
      orderBy: { createdAt: 'asc' },
    });
    return rows.map((r) => ({
      id: r.id,
      kind: r.kind,
      systemKey: r.systemKey,
      name: r.name,
      icon: r.icon,
      color: r.color,
      archivedAt: r.archivedAt?.toISOString() ?? null,
    }));
  }

  async wipe(userId: string, db: Db) {
    await db.category.deleteMany({ where: { userId } });
  }

  /**
   * Defaults map onto the user's own copy (created if missing). Custom ones match by kind and
   * name. In replace mode the file also decides which defaults are archived.
   */
  async restore(ctx: RestoreContext, rows: unknown[]) {
    const { db, userId } = ctx;
    const result = emptyResult();
    const map = idMap(ctx, this.key);

    await db.category.createMany({
      data: DEFAULT_CATEGORIES.map((c) => ({
        userId,
        kind: c.kind,
        systemKey: c.key,
        icon: c.icon,
        color: c.color,
      })),
      skipDuplicates: true,
    });
    const existing = await db.category.findMany({ where: { userId } });
    const bySystem = new Map(
      existing.filter((c) => c.systemKey).map((c) => [c.systemKey!, c.id]),
    );
    const byCustom = new Map(
      existing
        .filter((c) => !c.systemKey && c.name)
        .map((c) => [customKey(c.kind, c.name!), c.id]),
    );
    let total = existing.length;

    for (const row of parseRows(rows, rowSchema, result)) {
      if (row.systemKey) {
        const have = bySystem.get(row.systemKey);
        if (!have) {
          addProblem(result, `${row.systemKey}: unknown default category`);
          continue;
        }
        map.set(row.id, have);
        if (ctx.mode === 'replace') {
          await db.category.updateMany({
            where: { id: have, userId },
            data: {
              archivedAt: row.archivedAt ? new Date(row.archivedAt) : null,
            },
          });
        }
        result.skipped += 1;
        continue;
      }
      if (!row.name) {
        addProblem(result, `${row.id}: a custom category needs a name`);
        continue;
      }
      const k = customKey(row.kind, row.name);
      const have = byCustom.get(k);
      if (have) {
        map.set(row.id, have);
        result.skipped += 1;
        continue;
      }
      if (total >= MAX_CATEGORIES_PER_USER) {
        throw new ConflictException('This would pass the category limit');
      }
      const created = await db.category.create({
        data: {
          userId,
          kind: row.kind,
          name: row.name,
          icon: row.icon,
          color: row.color,
          archivedAt: row.archivedAt ? new Date(row.archivedAt) : null,
        },
      });
      total += 1;
      map.set(row.id, created.id);
      byCustom.set(k, created.id);
      result.created += 1;
    }
    return result;
  }
}
