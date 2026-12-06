import { Injectable } from '@nestjs/common';
import type { BackupSection } from './backup-section';

/** Sections register themselves when the module starts (same pattern as ToolDataRegistry). */
@Injectable()
export class BackupRegistry {
  private readonly byKey = new Map<string, BackupSection>();

  register(section: BackupSection) {
    if (this.byKey.has(section.key)) {
      throw new Error(`Backup section "${section.key}" is registered twice`);
    }
    this.byKey.set(section.key, section);
  }

  /** In restore order. */
  sections(): BackupSection[] {
    return [...this.byKey.values()].sort((a, b) => a.order - b.order);
  }
}
