import { describe, expect, it } from 'vitest';
import { clientKey, CLIENT_IP_HEADER, PROXY_SECRET_HEADER } from './client-key';

const SECRET = 's'.repeat(32);
const req = (
  headers: Record<string, string | string[]>,
  ip = '76.76.21.9',
) => ({
  ip,
  headers,
});

describe('clientKey', () => {
  it('uses the connection address when no proxy is involved', () => {
    expect(clientKey(req({}), SECRET)).toEqual({
      key: '76.76.21.9',
      source: 'socket',
    });
  });

  it('believes the forwarded visitor IP when the proxy secret matches', () => {
    const r = req({
      [CLIENT_IP_HEADER]: '41.248.10.5',
      [PROXY_SECRET_HEADER]: SECRET,
    });
    expect(clientKey(r, SECRET)).toEqual({
      key: '41.248.10.5',
      source: 'forwarded',
    });
  });

  it('ignores a forwarded IP with the wrong or a missing secret', () => {
    const wrong = req({
      [CLIENT_IP_HEADER]: '1.2.3.4',
      [PROXY_SECRET_HEADER]: 'x'.repeat(32),
    });
    const none = req({ [CLIENT_IP_HEADER]: '1.2.3.4' });
    expect(clientKey(wrong, SECRET).key).toBe('76.76.21.9');
    expect(clientKey(none, SECRET).key).toBe('76.76.21.9');
  });

  it('ignores the header entirely when no PROXY_SECRET is configured', () => {
    const r = req({
      [CLIENT_IP_HEADER]: '1.2.3.4',
      [PROXY_SECRET_HEADER]: SECRET,
    });
    expect(clientKey(r, undefined).source).toBe('socket');
    expect(clientKey(r, '').source).toBe('socket');
  });

  it('rejects a forwarded value that is not an IP address', () => {
    const r = req({
      [CLIENT_IP_HEADER]: 'not-an-ip, 1.2.3.4',
      [PROXY_SECRET_HEADER]: SECRET,
    });
    expect(clientKey(r, SECRET)).toEqual({
      key: '76.76.21.9',
      source: 'socket',
    });
  });

  it('copes with repeated headers and a missing connection address', () => {
    const r = {
      headers: {
        [CLIENT_IP_HEADER]: ['9.9.9.9'],
        [PROXY_SECRET_HEADER]: [SECRET],
      },
    };
    expect(clientKey(r, SECRET).key).toBe('9.9.9.9');
    expect(clientKey({ headers: {} }, SECRET).key).toBe('unknown');
  });
});
