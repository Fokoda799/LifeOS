import { expect, type Page } from "@playwright/test";

const MAILPIT = process.env.E2E_MAILPIT_URL ?? "http://localhost:8025";

export const AUTH_FILE = "e2e/.auth/user.json";
export const USER_FILE = "e2e/.auth/user-email.txt";

/** The password every E2E user gets. Long enough for the API's rules. */
export const PASSWORD = "E2e-Passw0rd!";

export function uniqueEmail(prefix = "e2e"): string {
  return `${prefix}+${Date.now()}-${Math.floor(Math.random() * 1e6)}@lifeos.test`;
}

type MailpitMessage = { ID: string };

/** Poll Mailpit until a message for `email` arrives and return its 6-digit code. */
export async function readCode(email: string): Promise<string> {
  let code: string | undefined;
  await expect
    .poll(
      async () => {
        const search = await fetch(
          `${MAILPIT}/api/v1/search?query=${encodeURIComponent(`to:"${email}"`)}`,
        );
        if (!search.ok) return undefined;
        const { messages } = (await search.json()) as { messages?: MailpitMessage[] };
        const latest = messages?.[0];
        if (!latest) return undefined;
        const detail = await fetch(`${MAILPIT}/api/v1/message/${latest.ID}`);
        if (!detail.ok) return undefined;
        const { Text } = (await detail.json()) as { Text?: string };
        code = Text?.match(/\b(\d{6})\b/)?.[1];
        return code;
      },
      { message: `no verification email for ${email} in Mailpit`, timeout: 20_000 },
    )
    .toBeTruthy();
  return code as string;
}

/** A new account sees the welcome tour at once. Close it, and wait until that is saved. */
export async function skipTour(page: Page) {
  const close = page.locator(".driver-popover-close-btn");
  await expect(close).toBeVisible();
  await Promise.all([
    page.waitForResponse((r) => r.url().endsWith("/users/me") && r.request().method() === "PATCH"),
    close.click(),
  ]);
  await expect(page.locator(".driver-popover")).toHaveCount(0);
}

/**
 * Register through the UI (email, emailed code, password) and land on the dashboard.
 * The welcome tour is closed unless `keepTour` is set.
 */
export async function registerUser(
  page: Page,
  email: string,
  options: { password?: string; keepTour?: boolean } = {},
) {
  const password = options.password ?? PASSWORD;
  await page.goto("/en/register");
  await page.getByLabel("Email").fill(email);
  await page.getByRole("button", { name: "Continue" }).click();

  await page.waitForURL(/\/register\/verify/);
  await page.getByLabel("Verification code").fill(await readCode(email));

  await page.waitForURL(/\/register\/complete/);
  await page.getByRole("textbox", { name: "Password" }).fill(password);
  await page.getByRole("button", { name: "Create account" }).click();

  await page.waitForURL(/\/dashboard/);
  if (!options.keepTour) await skipTour(page);
}

export async function signOut(page: Page) {
  await page.getByRole("button", { name: "Account menu" }).first().click();
  await page.getByRole("menuitem", { name: "Sign out" }).click();
  await page.waitForURL(/\/login/);
}

/** Pick an option in an OptionSelect (Radix select) by its visible label. */
export async function choose(page: Page, trigger: string, option: string) {
  await page.getByLabel(trigger, { exact: true }).click();
  await page.getByRole("option", { name: option }).click();
}
