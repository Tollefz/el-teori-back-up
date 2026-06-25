import { View } from "react-native";

import type { QuizSessionStats } from "@/features/quiz/types";
import { Button } from "@/shared/components/ui/Button";
import { Card } from "@/shared/components/ui/Card";
import { Text } from "@/shared/components/ui/Text";

type SessionSummaryProps = {
  stats: QuizSessionStats;
  onDone: () => void;
  onRetry?: () => void;
};

function StatItem({ label, value }: { label: string; value: string }) {
  return (
    <View className="flex-1 items-center rounded-xl bg-slate-50 py-4">
      <Text variant="title">{value}</Text>
      <Text variant="caption" className="mt-1 text-slate-500">
        {label}
      </Text>
    </View>
  );
}

export function SessionSummary({ stats, onDone, onRetry }: SessionSummaryProps) {
  const seconds = Math.round(stats.averageTimeMs / 1000);

  return (
    <View className="gap-4">
      <Card className="items-center py-6">
        <Text variant="title">Økten fullført</Text>
        {stats.moduleTitle ? (
          <Text variant="body" className="mt-2 text-slate-500">
            {stats.moduleTitle}
          </Text>
        ) : null}
        <Text variant="subtitle" className="mt-4 text-primary-600">
          {stats.accuracy}% riktig
        </Text>
      </Card>

      <View className="flex-row gap-3">
        <StatItem label="Spørsmål" value={String(stats.total)} />
        <StatItem label="Riktige" value={String(stats.correct)} />
        <StatItem label="Snitt tid" value={`${seconds}s`} />
      </View>

      <View className="gap-3">
        {onRetry ? <Button label="Øv igjen" variant="secondary" onPress={onRetry} /> : null}
        <Button label="Ferdig" onPress={onDone} />
      </View>
    </View>
  );
}
