import { View } from "react-native";

import { ProgressBar } from "@/shared/components/ui/ProgressBar";
import { Text } from "@/shared/components/ui/Text";

type QuizProgressHeaderProps = {
  currentIndex: number;
  total: number;
  title?: string;
};

export function QuizProgressHeader({
  currentIndex,
  total,
  title,
}: QuizProgressHeaderProps) {
  const current = Math.min(currentIndex + 1, total);
  const progress = total > 0 ? Math.round((current / total) * 100) : 0;

  return (
    <View className="gap-2">
      {title ? (
        <Text variant="caption" className="text-slate-500">
          {title}
        </Text>
      ) : null}
      <View className="flex-row items-center justify-between">
        <Text variant="label">
          Spørsmål {current} av {total}
        </Text>
        <Text variant="caption" className="text-slate-500">
          {progress}%
        </Text>
      </View>
      <ProgressBar value={progress} />
    </View>
  );
}
