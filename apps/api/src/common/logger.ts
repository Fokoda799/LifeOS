import { ConsoleLogger } from '@nestjs/common';
import type { LogLevel, LoggerService } from '@nestjs/common';
import { requestContext } from './request-context';

export const LOG_LEVELS = [
  'fatal',
  'error',
  'warn',
  'log',
  'debug',
  'verbose',
] as const satisfies readonly LogLevel[];
export type AppLogLevel = (typeof LOG_LEVELS)[number];
export type LogFormat = 'json' | 'pretty';

/** Nest's own order: a level shows everything at or before it in LOG_LEVELS. */
export function levelsUpTo(level: AppLogLevel): LogLevel[] {
  return LOG_LEVELS.slice(0, LOG_LEVELS.indexOf(level) + 1);
}

/**
 * One JSON object per line on stdout, ready for any log collector. Lines written while a
 * request is handled carry its requestId (and userId once known), so one request can be traced
 * through every service it touched. Never pass secrets, passwords or tokens to a logger.
 */
export class JsonLogger implements LoggerService {
  private readonly enabled: ReadonlySet<LogLevel>;

  constructor(
    level: AppLogLevel,
    private readonly write: (line: string) => void = (line) =>
      process.stdout.write(`${line}\n`),
    private readonly now: () => Date = () => new Date(),
  ) {
    this.enabled = new Set(levelsUpTo(level));
  }

  log(message: unknown, ...params: unknown[]) {
    this.print('log', message, params);
  }
  error(message: unknown, ...params: unknown[]) {
    this.print('error', message, params);
  }
  warn(message: unknown, ...params: unknown[]) {
    this.print('warn', message, params);
  }
  debug(message: unknown, ...params: unknown[]) {
    this.print('debug', message, params);
  }
  verbose(message: unknown, ...params: unknown[]) {
    this.print('verbose', message, params);
  }
  fatal(message: unknown, ...params: unknown[]) {
    this.print('fatal', message, params);
  }

  private print(level: LogLevel, message: unknown, params: unknown[]) {
    if (!this.enabled.has(level)) return;

    // Nest appends the context last, and for errors a stack just before it.
    const rest = [...params];
    const context = typeof rest.at(-1) === 'string' ? rest.pop() : undefined;
    const last = rest.at(-1);
    let stack: string | undefined;
    if (last instanceof Error) {
      stack = last.stack;
      rest.pop();
    } else if (
      (level === 'error' || level === 'fatal') &&
      typeof last === 'string'
    ) {
      stack = last;
      rest.pop();
    }

    const store = requestContext.getStore();
    const base: Record<string, unknown> = {
      level,
      time: this.now().toISOString(),
      ...(context !== undefined && { context }),
      ...(store && { requestId: store.requestId, userId: store.userId }),
    };

    let body: Record<string, unknown>;
    if (message instanceof Error) {
      body = { msg: message.message, stack: stack ?? message.stack };
    } else if (message !== null && typeof message === 'object') {
      body = { ...(message as Record<string, unknown>) };
    } else {
      body = { msg: String(message), ...(stack && { stack }) };
    }
    // Plain fields can't overwrite the ones above.
    this.write(JSON.stringify({ ...body, ...base }));
  }
}

export function createLogger(options: {
  level: AppLogLevel;
  format: LogFormat;
}): LoggerService {
  return options.format === 'json'
    ? new JsonLogger(options.level)
    : new ConsoleLogger({ logLevels: levelsUpTo(options.level) });
}
