import { z } from "zod";

export const MAX_TEMPLATES_PER_USER = 50;
export const MAX_TEMPLATE_ITEMS = 30;

const idSchema = z.cuid();
export const templateIdSchema = idSchema;

const nameSchema = z.string().trim().min(1).max(80);
const notesSchema = z.string().trim().max(500);

/** What to do with one exercise in a workout. Which targets matter depends on the exercise's kind. */
export const templateItemInputSchema = z.strictObject({
  exerciseId: idSchema,
  sets: z.number().int().min(1).max(20),
  reps: z.number().int().min(1).max(500).nullable().default(null),
  /** Target load in kilograms. */
  weightKg: z.number().min(0).max(1000).nullable().default(null),
  durationSeconds: z.number().int().min(1).max(86400).nullable().default(null),
});
export type TemplateItemInput = z.input<typeof templateItemInputSchema>;

export const templateItemSchema = z.object({
  id: z.string(),
  exerciseId: z.string(),
  sets: z.number().int(),
  reps: z.number().int().nullable(),
  weightKg: z.number().nullable(),
  durationSeconds: z.number().int().nullable(),
});
export type TemplateItem = z.infer<typeof templateItemSchema>;

export const templateSchema = z.object({
  id: z.string(),
  name: z.string(),
  notes: z.string().nullable(),
  /** In the order they are done. */
  items: z.array(templateItemSchema),
  createdAt: z.iso.datetime(),
});
export type WorkoutTemplate = z.infer<typeof templateSchema>;

export const templatesResponseSchema = z.object({ templates: z.array(templateSchema) });
export type TemplatesResponse = z.infer<typeof templatesResponseSchema>;

const itemsSchema = z.array(templateItemInputSchema).min(1).max(MAX_TEMPLATE_ITEMS);

export const createTemplateSchema = z.strictObject({
  name: nameSchema,
  notes: notesSchema.optional(),
  items: itemsSchema,
});
export type CreateTemplateInput = z.input<typeof createTemplateSchema>;

export const updateTemplateSchema = z.strictObject({
  name: nameSchema.optional(),
  /** null or an empty string clears the notes. */
  notes: notesSchema.nullable().optional(),
  /** Replaces the whole list, in this order. */
  items: itemsSchema.optional(),
});
export type UpdateTemplateInput = z.input<typeof updateTemplateSchema>;
