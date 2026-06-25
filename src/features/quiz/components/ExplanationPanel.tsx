import { Card } from "@/shared/components/ui/Card";
import { Text } from "@/shared/components/ui/Text";

type ExplanationPanelProps = {
  explanation: string | null;
};

export function ExplanationPanel({ explanation }: ExplanationPanelProps) {
  if (!explanation) return null;

  return (
    <Card className="border-primary-100 bg-primary-50">
      <Text variant="label" className="text-primary-800">
        Forklaring
      </Text>
      <Text variant="body" className="mt-2 leading-6 text-slate-700">
        {explanation}
      </Text>
    </Card>
  );
}
