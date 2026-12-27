import { Module } from '@nestjs/common';
import { AppController } from './app.controller.js';
import { AppService } from './app.service.js';
import { validateEnv } from './config/env.js';
import { ConfigModule } from '@nestjs/config';
import { PrismaModule } from './prisma/prisma.module.js';
import { HealthController } from './health.controller.js';
import { UsersModule } from './users/users.module.js';
import { AuthModule } from './auth/auth.module.js';
import { MoneyModule } from './money/money.module.js';
import { TasksModule } from './tasks/tasks.module.js';
import { TrainingModule } from './training/training.module.js';
import { ScheduleModule } from '@nestjs/schedule';
import { ThrottleModule } from './common/throttle.module.js';
import { CronModule } from './common/cron.js';
import { FeedbackModule } from './feedback/feedback.module.js';

@Module({
  imports: [
    // Before AuthModule on purpose: see ThrottleModule.
    ThrottleModule,
    AuthModule,
    ConfigModule.forRoot({
      isGlobal: true,
      envFilePath: ['.env', '../../.env'],
      validate: validateEnv,
    }),
    MoneyModule,
    TasksModule,
    TrainingModule,
    PrismaModule,
    // Off on a serverless host (INTERNAL_SCHEDULER=false): nothing keeps running there, so the
    // jobs are started by GET /api/v1/cron/<job> instead. Read here, after ConfigModule has
    // loaded the .env files into process.env.
    ...(process.env.INTERNAL_SCHEDULER === 'false'
      ? []
      : [ScheduleModule.forRoot()]),
    CronModule,
    UsersModule,
    FeedbackModule,
  ],
  controllers: [AppController, HealthController],
  providers: [AppService],
})
export class AppModule {}
