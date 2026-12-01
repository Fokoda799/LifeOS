import { z } from "zod";
import { categoryColorSchema, categoryIconSchema } from "./categories";
import { currencySchema } from "./common";
import { minorUnitsSchema } from "./money";
import { positiveMinorUnitsSchema, transactionDateSchema } from "./transactions";

const idSchema = z.cuid();
const noteSchema = z.string().trim().max(200);
const nameSchema = z.string().trim().min(1).max(60);

export const MAX_GOALS_PER_USER = 50;

export const goalSchema = z.object({
  id: z.string(),
  name: z.string(),
  /** An icon key or a single emoji, like a category's. */
  icon: z.string(),
  color: categoryColorSchema,
  currency: currencySchema,
  targetAmount: minorUnitsSchema,
  /** Deposits minus withdrawals. Computed, never stored. Never below zero. */
  saved: minorUnitsSchema,
  deadline: transactionDateSchema.nullable(),
  archivedAt: z.iso.datetime().nullable(),
  createdAt: z.iso.datetime(),
});
export type Goal = z.infer<typeof goalSchema>;

export const goalsResponseSchema = z.object({ goals: z.array(goalSchema) });
export type GoalsResponse = z.infer<typeof goalsResponseSchema>;

export const listGoalsQuerySchema = z.object({
  includeArchived: z
    .enum(["true", "false"])
    .default("false")
    .transform((v) => v === "true"),
});

export const createGoalSchema = z.strictObject({
  name: nameSchema,
  icon: categoryIconSchema.default("wallet"),
  color: categoryColorSchema.default("teal"),
  currency: currencySchema.optional().describe("Defaults to the user's currency"),
  targetAmount: positiveMinorUnitsSchema,
  /** The day to have it saved by. */
  deadline: transactionDateSchema.optional(),
});
export type CreateGoalInput = z.input<typeof createGoalSchema>;

// currency is not editable: money saved is counted in it.
export const updateGoalSchema = z.strictObject({
  name: nameSchema.optional(),
  icon: categoryIconSchema.optional(),
  color: categoryColorSchema.optional(),
  targetAmount: positiveMinorUnitsSchema.optional(),
  /** null removes the deadline. */
  deadline: transactionDateSchema.nullable().optional(),
  archived: z.boolean().optional(),
});
export type UpdateGoalInput = z.input<typeof updateGoalSchema>;

export const goalIdSchema = idSchema;
export const contributionIdSchema = idSchema;

export const CONTRIBUTION_KINDS = ["deposit", "withdrawal"] as const;
export const contributionKindSchema = z.enum(CONTRIBUTION_KINDS);
export type ContributionKind = z.infer<typeof contributionKindSchema>;

export const contributionSchema = z.object({
  id: z.string(),
  goalId: z.string(),
  kind: contributionKindSchema,
  /** Always greater than zero. The kind gives the direction. */
  amount: minorUnitsSchema,
  date: transactionDateSchema,
  note: z.string().nullable(),
  createdAt: z.iso.datetime(),
});
export type Contribution = z.infer<typeof contributionSchema>;

export const contributionsResponseSchema = z.object({
  /** Newest first, at most 200. */
  contributions: z.array(contributionSchema),
});
export type ContributionsResponse = z.infer<typeof contributionsResponseSchema>;

export const createContributionSchema = z.strictObject({
  kind: contributionKindSchema,
  amount: positiveMinorUnitsSchema,
  date: transactionDateSchema,
  note: noteSchema.optional(),
});
export type CreateContributionInput = z.input<typeof createContributionSchema>;

/** How much of the target is saved: whole percent, rounded down, capped at 100. */
export function goalProgress(saved: string, target: string): { percent: number; reached: boolean } {
  const have = BigInt(saved);
  const goal = BigInt(target);
  if (goal <= 0n) return { percent: 0, reached: false };
  const reached = have >= goal;
  const percent = have <= 0n ? 0 : reached ? 100 : Number((have * 100n) / goal);
  return { percent, reached };
}

/**
 * What to put aside each month to reach the target by the deadline. Part of a month counts as
 * a whole one, and the last month is never skipped. Null without a deadline, once the goal is
 * reached, or after the deadline.
 */
export function monthlyNeeded(
  saved: string,
  target: string,
  deadline: string | null,
  today: string,
): string | null {
  const remaining = BigInt(target) - BigInt(saved);
  if (!deadline || remaining <= 0n || deadline < today) return null;
  const [ty, tm, td] = today.split("-").map(Number);
  const [dy, dm, dd] = deadline.split("-").map(Number);
  const months = Math.max(1, (dy - ty) * 12 + (dm - tm) + (dd > td ? 1 : 0));
  const m = BigInt(months);
  return ((remaining + m - 1n) / m).toString();
}
