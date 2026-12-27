import { Module } from '@nestjs/common';
import { UsersModule } from '../users/users.module';
import { ExercisesController } from './exercises.controller';
import { ExercisesService } from './exercises.service';
import { SessionsController } from './sessions.controller';
import { SessionsService } from './sessions.service';
import { TemplatesController } from './templates.controller';
import { TemplatesService } from './templates.service';
import { TrainingDataPurger } from './training-data-purger';

@Module({
  imports: [UsersModule],
  controllers: [ExercisesController, TemplatesController, SessionsController],
  providers: [
    ExercisesService,
    TemplatesService,
    SessionsService,
    TrainingDataPurger,
  ],
})
export class TrainingModule {}
