import { OnModuleInit } from '@nestjs/common';
import { BackupRegistry } from '../backup-registry';
import type { BackupSection } from '../backup-section';

export abstract class RegisteredSection implements OnModuleInit {
  constructor(protected readonly registry: BackupRegistry) {}
  onModuleInit() {
    this.registry.register(this as unknown as BackupSection);
  }
}
