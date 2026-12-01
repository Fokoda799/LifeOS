import type {
  CategoryColor,
  Contribution,
  ContributionKind,
  Goal,
} from '@lifeos/shared';

type GoalRow = {
  id: string;
  name: string;
  icon: string;
  color: string;
  currency: string;
  targetAmount: bigint;
  deadline: Date | null;
  archivedAt: Date | null;
  createdAt: Date;
};

type ContributionRow = {
  id: string;
  goalId: string;
  kind: ContributionKind;
  amount: bigint;
  date: Date;
  note: string | null;
  createdAt: Date;
};

/** BigInt in, strings out. Dates are calendar days stored at UTC midnight. */
export function toGoalDto(row: GoalRow, saved: bigint = 0n): Goal {
  return {
    id: row.id,
    name: row.name,
    icon: row.icon,
    color: row.color as CategoryColor,
    currency: row.currency,
    targetAmount: row.targetAmount.toString(),
    saved: saved.toString(),
    deadline: row.deadline ? row.deadline.toISOString().slice(0, 10) : null,
    archivedAt: row.archivedAt ? row.archivedAt.toISOString() : null,
    createdAt: row.createdAt.toISOString(),
  };
}

export function toContributionDto(row: ContributionRow): Contribution {
  return {
    id: row.id,
    goalId: row.goalId,
    kind: row.kind,
    amount: row.amount.toString(),
    date: row.date.toISOString().slice(0, 10),
    note: row.note,
    createdAt: row.createdAt.toISOString(),
  };
}
