import { z } from "zod";
import { categoryColorSchema } from "./categories";
import { transactionDateSchema } from "./transactions";

const idSchema = z.cuid();

export const MAX_PROJECTS_PER_USER = 50;
export const MAX_TASKS_PER_USER = 5000;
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

export const taskSchema = z.object({
  id: z.string(),
  /** null = the Inbox: a task that belongs to no project. */
  projectId: z.string().nullable(),
  title: z.string(),
  notes: z.string().nullable(),
  /** A calendar day, no time. */
  dueDate: transactionDateSchema.nullable(),
  completedAt: z.iso.datetime().nullable(),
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
});
export type CreateTaskInput = z.input<typeof createTaskSchema>;

export const updateTaskSchema = z.strictObject({
  title: titleSchema.optional(),
  /** null or an empty string clears the notes. */
  notes: notesSchema.nullable().optional(),
  projectId: idSchema.nullable().optional(),
  dueDate: transactionDateSchema.nullable().optional(),
  /** true marks it done now, false opens it again. */
  completed: z.boolean().optional(),
});
export type UpdateTaskInput = z.input<typeof updateTaskSchema>;
