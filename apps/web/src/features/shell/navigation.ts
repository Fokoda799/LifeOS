import {
  Activity,
  ArrowLeftRight,
  Blocks,
  Coins,
  CalendarCheck,
  CalendarDays,
  Columns3,
  DatabaseBackup,
  ClipboardList,
  Dumbbell,
  Flame,
  Goal,
  FolderKanban,
  Landmark,
  LayoutDashboard,
  ListChecks,
  PiggyBank,
  Repeat,
  Tag,
  Settings,
  Tags,
  Scale,
  Target,
  TrendingUp,
  Wallet,
  type LucideIcon,
} from "lucide-react";
import { tools, type ToolId } from "@/features/tools/registry";

export type NavKey =
  | "dashboard"
  | "settings"
  | "overview"
  | "accounts"
  | "categories"
  | "transactions"
  | "recurring"
  | "budgets"
  | "goals"
  | "reports"
  | "rates"
  | "backup"
  | "today"
  | "upcoming"
  | "tasks"
  | "board"
  | "projects"
  | "labels"
  | "habits"
  | "exercises"
  | "templates"
  | "sessions"
  | "progress"
  | "bodyGoals"
  | "football"
  | "tools";

export type NavItem = { key: NavKey; href: string; icon: LucideIcon; enabled: boolean };

export const platformNav: readonly NavItem[] = [
  { key: "dashboard", href: "/dashboard", icon: LayoutDashboard, enabled: true },
  { key: "tools", href: "/tools", icon: Blocks, enabled: true },
  { key: "settings", href: "/settings", icon: Settings, enabled: true },
];

// Flip `enabled` to true when the page ships.
export const toolNav: Partial<Record<ToolId, readonly NavItem[]>> = {
  money: [
    { key: "overview", href: "/money", icon: Wallet, enabled: true },
    { key: "accounts", href: "/money/accounts", icon: Landmark, enabled: true },
    { key: "categories", href: "/money/categories", icon: Tags, enabled: true },
    { key: "transactions", href: "/money/transactions", icon: ArrowLeftRight, enabled: true },
    { key: "recurring", href: "/money/recurring", icon: Repeat, enabled: true },
    { key: "budgets", href: "/money/budgets", icon: PiggyBank, enabled: true },
    { key: "goals", href: "/money/goals", icon: Target, enabled: true },
    { key: "reports", href: "/money/reports", icon: TrendingUp, enabled: true },
    { key: "rates", href: "/money/rates", icon: Coins, enabled: true },
    { key: "backup", href: "/money/backup", icon: DatabaseBackup, enabled: true },
  ],
  tasks: [
    { key: "today", href: "/tasks/today", icon: CalendarCheck, enabled: true },
    { key: "upcoming", href: "/tasks/upcoming", icon: CalendarDays, enabled: true },
    { key: "tasks", href: "/tasks", icon: ListChecks, enabled: true },
    { key: "board", href: "/tasks/board", icon: Columns3, enabled: true },
    { key: "projects", href: "/tasks/projects", icon: FolderKanban, enabled: true },
    { key: "labels", href: "/tasks/labels", icon: Tag, enabled: true },
    { key: "habits", href: "/tasks/habits", icon: Flame, enabled: true },
  ],
  training: [
    { key: "exercises", href: "/training", icon: Dumbbell, enabled: true },
    { key: "templates", href: "/training/templates", icon: ClipboardList, enabled: true },
    { key: "sessions", href: "/training/sessions", icon: Activity, enabled: true },
    { key: "progress", href: "/training/progress", icon: TrendingUp, enabled: true },
    { key: "bodyGoals", href: "/training/goals", icon: Scale, enabled: true },
    { key: "football", href: "/training/football", icon: Goal, enabled: true },
  ],
};

/** Which tool the current path belongs to (pathname has no locale prefix). */
export function activeToolId(pathname: string): ToolId | null {
  return tools.find((t) => pathname === `/${t.id}` || pathname.startsWith(`/${t.id}/`))?.id ?? null;
}

export function navFor(toolId: ToolId | null): readonly NavItem[] {
  return toolId ? (toolNav[toolId] ?? []) : platformNav;
}
