import { Module } from '@nestjs/common';
import { UsersModule } from '../users/users.module';
import { ExercisesController } from './exercises.controller';
import { ExercisesService } from './exercises.service';
import { TrainingDataPurger } from './training-data-purger';

@Module({
  imports: [UsersModule],
  controllers: [ExercisesController],
  providers: [ExercisesService, TrainingDataPurger],
})
export class TrainingModule {}
