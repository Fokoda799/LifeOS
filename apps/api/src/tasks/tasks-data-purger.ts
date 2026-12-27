import { Injectable, OnModuleInit } from '@nestjs/common';
import {
  ToolDataRegistry,
  type ToolDataPurger,
} from '../users/tools/tool-data';
import { HabitsService } from './habits.service';
import { LabelsService } from './labels.service';
import { ProjectsService } from './projects.service';
import { TaskSettingsService } from './task-settings.service';
import { TasksService } from './tasks.service';

@Injectable()
export class TasksDataPurger implements ToolDataPurger, OnModuleInit {
  readonly toolId = 'tasks' as const;

  constructor(
    private readonly registry: ToolDataRegistry,
    private readonly projects: ProjectsService,
    private readonly labels: LabelsService,
    private readonly tasks: TasksService,
    private readonly settings: TaskSettingsService,
    private readonly habits: HabitsService,
  ) {}

  onModuleInit() {
    this.registry.register(this);
  }

  async export(userId: string) {
    return {
      ...(await this.tasks.exportAll(userId)),
      settings: await this.settings.exportOne(userId),
      ...(await this.habits.exportAll(userId)),
    };
  }

  /** Tasks first (their label links and subtasks cascade), then projects and labels. New Tasks tables go here (children first). */
  async purge(userId: string) {
    await this.tasks.removeAllForUser(userId);
    await this.projects.removeAllForUser(userId);
    await this.labels.removeAllForUser(userId);
    await this.settings.removeAllForUser(userId);
    await this.habits.removeAllForUser(userId);
  }
}
