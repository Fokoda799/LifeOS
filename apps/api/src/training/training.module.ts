import { Module } from '@nestjs/common';
import { UsersModule } from '../users/users.module';
import { ExercisesController } from './exercises.controller';
import { ExercisesService } from './exercises.service';
import { FootballController } from './football.controller';
import { FootballService } from './football.service';
import { SessionsController } from './sessions.controller';
import { SessionsService } from './sessions.service';
import { TemplatesController } from './templates.controller';
import { TemplatesService } from './templates.service';
import { TrainingDataPurger } from './training-data-purger';

@Module({
  imports: [UsersModule],
  controllers: [
    ExercisesController,
    TemplatesController,
    SessionsController,
    FootballController,
  ],
  controllers: [ExercisesController, TemplatesController, SessionsController],
  providers: [
    ExercisesService,
    TemplatesService,
    SessionsService,
    FootballService,
    TrainingDataPurger,
  ],
})
export class TrainingModule {}
