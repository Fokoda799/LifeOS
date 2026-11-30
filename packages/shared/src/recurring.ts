import { z } from "zod";
import { currencySchema } from "./common";
import { minorUnitsSchema } from "./money";
import {
  positiveMinorUnitsSchema,
  transactionDateSchema,
  transactionTypeSchema,
} from "./transactions";

const idSchema = z.cuid();
const noteSchema = z.string().trim().max(200);

export const RECURRENCE_FREQUENCIES = ["weekly", "monthly", "yearly"] as const;
export const recurrenceFrequencySchema = z.enum(RECURRENCE_FREQUENCIES);
export type RecurrenceFrequency = z.infer<typeof recurrenceFrequencySchema>;

export const MAX_RECURRENCE_INTERVAL = 12;
/** "Every N weeks/months/years". */
const intervalSchema = z.number().int().min(1).max(MAX_RECURRENCE_INTERVAL);

export const recurringSchema = z.object({
  id: z.string(),
  type: transactionTypeSchema,
  amount: minorUnitsSchema,
  currency: currencySchema,
  accountId: z.string(),
  toAccountId: z.string().nullable(),
  categoryId: z.string().nullable(),
  note: z.string().nullable(),
  frequency: recurrenceFrequencySchema,
  interval: z.number().int(),
  /** The first occurrence. The day of the month is taken from it (clamped in short months). */
  startsOn: transactionDateSchema,
  endsOn: transactionDateSchema.nullable(),
  /** The next transaction to be created. Null once the series has ended. */
  nextRunOn: transactionDateSchema.nullable(),
  paused: z.boolean(),
  createdAt: z.iso.datetime(),
});
export type Recurring = z.infer<typeof recurringSchema>;

export const recurringListSchema = z.object({ recurring: z.array(recurringSchema) });
export type RecurringList = z.infer<typeof recurringListSchema>;

const scheduleFields = {
  frequency: recurrenceFrequencySchema,
  interval: intervalSchema.default(1),
  startsOn: transactionDateSchema,
  /** Inclusive. Leave out to repeat until stopped. */
  endsOn: transactionDateSchema.optional(),
  note: noteSchema.optional(),
};

const validEnd = (v: { startsOn: string; endsOn?: string }) => !v.endsOn || v.endsOn >= v.startsOn;
const endError = { message: "`endsOn` must not be before `startsOn`", path: ["endsOn"] };

const createCashFlowSchema = z
  .strictObject({
    type: z.enum(["income", "expense"]),
    amount: positiveMinorUnitsSchema,
    accountId: idSchema,
    categoryId: idSchema,
    ...scheduleFields,
  })
  .refine(validEnd, endError);

const createTransferSchema = z
  .strictObject({
    type: z.literal("transfer"),
    amount: positiveMinorUnitsSchema,
    accountId: idSchema.describe("Source account"),
    toAccountId: idSchema.describe("Destination account, in the same currency"),
    ...scheduleFields,
  })
  .refine(validEnd, endError)
  .refine((v) => v.accountId !== v.toAccountId, {
    message: "Choose two different accounts",
    path: ["toAccountId"],
  });

export const createRecurringSchema = z.discriminatedUnion("type", [
  createCashFlowSchema,
  createTransferSchema,
]);
export type CreateRecurringInput = z.input<typeof createRecurringSchema>;

// type, frequency, interval and startsOn are not editable: delete the rule and add a new one.
export const updateRecurringSchema = z.strictObject({
  amount: positiveMinorUnitsSchema.optional(),
  accountId: idSchema.optional(),
  toAccountId: idSchema.optional(),
  categoryId: idSchema.optional(),
  /** null clears the note. */
  note: noteSchema.nullable().optional(),
  /** null repeats until stopped. */
  endsOn: transactionDateSchema.nullable().optional(),
  /** Resuming skips the occurrences missed while paused. */
  paused: z.boolean().optional(),
});
export type UpdateRecurringInput = z.input<typeof updateRecurringSchema>;

export const recurringIdSchema = idSchema;

export const runRecurringResultSchema = z.object({
  /** How many transactions were created. */
  created: z.number().int(),
});
export type RunRecurringResult = z.infer<typeof runRecurringResultSchema>;
