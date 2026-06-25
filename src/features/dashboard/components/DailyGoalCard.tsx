import { View } from "react-native";

import { Card } from "@/shared/components/ui/Card";
import { ProgressBar } from "@/shared/components/ui/ProgressBar";
import { Text } from "@/shared/components/ui/Text";

type DailyGoalCardProps = {
  target: number;
  answered: number;
  streak: number;
};

export function DailyGoalCard({ target, answered, streak }: DailyGoalCardProps) {
  const progress = target > 0 ? Math.round((answered / target) * 100) : 0;
  const remaining = Math.max(0, target - answered);

  return (
    <Card>
      <View className="flex-row items-start justify-between">
        <View className="flex-1">
          <Text variant="subtitle">Daglig mål</Text>
          <Text variant="body" className="mt-1 text-slate-600">
            {answered} av {target} spørsmål
          </Text>
        </View>
        <View className="items-end">
          <Text variant="caption" className="text-slate-500">
            Streak
          </Text>
          <Text variant="subtitle" className="text-primary-600">
            {streak} dager
          </Text>
        </View>
      </View>
      <ProgressBar value={progress} className="mt-4" />
      <Text variant="caption" className="mt-2 text-slate-500">
        {remaining === 0
          ? "Du har nådd dagens mål!"
          : `${remaining} spørsmål igjen i dag`}
      </Text>
    </Card>
  );
}
