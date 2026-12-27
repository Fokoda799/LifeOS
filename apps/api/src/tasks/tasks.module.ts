import { Module } from '@nestjs/common';
import { MailModule } from '../mail/mail.module';
import { UsersModule } from '../users/users.module';
import { LabelsController } from './labels.controller';
import { LabelsService } from './labels.service';
import { ProjectsController } from './projects.controller';
import { ProjectsService } from './projects.service';
import { TaskRemindersScheduler } from './task-reminders.scheduler';
import { TaskRemindersService } from './task-reminders.service';
import { TaskSettingsController } from './task-settings.controller';
import { TaskSettingsService } from './task-settings.service';
import { TasksController } from './tasks.controller';
import { TasksDataPurger } from './tasks-data-purger';
import { TasksService } from './tasks.service';

@Module({
  imports: [UsersModule, MailModule],
  controllers: [
    ProjectsController,
    LabelsController,
    TaskSettingsController,
    TasksController,
  ],
  providers: [
    ProjectsService,
    LabelsService,
    TasksService,
    TaskSettingsService,
    TaskRemindersService,
    TaskRemindersScheduler,
    TasksDataPurger,
  ],
})
export class TasksModule {}
