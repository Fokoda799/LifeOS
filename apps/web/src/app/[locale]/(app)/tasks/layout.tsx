import { ToolGate } from "@/features/tools/tool-gate";

export default function TasksLayout({ children }: { children: React.ReactNode }) {
  return <ToolGate toolId="tasks">{children}</ToolGate>;
}
