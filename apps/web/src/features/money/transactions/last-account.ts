// A per-browser convenience: the quick-add drawer opens on the account you used last.
const KEY = "lifeos.money.lastAccountId";

export function readLastAccount(): string | null {
  try {
    return localStorage.getItem(KEY);
  } catch {
    return null;
  }
}

export function writeLastAccount(id: string) {
  try {
    localStorage.setItem(KEY, id);
  } catch {
    // Storage can be blocked. The drawer just falls back to the first account.
  }
}
