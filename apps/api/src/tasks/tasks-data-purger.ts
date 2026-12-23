import { Injectable, OnModuleInit } from '@nestjs/common';
import {
  ToolDataRegistry,
  type ToolDataPurger,
} from '../users/tools/tool-data';
import { ProjectsService } from './projects.service';
import { TasksService } from './tasks.service';

@Injectable()
export class TasksDataPurger implements ToolDataPurger, OnModuleInit {
  readonly toolId = 'tasks' as const;

  constructor(
    private readonly registry: ToolDataRegistry,
    private readonly projects: ProjectsService,
    private readonly tasks: TasksService,
  ) {}

  onModuleInit() {
    this.registry.register(this);
  }

  export(userId: string) {
    return this.tasks.exportAll(userId);
  }

  /** Tasks first, then projects. New Tasks tables go here (children first). */
  async purge(userId: string) {
    await this.tasks.removeAllForUser(userId);
    await this.projects.removeAllForUser(userId);
  }
}
