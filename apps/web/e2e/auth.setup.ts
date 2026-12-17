import { expect, test as setup } from "@playwright/test";
import { mkdirSync, writeFileSync } from "node:fs";
import { AUTH_FILE, USER_FILE, registerUser, uniqueEmail } from "./helpers";

setup("register a user, add Money, save the session", async ({ page }) => {
  const email = uniqueEmail("main");
  await registerUser(page, email);

  // A new account has no tools; Money has to be added before /money works.
  await page.goto("/en/tools");
  await page
    .locator('article[data-tool="money"]')
    .getByRole("button", { name: "Add", exact: true })
    .click();
  await expect(page.getByText("added to your tools")).toBeVisible();

  await page.goto("/en/money");
  await expect(page).toHaveURL(/\/money/);

  mkdirSync("e2e/.auth", { recursive: true });
  await page.context().storageState({ path: AUTH_FILE });
  writeFileSync(USER_FILE, email);
});
