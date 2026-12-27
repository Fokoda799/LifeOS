import { Injectable, OnModuleInit } from '@nestjs/common';
import {
  ToolDataRegistry,
  type ToolDataPurger,
} from '../users/tools/tool-data';
import { ExercisesService } from './exercises.service';
import { TemplatesService } from './templates.service';

@Injectable()
export class TrainingDataPurger implements ToolDataPurger, OnModuleInit {
  readonly toolId = 'training' as const;

  constructor(
    private readonly registry: ToolDataRegistry,
    private readonly exercises: ExercisesService,
    private readonly templates: TemplatesService,
  ) {}

  onModuleInit() {
    this.registry.register(this);
  }

  async export(userId: string) {
    return {
      ...(await this.exercises.exportAll(userId)),
      ...(await this.templates.exportAll(userId)),
    };
  }

  /** New Training tables go here, children first. */
  async purge(userId: string) {
    await this.templates.removeAllForUser(userId);
    await this.exercises.removeAllForUser(userId);
  }
}
