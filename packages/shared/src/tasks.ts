import { z } from "zod";
import { categoryColorSchema } from "./categories";
import { transactionDateSchema } from "./transactions";

const idSchema = z.cuid();

export const MAX_PROJECTS_PER_USER = 50;
export const MAX_TASKS_PER_USER = 5000;
export const MAX_LABELS_PER_USER = 50;
export const MAX_LABELS_PER_TASK = 10;
export const MAX_SUBTASKS_PER_TASK = 50;
/** The most tasks one list request returns. */
export const TASKS_LIST_LIMIT = 500;

export const projectIdSchema = idSchema;
export const taskIdSchema = idSchema;

export const projectSchema = z.object({
  id: z.string(),
  name: z.string(),
  color: categoryColorSchema,
  /** Tasks in this project that are not done yet. Computed, never stored. */
  openTasks: z.number().int().nonnegative(),
  archivedAt: z.iso.datetime().nullable(),
  createdAt: z.iso.datetime(),
});
export type Project = z.infer<typeof projectSchema>;

export const projectsResponseSchema = z.object({ projects: z.array(projectSchema) });
export type ProjectsResponse = z.infer<typeof projectsResponseSchema>;

const projectNameSchema = z.string().trim().min(1).max(60);

export const createProjectSchema = z.strictObject({
  name: projectNameSchema,
  color: categoryColorSchema.default("teal"),
});
export type CreateProjectInput = z.input<typeof createProjectSchema>;

export const updateProjectSchema = z.strictObject({
  name: projectNameSchema.optional(),
  color: categoryColorSchema.optional(),
  archived: z.boolean().optional(),
});
export type UpdateProjectInput = z.input<typeof updateProjectSchema>;

/** 0 none, 1 low, 2 medium, 3 high. */
export const TASK_PRIORITIES = [0, 1, 2, 3] as const;
// A bounded integer avoids an OpenAPI `anyOf` of numeric literals, which some
// generated clients represent with missing synthetic enum types.
export const prioritySchema = z.number().int().min(0).max(3);
export type TaskPriority = z.infer<typeof prioritySchema>;

/** Where a task stands on the board. `done` always goes with `completedAt` being set. */
export const TASK_STATUSES = ["todo", "doing", "done"] as const;
export const taskStatusSchema = z.enum(TASK_STATUSES);
export type TaskStatus = z.infer<typeof taskStatusSchema>;

/** How a task comes back after it is done. Needs a due date: the next one is counted from it. */
export const TASK_RECURRENCES = ["daily", "weekdays", "weekly", "monthly"] as const;
export const taskRecurrenceSchema = z.enum(TASK_RECURRENCES);
export type TaskRecurrence = z.infer<typeof taskRecurrenceSchema>;

export const labelIdSchema = idSchema;
const labelNameSchema = z.string().trim().min(1).max(30);

export const labelSchema = z.object({
  id: z.string(),
  name: z.string(),
  color: categoryColorSchema,
  createdAt: z.iso.datetime(),
});
export type Label = z.infer<typeof labelSchema>;

export const labelsResponseSchema = z.object({ labels: z.array(labelSchema) });
export type LabelsResponse = z.infer<typeof labelsResponseSchema>;

export const createLabelSchema = z.strictObject({
  name: labelNameSchema,
  color: categoryColorSchema.default("slate"),
});
export type CreateLabelInput = z.input<typeof createLabelSchema>;

export const updateLabelSchema = z.strictObject({
  name: labelNameSchema.optional(),
  color: categoryColorSchema.optional(),
});
export type UpdateLabelInput = z.input<typeof updateLabelSchema>;

export const taskSchema = z.object({
  id: z.string(),
  /** null = the Inbox: a task that belongs to no project. */
  projectId: z.string().nullable(),
  title: z.string(),
  notes: z.string().nullable(),
  /** A calendar day, no time. */
  dueDate: transactionDateSchema.nullable(),
  completedAt: z.iso.datetime().nullable(),
  status: taskStatusSchema,
  recurrence: taskRecurrenceSchema.nullable(),
  priority: prioritySchema,
  labelIds: z.array(z.string()),
  /** Set on a subtask: the task it belongs to. Subtasks are one level deep. */
  parentId: z.string().nullable(),
  /** How many subtasks this task has, and how many of them are done. Computed. */
  subtasks: z.object({
    total: z.number().int().nonnegative(),
    done: z.number().int().nonnegative(),
  }),
  createdAt: z.iso.datetime(),
});
export type Task = z.infer<typeof taskSchema>;

export const tasksResponseSchema = z.object({
  tasks: z.array(taskSchema),
  /** True when more tasks matched than TASKS_LIST_LIMIT, so the list is cut. */
  truncated: z.boolean(),
});
export type TasksResponse = z.infer<typeof tasksResponseSchema>;

/** `inbox` = tasks without a project. Leave out for every project. */
export const taskScopeSchema = z.union([z.literal("inbox"), idSchema]);

export const listTasksQuerySchema = z.object({
  projectId: taskScopeSchema.optional(),
  /** Only tasks carrying this label. */
  labelId: idSchema.optional(),
  status: z.enum(["open", "done", "all"]).default("open"),
});
export type ListTasksQuery = z.infer<typeof listTasksQuerySchema>;

const titleSchema = z.string().trim().min(1).max(200);
const notesSchema = z.string().trim().max(2000);

export const createTaskSchema = z.strictObject({
  title: titleSchema,
  notes: notesSchema.optional(),
  /** Leave out or null for the Inbox. */
  projectId: idSchema.nullable().optional(),
  dueDate: transactionDateSchema.optional(),
  priority: prioritySchema.optional(),
  /** Needs a dueDate. */
  recurrence: taskRecurrenceSchema.optional(),
  labelIds: z.array(idSchema).max(MAX_LABELS_PER_TASK).optional(),
  /** Makes this a subtask of that task. A subtask only has a title and notes. */
  parentId: idSchema.optional(),
});
export type CreateTaskInput = z.input<typeof createTaskSchema>;

export const updateTaskSchema = z.strictObject({
  title: titleSchema.optional(),
  /** null or an empty string clears the notes. */
  notes: notesSchema.nullable().optional(),
  projectId: idSchema.nullable().optional(),
  dueDate: transactionDateSchema.nullable().optional(),
  priority: prioritySchema.optional(),
  /** null stops repeating. Needs a dueDate. */
  recurrence: taskRecurrenceSchema.nullable().optional(),
  /** Replaces the task's labels. */
  labelIds: z.array(idSchema).max(MAX_LABELS_PER_TASK).optional(),
  /** true marks it done now, false opens it again (back to To do). */
  completed: z.boolean().optional(),
  /** Moves the task on the board. `done` completes it, any other status reopens it. */
  status: taskStatusSchema.optional(),
});
export type UpdateTaskInput = z.input<typeof updateTaskSchema>;

/** The user's task reminder settings. */
export const taskSettingsSchema = z.object({
  /** One email each morning with what is due today or overdue. */
  emailReminders: z.boolean(),
});
export type TaskSettings = z.infer<typeof taskSettingsSchema>;

export const updateTaskSettingsSchema = z.strictObject({
  emailReminders: z.boolean(),
});
export type UpdateTaskSettingsInput = z.input<typeof updateTaskSettingsSchema>;
