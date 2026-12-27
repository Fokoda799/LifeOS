import { SessionLogger } from "@/features/training/session-logger";

export default async function SessionPage({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  return <SessionLogger id={id} />;
}
