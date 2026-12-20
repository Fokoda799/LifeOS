import { readFileSync } from "node:fs";
import { expect, test } from "@playwright/test";
import {
  PASSWORD,
  USER_FILE,
  readCode,
  registerUser,
  signOut,
  skipTour,
  uniqueEmail,
} from "./helpers";

test.describe("authentication", () => {
  test("signed-out visitors are sent to the login page", async ({ page }) => {
    await page.goto("/en/money");
    await expect(page).toHaveURL(/\/login/);
  });

  test("a wrong password shows an error and keeps you on the login page", async ({ page }) => {
    const email = readFileSync(USER_FILE, "utf8");
    await page.goto("/en/login");
    await page.getByLabel("Email").fill(email);
    await page.getByLabel("Password").fill("definitely-not-it");
    await page.getByRole("button", { name: "Sign in" }).click();

    await expect(page.getByText("Wrong email or password.", { exact: true })).toBeVisible();
    await expect(page).toHaveURL(/\/login/);
  });

  test("the registered user can sign in, sign out and sign in again", async ({ page }) => {
    const email = readFileSync(USER_FILE, "utf8");
    for (let round = 0; round < 2; round++) {
      await page.goto("/en/login");
      await page.getByLabel("Email").fill(email);
      await page.getByLabel("Password").fill(PASSWORD);
      await page.getByRole("button", { name: "Sign in" }).click();
      await page.waitForURL(/\/dashboard/);
      await signOut(page);
    }
  });

  test("a new account gets the welcome tour once, and can replay it from Settings", async ({
    page,
  }) => {
    await registerUser(page, uniqueEmail("tour"), { keepTour: true });

    const popover = page.locator(".driver-popover");
    await expect(popover.getByText("Welcome to LifeOS")).toBeVisible();
    await expect(popover.getByText("1 / 7")).toBeVisible();

    await popover.getByRole("button", { name: "Next" }).click();
    await expect(popover.getByText("Your tools")).toBeVisible();
    await popover.getByRole("button", { name: "Back" }).click();
    await expect(popover.getByText("Welcome to LifeOS")).toBeVisible();

    // Skipping counts as finishing: it must not come back after a reload.
    await skipTour(page);
    await page.reload();
    await expect(page.getByRole("heading", { name: "Dashboard" })).toBeVisible();
    await page.waitForTimeout(1500);
    await expect(popover).toHaveCount(0);

    await page.goto("/en/settings");
    await page.getByRole("button", { name: "Replay the tour" }).click();
    await expect(popover.getByText("Welcome to LifeOS")).toBeVisible();
  });

  test("a forgotten password can be reset with the emailed code", async ({ page }) => {
    // Uses its own user so the shared one keeps its password.
    const email = uniqueEmail("reset");
    await registerUser(page, email);
    await signOut(page);

    await page.goto("/en/forgot-password");
    await page.getByLabel("Email").fill(email);
    await page.getByRole("button", { name: "Continue" }).click();

    await page.waitForURL(/\/forgot-password\/verify/);
    await page.getByLabel("Verification code").fill(await readCode(email));

    await page.waitForURL(/\/forgot-password\/reset/);
    const fresh = "New-E2e-Passw0rd!";
    await page.getByRole("textbox", { name: "Password" }).fill(fresh);
    await page.getByRole("button", { name: "Reset password" }).click();
    // Success performs a full-page redirect, which can clear the transient toast.
    await page.waitForURL(/\/login/);
    await page.getByLabel("Email").fill(email);
    await page.getByLabel("Password").fill(fresh);
    await page.getByRole("button", { name: "Sign in" }).click();
    await page.waitForURL(/\/dashboard/);
  });
});
