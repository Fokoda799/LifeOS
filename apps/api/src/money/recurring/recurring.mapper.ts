import type {
  Recurring,
  RecurrenceFrequency,
  TransactionType,
} from '@lifeos/shared';

export type RecurringRow = {
  id: string;
  type: TransactionType;
  amount: bigint;
  currency: string;
  accountId: string;
  toAccountId: string | null;
  categoryId: string | null;
  note: string | null;
  frequency: RecurrenceFrequency;
  interval: number;
  startsOn: Date;
  endsOn: Date | null;
  runCount: number;
  nextRunOn: Date | null;
  paused: boolean;
  createdAt: Date;
};

const day = (d: Date) => d.toISOString().slice(0, 10);

/** Dates are calendar days stored at UTC midnight. BigInt in, strings out. */
export function toRecurringDto(row: RecurringRow): Recurring {
  return {
    id: row.id,
    type: row.type,
    amount: row.amount.toString(),
    currency: row.currency,
    accountId: row.accountId,
    toAccountId: row.toAccountId,
    categoryId: row.categoryId,
    note: row.note,
    frequency: row.frequency,
    interval: row.interval,
    startsOn: day(row.startsOn),
    endsOn: row.endsOn ? day(row.endsOn) : null,
    nextRunOn: row.nextRunOn ? day(row.nextRunOn) : null,
    paused: row.paused,
    createdAt: row.createdAt.toISOString(),
  };
}
