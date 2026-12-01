import type { ContributionKind } from '@lifeos/shared';

export type SumRow = { kind: ContributionKind; sum: bigint };

/** Deposits minus withdrawals, never below zero (the service refuses to go there). */
export function netSaved(rows: SumRow[]): bigint {
  let total = 0n;
  for (const r of rows) total += r.kind === 'deposit' ? r.sum : -r.sum;
  return total < 0n ? 0n : total;
}
