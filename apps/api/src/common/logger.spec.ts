import { describe, expect, it } from 'vitest';
import { JsonLogger, levelsUpTo } from './logger';
import { requestContext } from './request-context';

function setup(level: Parameters<typeof levelsUpTo>[0] = 'log') {
  const lines: Record<string, unknown>[] = [];
  const logger = new JsonLogger(
    level,
    (line) => lines.push(JSON.parse(line)),
    () => new Date('2026-12-17T10:00:00.000Z'),
  );
  return { logger, lines };
}

describe('levelsUpTo', () => {
  it('keeps every level at or above the chosen one', () => {
    expect(levelsUpTo('warn')).toEqual(['fatal', 'error', 'warn']);
    expect(levelsUpTo('verbose')).toHaveLength(6);
  });
});

describe('JsonLogger', () => {
  it('writes one JSON object per line with level, time, context and message', () => {
    const { logger, lines } = setup();
    logger.log('Created 3 rules', 'RecurringScheduler');
    expect(lines).toEqual([
      {
        level: 'log',
        time: '2026-12-17T10:00:00.000Z',
        context: 'RecurringScheduler',
        msg: 'Created 3 rules',
      },
    ]);
  });

  it('hides levels below the configured one', () => {
    const { logger, lines } = setup('warn');
    logger.log('quiet');
    logger.debug('quiet');
    logger.warn('loud');
    logger.error('louder');
    expect(lines.map((l) => l.level)).toEqual(['warn', 'error']);
  });

  it('puts the stack of an error in its own field', () => {
    const { logger, lines } = setup();
    logger.error('Something broke', 'Error: x\n    at here', 'Ctx');
    expect(lines[0]).toMatchObject({
      msg: 'Something broke',
      stack: 'Error: x\n    at here',
      context: 'Ctx',
    });
  });

  it('accepts an Error object and keeps its stack', () => {
    const { logger, lines } = setup();
    const error = new Error('boom');
    logger.error('Rule failed', error, 'Ctx');
    expect(lines[0]).toMatchObject({ msg: 'Rule failed', stack: error.stack });
    expect(logger).toBeDefined();
  });

  it('spreads an object message into fields', () => {
    const { logger, lines } = setup();
    logger.log({ msg: 'request', status: 200 }, 'HTTP');
    expect(lines[0]).toMatchObject({
      msg: 'request',
      status: 200,
      context: 'HTTP',
    });
  });

  it('adds the request id and user id while a request is handled', () => {
    const { logger, lines } = setup();
    requestContext.run({ requestId: 'req-12345678', userId: 'u1' }, () =>
      logger.log('inside'),
    );
    logger.log('outside');
    expect(lines[0]).toMatchObject({ requestId: 'req-12345678', userId: 'u1' });
    expect(lines[1]).not.toHaveProperty('requestId');
  });

  it('does not let a logged field overwrite the level or the request id', () => {
    const { logger, lines } = setup();
    requestContext.run({ requestId: 'real-id-1234' }, () =>
      logger.log({ msg: 'x', level: 'fatal', requestId: 'forged' }),
    );
    expect(lines[0]).toMatchObject({ level: 'log', requestId: 'real-id-1234' });
  });
});
