import { NestFactory } from '@nestjs/core';
import type { NestExpressApplication } from '@nestjs/platform-express';
import { ConfigService } from '@nestjs/config';
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';
import cookieParser from 'cookie-parser';
import { AppModule } from './app.module';
import { AllExceptionsFilter } from './common/all-exceptions.filter';
import { applySecurity } from './common/security';
import type { Env } from './config/env';

async function bootstrap() {
  const app = await NestFactory.create<NestExpressApplication>(AppModule, {
    // Parsers and their size limits are set in applySecurity.
    bodyParser: false,
  });
  const config = app.get<ConfigService<Env, true>>(ConfigService);
  const isProd = config.get('NODE_ENV', { infer: true }) === 'production';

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

  await app.listen(config.get('PORT', { infer: true }));
}

void bootstrap();
