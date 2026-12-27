import { ToolGate } from "@/features/tools/tool-gate";

export default function TrainingLayout({ children }: { children: React.ReactNode }) {
  return <ToolGate toolId="training">{children}</ToolGate>;
}
