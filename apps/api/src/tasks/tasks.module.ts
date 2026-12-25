import { Module } from '@nestjs/common';
import { UsersModule } from '../users/users.module';
import { LabelsController } from './labels.controller';
import { LabelsService } from './labels.service';
import { ProjectsController } from './projects.controller';
import { ProjectsService } from './projects.service';
import { TasksController } from './tasks.controller';
import { TasksDataPurger } from './tasks-data-purger';
import { TasksService } from './tasks.service';

@Module({
  imports: [UsersModule],
  controllers: [ProjectsController, LabelsController, TasksController],
  providers: [ProjectsService, LabelsService, TasksService, TasksDataPurger],
})
export class TasksModule {}
