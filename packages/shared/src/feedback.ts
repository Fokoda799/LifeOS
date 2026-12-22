import { z } from "zod";

export const FEEDBACK_CATEGORIES = ["bug", "idea", "praise", "other"] as const;
export const feedbackCategorySchema = z.enum(FEEDBACK_CATEGORIES);
export type FeedbackCategory = z.infer<typeof feedbackCategorySchema>;

export const FEEDBACK_MAX_LENGTH = 2000;

/** What the beta testers send from the in-app "Send feedback" form. */
export const createFeedbackSchema = z.object({
  category: feedbackCategorySchema,
  message: z.string().trim().min(5).max(FEEDBACK_MAX_LENGTH),
  /** The screen it was sent from, e.g. /en/money/budgets. Helps reproduce bugs. */
  page: z.string().trim().max(200).optional(),
});
export type CreateFeedbackInput = z.input<typeof createFeedbackSchema>;

export const feedbackReceivedSchema = z.object({ id: z.string() });
export type FeedbackReceived = z.infer<typeof feedbackReceivedSchema>;
