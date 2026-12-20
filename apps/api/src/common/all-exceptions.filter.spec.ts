import {
  BadRequestException,
  HttpException,
  InternalServerErrorException,
} from '@nestjs/common';
import type { ArgumentsHost } from '@nestjs/common';
import { beforeEach, describe, expect, it, vi } from 'vitest';

import { AllExceptionsFilter } from './all-exceptions.filter';

const { reportError } = vi.hoisted(() => ({ reportError: vi.fn() }));
vi.mock('./sentry', () => ({ reportError }));

function host() {
  const json = vi.fn();
  const res = { status: vi.fn().mockReturnValue({ json }) };
  const req = { method: 'GET', path: '/api/v1/x' };
  const argumentsHost = {
    switchToHttp: () => ({ getRequest: () => req, getResponse: () => res }),
  } as unknown as ArgumentsHost;
  return { argumentsHost, res, json };
}

describe('AllExceptionsFilter and Sentry', () => {
  beforeEach(() => reportError.mockClear());

  it('reports an unexpected error and hides its details from the client', () => {
    const { argumentsHost, res, json } = host();
    const error = new Error('db password is hunter2');
    new AllExceptionsFilter().catch(error, argumentsHost);
    expect(reportError).toHaveBeenCalledWith(error, { route: 'GET /api/v1/x' });
    expect(res.status).toHaveBeenCalledWith(500);
    expect(JSON.stringify(json.mock.calls[0][0])).not.toContain('hunter2');
  });

  it('reports a 5xx HttpException too', () => {
    const { argumentsHost } = host();
    new AllExceptionsFilter().catch(
      new InternalServerErrorException('x'),
      argumentsHost,
    );
    expect(reportError).toHaveBeenCalledTimes(1);
  });

  it('does not report the caller’s mistakes (4xx)', () => {
    const { argumentsHost } = host();
    new AllExceptionsFilter().catch(
      new BadRequestException('bad'),
      argumentsHost,
    );
    new AllExceptionsFilter().catch(
      new HttpException('slow down', 429),
      argumentsHost,
    );
    expect(reportError).not.toHaveBeenCalled();
  });
});
