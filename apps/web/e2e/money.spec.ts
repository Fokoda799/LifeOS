import { readFileSync } from "node:fs";
import { expect, test, type Page } from "@playwright/test";

const ACCOUNT = `E2E Wallet ${Date.now()}`;

async function addTransaction(
  page: Page,
  type: "Income" | "Expense",
  amount: string,
  note: string,
) {
  await page.goto("/en/money/transactions");
  await page.getByRole("button", { name: "New transaction" }).first().click();
  const dialog = page.getByRole("dialog");
  await dialog.getByText(type, { exact: true }).click();
  await dialog.getByLabel("Amount").fill(amount);
  // The first category tile is enough; the test is about the money, not the category.
  await dialog.getByRole("button", { pressed: false }).first().click();
  await dialog.getByLabel("Note").fill(note);
  await dialog.getByRole("button", { name: "Add transaction" }).click();
  await expect(page.getByText("Transaction added.")).toBeVisible();
}

test.describe.serial("money core flow", () => {
  test("the Money tool is available to the signed-in user", async ({ page }) => {
    await page.goto("/en/money");
    await expect(page).toHaveURL(/\/money/);
  });

  test("create an account with an opening balance", async ({ page }) => {
    await page.goto("/en/money/accounts");
    await page.getByRole("button", { name: "New account" }).first().click();

    const dialog = page.getByRole("dialog");
    await dialog.getByLabel("Name").fill(ACCOUNT);
    await dialog.getByLabel("Opening balance").fill("1000");
    await dialog.getByRole("button", { name: "Create account" }).click();

    await expect(page.getByText("Account created.")).toBeVisible();
    const card = page
      .locator("article")
      .filter({ has: page.getByRole("heading", { name: ACCOUNT }) });
    await expect(card).toContainText(/1,000\.00/);
  });

  test("an expense and an income move the balance", async ({ page }) => {
    await addTransaction(page, "Expense", "250.50", "e2e groceries");
    await addTransaction(page, "Income", "100", "e2e refund");

    await page.goto("/en/money/accounts");
    // 1000 - 250.50 + 100 = 849.50
    await expect(page.getByText(ACCOUNT).first()).toBeVisible();
    await expect(page.getByText(/849\.50/).first()).toBeVisible();
  });

  test("transactions are listed and searchable", async ({ page }) => {
    await page.goto("/en/money/transactions");
    await expect(page.getByText("e2e groceries")).toBeVisible();
    await expect(page.getByText("e2e refund")).toBeVisible();

    await page.getByPlaceholder("Search notes").fill("groceries");
    await expect(page.getByText("e2e groceries")).toBeVisible();
    await expect(page.getByText("e2e refund")).toBeHidden();
  });

  test("the dashboard and reports pages load without errors", async ({ page }) => {
    const errors: string[] = [];
    page.on("pageerror", (e) => errors.push(e.message));
    for (const path of [
      "money",
      "money/budgets",
      "money/goals",
      "money/reports",
      "money/recurring",
    ]) {
      await page.goto(`/en/${path}`, { waitUntil: "domcontentloaded" });
      await expect(page.locator("main")).toBeVisible();
    }
    expect(errors).toEqual([]);
  });

  test("a backup downloads as JSON and contains the account", async ({ page }) => {
    await page.goto("/en/money/backup");
    const [download] = await Promise.all([
      page.waitForEvent("download"),
      page.getByRole("button", { name: "Download backup" }).click(),
    ]);
    expect(download.suggestedFilename()).toMatch(/^lifeos-money-backup-.*\.json$/);

    const path = await download.path();
    const body = readFileSync(path, "utf8");
    expect(body).toContain(ACCOUNT);
    expect(body).toContain("e2e groceries");
  });
});
