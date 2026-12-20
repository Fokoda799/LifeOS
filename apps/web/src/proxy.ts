import createMiddleware from "next-intl/middleware";
import { NextResponse, type NextRequest } from "next/server";
import { routing } from "./i18n/routing";

const intl = createMiddleware(routing);

/**
 * On Vercel the API is a separate project with its own address. The browser only ever talks to
 * this app (NEXT_PUBLIC_API_URL=/api/v1), and we forward those calls to API_ORIGIN, so the login
 * cookies stay first-party. Without API_ORIGIN (local development, where the browser calls the API
 * directly) nothing here applies.
 *
 * Vercel overwrites X-Forwarded-For with this app's own address on the way to the API, so the API
 * could not tell visitors apart for rate limiting. We pass the visitor's IP along, signed with
 * PROXY_SECRET, which the API only trusts when the secret matches.
 */
function forwardToApi(req: NextRequest) {
  const origin = process.env.API_ORIGIN;
  if (!origin) return NextResponse.next();

  const headers = new Headers(req.headers);
  // Never let the visitor choose these two.
  headers.delete("x-lifeos-client-ip");
  headers.delete("x-lifeos-proxy-secret");
  const ip = req.headers.get("x-forwarded-for")?.split(",")[0]?.trim();
  const secret = process.env.PROXY_SECRET;
  if (ip && secret) {
    headers.set("x-lifeos-client-ip", ip);
    headers.set("x-lifeos-proxy-secret", secret);
  }

  const target = new URL(`${req.nextUrl.pathname}${req.nextUrl.search}`, origin);
  return NextResponse.rewrite(target, { request: { headers } });
}

export default function proxy(req: NextRequest) {
  if (req.nextUrl.pathname.startsWith("/api/v1/")) return forwardToApi(req);
  return intl(req);
}

export const config = {
  matcher: ["/api/v1/:path*", "/((?!api|trpc|_next|_vercel|.*\\..*).*)"],
};
