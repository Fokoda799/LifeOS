import { Injectable, OnModuleInit } from '@nestjs/common';
import {
  ToolDataRegistry,
  type ToolDataPurger,
} from '../users/tools/tool-data';
import { BodyService } from './body.service';
import { ExercisesService } from './exercises.service';
import { FootballService } from './football.service';
import { SessionsService } from './sessions.service';
import { TemplatesService } from './templates.service';

@Injectable()
export class TrainingDataPurger implements ToolDataPurger, OnModuleInit {
  readonly toolId = 'training' as const;

  constructor(
    private readonly registry: ToolDataRegistry,
    private readonly exercises: ExercisesService,
    private readonly templates: TemplatesService,
    private readonly sessions: SessionsService,
    private readonly football: FootballService,
    private readonly body: BodyService,
  ) {}

  onModuleInit() {
    this.registry.register(this);
  }

  async export(userId: string) {
    return {
      ...(await this.exercises.exportAll(userId)),
      ...(await this.templates.exportAll(userId)),
      ...(await this.sessions.exportAll(userId)),
      ...(await this.football.exportAll(userId)),
      ...(await this.body.exportAll(userId)),
    };
  }

  /** New Training tables go here, children first. */
  async purge(userId: string) {
    await this.body.removeAllForUser(userId);
    await this.football.removeAllForUser(userId);
    await this.sessions.removeAllForUser(userId);
    await this.templates.removeAllForUser(userId);
    await this.exercises.removeAllForUser(userId);
  }
}
