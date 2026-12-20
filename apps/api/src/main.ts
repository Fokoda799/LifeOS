import { NestFactory } from '@nestjs/core';
import type { NestExpressApplication } from '@nestjs/platform-express';
import { ConfigService } from '@nestjs/config';
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';
import cookieParser from 'cookie-parser';
import { AppModule } from './app.module';
import { AllExceptionsFilter } from './common/all-exceptions.filter';
import { createLogger } from './common/logger';
import { requestLogging } from './common/request-logging';
import { applySecurity } from './common/security';
import { initSentry } from './common/sentry';
import type { Env } from './config/env';
import dns from 'node:dns/promises';

async function bootstrap() {
  const app = await NestFactory.create<NestExpressApplication>(AppModule, {
    // Parsers and their size limits are set in applySecurity.
    bodyParser: false,
    // Held until the real logger below is configured, so early lines aren't lost.
    bufferLogs: true,
  });
  const config = app.get<ConfigService<Env, true>>(ConfigService);
  const nodeEnv = config.get('NODE_ENV', { infer: true });
  const isProd = nodeEnv === 'production';

  const logFormat =
    config.get('LOG_FORMAT', { infer: true }) ?? (isProd ? 'json' : 'pretty');
  const logger = createLogger({
    level: config.get('LOG_LEVEL', { infer: true }),
    format: logFormat,
  });
  app.useLogger(logger);
  initSentry({
    dsn: config.get('SENTRY_DSN', { infer: true }),
    environment: nodeEnv,
    release: config.get('SENTRY_RELEASE', { infer: true }),
  });
  // First, so every response (even a rejected body) has a request id and gets logged.
  app.use(requestLogging(logger, { json: logFormat === 'json' }));

  applySecurity(app, {
    isProd,
    trustProxy: config.get('TRUST_PROXY', { infer: true }),
  });
  app.use(cookieParser());
  app.setGlobalPrefix('api/v1');
  app.useGlobalFilters(new AllExceptionsFilter());
  app.enableCors({
    // One exact origin, never a wildcard: the web app sends cookies.
    origin: config.get('WEB_ORIGIN', { infer: true }),
    credentials: true,
    maxAge: 600,
  });

  // API docs: development only for now.
  if (!isProd) {
    const document = SwaggerModule.createDocument(
      app,
      new DocumentBuilder()
        .setTitle('LifeOS API')
        .setDescription('Shared API for the LifeOS web and mobile apps')
        .setVersion('0.1.0')
        .addBearerAuth()
        .addCookieAuth('access_token')
        .build(),
    );
    SwaggerModule.setup('docs', app, document);
  }

  try {
    const addresses = await dns.lookup('sandbox.smtp.mailtrap.io', {
      all: true,
    });

    logger.log({
      message: 'Mailtrap DNS lookup successful',
      addresses,
    });
  } catch (error) {
    logger.error({
      message: 'Mailtrap DNS lookup failed',
      error,
    });
  }

  await app.listen(config.get('PORT', { infer: true }));
}

void bootstrap();
