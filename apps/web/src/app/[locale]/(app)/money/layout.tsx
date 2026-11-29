import { QuickAdd } from "@/features/money/transactions/quick-add";
import { ToolGate } from "@/features/tools/tool-gate";

export default function MoneyLayout({ children }: { children: React.ReactNode }) {
  return (
    <ToolGate toolId="money">
      {/* Bottom padding keeps the floating add button off the last row. */}
      <div className="pb-24">{children}</div>
      <QuickAdd />
    </ToolGate>
  );
}
