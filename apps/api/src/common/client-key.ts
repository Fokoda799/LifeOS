import { timingSafeEqual } from 'node:crypto';
import { isIP } from 'node:net';

/** Set by the web app's proxy: the visitor's IP, and a shared secret proving the proxy sent it. */
export const CLIENT_IP_HEADER = 'x-lifeos-client-ip';
export const PROXY_SECRET_HEADER = 'x-lifeos-proxy-secret';

type RequestLike = {
  ip?: string;
  headers: Record<string, string | string[] | undefined>;
};

function first(value: string | string[] | undefined): string | undefined {
  return Array.isArray(value) ? value[0] : value;
}

export function safeEqual(a: string, b: string): boolean {
  const left = Buffer.from(a);
  const right = Buffer.from(b);
  return left.length === right.length && timingSafeEqual(left, right);
}

/**
 * Who is calling, for rate limiting.
 *
 * When the web app proxies /api/v1 to this API (the Vercel setup), every request reaches us from
 * the proxy, and Vercel overwrites X-Forwarded-For with the proxy's address, so all visitors
 * would share one limit. The proxy therefore adds the visitor's IP plus PROXY_SECRET. The IP is
 * only believed when the secret matches, so nobody else can choose their own rate-limit bucket.
 * Everyone else (direct calls, mobile apps) is identified by the connection, as before.
 */
export function clientKey(
  req: RequestLike,
  proxySecret?: string,
): { key: string; source: 'forwarded' | 'socket' } {
  const secret = first(req.headers[PROXY_SECRET_HEADER]);
  const forwarded = first(req.headers[CLIENT_IP_HEADER])?.trim();
  if (
    proxySecret &&
    secret &&
    safeEqual(secret, proxySecret) &&
    forwarded &&
    isIP(forwarded)
  ) {
    return { key: forwarded, source: 'forwarded' };
  }
  return { key: req.ip ?? 'unknown', source: 'socket' };
}
