import { Injectable, OnModuleInit } from '@nestjs/common';
import {
  ToolDataRegistry,
  type ToolDataPurger,
} from '../users/tools/tool-data';
import { ExercisesService } from './exercises.service';

@Injectable()
export class TrainingDataPurger implements ToolDataPurger, OnModuleInit {
  readonly toolId = 'training' as const;

  constructor(
    private readonly registry: ToolDataRegistry,
    private readonly exercises: ExercisesService,
  ) {}

  onModuleInit() {
    this.registry.register(this);
  }

  export(userId: string) {
    return this.exercises.exportAll(userId);
  }

  /** New Training tables go here, children first. */
  async purge(userId: string) {
    await this.exercises.removeAllForUser(userId);
  }
}
