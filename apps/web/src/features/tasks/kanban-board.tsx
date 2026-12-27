"use client";

import {
  DndContext,
  DragOverlay,
  KeyboardSensor,
  PointerSensor,
  TouchSensor,
  useDraggable,
  useDroppable,
  useSensor,
  useSensors,
  type DragEndEvent,
  type KeyboardCoordinateGetter,
  type DragStartEvent,
} from "@dnd-kit/core";
import {
  TASK_STATUSES,
  localDay,
  type Label,
  type Project,
  type Task,
  type TaskStatus,
} from "@lifeos/shared";
import { Flag, GripVertical, ListTree, Pencil, Repeat } from "lucide-react";
import { useFormatter, useTranslations } from "next-intl";
import { useState } from "react";
import { toast } from "sonner";
import { cn } from "@/lib/utils";
import { LabelChip } from "./label-chip";
import { priorityClasses } from "./priority";
import { ProjectDot } from "./project-dot";
import { useUpdateTask } from "./use-tasks";

/** Arrow keys jump a dragged card to the next column on that side. */
const columnJump: KeyboardCoordinateGetter = (event, { context }) => {
  const { active, droppableRects, droppableContainers, collisionRect } = context;
  if (!active || !collisionRect) return undefined;
  if (event.code !== "ArrowLeft" && event.code !== "ArrowRight") return undefined;
  event.preventDefault();
  const columns = droppableContainers
    .getEnabled()
    .filter((c) => (TASK_STATUSES as readonly string[]).includes(String(c.id)))
    .map((c) => droppableRects.get(c.id))
    .filter((r) => r !== undefined)
    .sort((a, b) => a.left - b.left);
  const centre = collisionRect.left + collisionRect.width / 2;
  const here = columns.findIndex((r) => centre >= r.left && centre <= r.left + r.width);
  const next = columns[here + (event.code === "ArrowRight" ? 1 : -1)];
  return next ? { x: next.left + 8, y: next.top + 8 } : undefined;
};

const columnTone: Record<TaskStatus, string> = {
  todo: "bg-muted/60",
  doing: "bg-primary/5",
  done: "bg-muted/30",
};

function CardBody({
  task,
  project,
  labels,
  today,
}: {
  task: Task;
  project?: Project;
  labels: Label[];
  today: string;
}) {
  const t = useTranslations("Tasks");
  const format = useFormatter();
  const done = task.status === "done";
  const overdue = !done && task.dueDate !== null && task.dueDate < today;
  const taskLabels = labels.filter((l) => task.labelIds.includes(l.id));
  const due = task.dueDate
    ? format.dateTime(new Date(`${task.dueDate}T00:00:00`), { dateStyle: "medium" })
    : null;
  return (
    <>
      <p
        dir="auto"
        className={cn("break-words font-bold", done && "text-muted-foreground line-through")}
      >
        {task.title}
      </p>
      {(due || project || task.recurrence || task.priority > 0 || task.subtasks.total > 0) && (
        <p className="mt-1 flex flex-wrap items-center gap-x-3 gap-y-1 text-sm text-muted-foreground">
          {due && (
            <span className={cn(overdue && "font-bold text-destructive")}>
              {overdue ? t("overdue", { date: due }) : t("due", { date: due })}
            </span>
          )}
          {task.recurrence && (
            <span
              className="inline-flex items-center"
              title={t("repeat.aria", { rule: t(`repeat.${task.recurrence}`) })}
            >
              <Repeat aria-hidden className="size-3.5" />
              <span className="sr-only">
                {t("repeat.aria", { rule: t(`repeat.${task.recurrence}`) })}
              </span>
            </span>
          )}
          {project && (
            <span className="inline-flex items-center gap-1.5">
              <ProjectDot color={project.color} className="size-2.5" />
              <bdi>{project.name}</bdi>
            </span>
          )}
          {task.priority > 0 && (
            <span
              className={cn(
                "inline-flex items-center",
                priorityClasses[task.priority as 1 | 2 | 3],
              )}
              title={t("priorityAria", { level: t(`priority.${task.priority}`) })}
            >
              <Flag aria-hidden className="size-3.5" />
              <span className="sr-only">
                {t("priorityAria", { level: t(`priority.${task.priority}`) })}
              </span>
            </span>
          )}
          {task.subtasks.total > 0 && (
            <span className="inline-flex items-center gap-1">
              <ListTree aria-hidden className="size-3.5" />
              <bdi>
                {task.subtasks.done}/{task.subtasks.total}
              </bdi>
            </span>
          )}
        </p>
      )}
      {taskLabels.length > 0 && (
        <p className="mt-1.5 flex flex-wrap gap-1.5">
          {taskLabels.map((label) => (
            <LabelChip key={label.id} label={label} />
          ))}
        </p>
      )}
    </>
  );
}

function Card({
  task,
  project,
  labels,
  today,
  onEdit,
  onMove,
}: {
  task: Task;
  project?: Project;
  labels: Label[];
  today: string;
  onEdit: () => void;
  onMove: (status: TaskStatus) => void;
}) {
  const t = useTranslations("Tasks");
  const { attributes, listeners, setNodeRef, isDragging } = useDraggable({ id: task.id });
  return (
    <li
      ref={setNodeRef}
      className={cn("rounded-2xl border-2 border-border bg-card p-3", isDragging && "opacity-40")}
    >
      <div className="flex items-start gap-2">
        {/* The handle carries the drag listeners, so the rest of the card stays clickable and scrollable on touch. */}
        <button
          type="button"
          {...attributes}
          {...listeners}
          aria-label={t("board.dragAria", { title: task.title })}
          className="-ms-1 mt-0.5 grid size-7 shrink-0 cursor-grab touch-none place-items-center rounded-lg text-muted-foreground hover:bg-muted focus-visible:outline-2 focus-visible:outline-primary active:cursor-grabbing"
        >
          <GripVertical aria-hidden className="size-4" />
        </button>
        <div className="min-w-0 flex-1">
          <CardBody task={task} project={project} labels={labels} today={today} />
        </div>
        <button
          type="button"
          onClick={onEdit}
          aria-label={t("editAria", { title: task.title })}
          className="grid size-8 shrink-0 place-items-center rounded-lg text-muted-foreground hover:bg-muted hover:text-foreground focus-visible:outline-2 focus-visible:outline-primary"
        >
          <Pencil aria-hidden className="size-4" />
        </button>
      </div>
      {/* A plain control for anyone who cannot or would rather not drag. */}
      <select
        value={task.status}
        onChange={(e) => onMove(e.target.value as TaskStatus)}
        aria-label={t("board.moveAria", { title: task.title })}
        className="mt-2 w-full rounded-lg border-2 border-border bg-background px-2 py-1 text-sm font-bold text-muted-foreground focus-visible:outline-2 focus-visible:outline-primary"
      >
        {TASK_STATUSES.map((s) => (
          <option key={s} value={s}>
            {t(`board.column.${s}`)}
          </option>
        ))}
      </select>
    </li>
  );
}

function Column({
  status,
  tasks,
  children,
}: {
  status: TaskStatus;
  tasks: Task[];
  children: React.ReactNode;
}) {
  const t = useTranslations("Tasks");
  const { setNodeRef, isOver } = useDroppable({ id: status });
  return (
    <section
      aria-labelledby={`col-${status}`}
      className={cn(
        "flex min-h-48 flex-col gap-3 rounded-3xl border-2 p-3 transition-colors",
        columnTone[status],
        isOver ? "border-primary" : "border-transparent",
      )}
    >
      <h2
        id={`col-${status}`}
        className="flex items-center justify-between px-1 text-lg font-extrabold"
      >
        {t(`board.column.${status}`)}
        <span className="rounded-full bg-background px-2.5 py-0.5 text-sm text-muted-foreground">
          {tasks.length}
        </span>
      </h2>
      <ul ref={setNodeRef} className="grid flex-1 content-start gap-2" data-status={status}>
        {children}
        {tasks.length === 0 && (
          <li className="rounded-2xl border-2 border-dashed border-border p-4 text-center text-sm text-muted-foreground">
            {t("board.empty")}
          </li>
        )}
      </ul>
    </section>
  );
}

/** Three columns of cards. Dragging a card (or using its menu) changes the task's status. */
export function KanbanBoard({
  tasks,
  projects,
  labels,
  showProject,
  onEdit,
}: {
  tasks: Task[];
  projects: Project[];
  labels: Label[];
  showProject: boolean;
  onEdit: (task: Task) => void;
}) {
  const t = useTranslations("Tasks");
  const update = useUpdateTask();
  // Moves that are still being saved, so a card jumps at once instead of after the refetch.
  const [pending, setPending] = useState<Record<string, TaskStatus>>({});
  const [dragging, setDragging] = useState<Task | null>(null);
  const today = localDay(new Date());
  const byId = new Map(projects.map((p) => [p.id, p] as const));

  const sensors = useSensors(
    useSensor(PointerSensor, { activationConstraint: { distance: 6 } }),
    useSensor(TouchSensor, { activationConstraint: { delay: 150, tolerance: 8 } }),
    useSensor(KeyboardSensor, { coordinateGetter: columnJump }),
  );

  const statusOf = (task: Task) => pending[task.id] ?? task.status;

  function move(task: Task, status: TaskStatus) {
    if (statusOf(task) === status) return;
    setPending((p) => ({ ...p, [task.id]: status }));
    update.mutate(
      { id: task.id, input: { status } },
      {
        onError: () => toast.error(t("errorSave")),
        onSettled: () =>
          setPending((p) => Object.fromEntries(Object.entries(p).filter(([id]) => id !== task.id))),
      },
    );
  }

  function onDragStart(event: DragStartEvent) {
    setDragging(tasks.find((x) => x.id === event.active.id) ?? null);
  }

  function onDragEnd(event: DragEndEvent) {
    setDragging(null);
    const task = tasks.find((x) => x.id === event.active.id);
    const over = event.over?.id;
    if (task && typeof over === "string" && (TASK_STATUSES as readonly string[]).includes(over)) {
      move(task, over as TaskStatus);
    }
  }

  const cardProps = (task: Task) => ({
    task,
    labels,
    today,
    project: showProject && task.projectId ? byId.get(task.projectId) : undefined,
  });

  return (
    <DndContext
      sensors={sensors}
      onDragStart={onDragStart}
      onDragEnd={onDragEnd}
      onDragCancel={() => setDragging(null)}
    >
      <div className="grid gap-4 md:grid-cols-3">
        {TASK_STATUSES.map((status) => {
          const inColumn = tasks
            .filter((x) => statusOf(x) === status)
            .map((x) => (pending[x.id] ? { ...x, status: pending[x.id]! } : x));
          return (
            <Column key={status} status={status} tasks={inColumn}>
              {inColumn.map((task) => (
                <Card
                  key={task.id}
                  {...cardProps(task)}
                  onEdit={() => onEdit(task)}
                  onMove={(s) => move(task, s)}
                />
              ))}
            </Column>
          );
        })}
      </div>
      <DragOverlay>
        {dragging && (
          <div className="rounded-2xl border-2 border-primary bg-card p-3 shadow-lg">
            <CardBody {...cardProps(dragging)} />
          </div>
        )}
      </DragOverlay>
    </DndContext>
  );
}
