import { View } from "react-native";

import { Text } from "@/shared/components/ui/Text";

const DIFFICULTY_LABELS: Record<number, string> = {
  1: "Lett",
  2: "Middels",
  3: "Standard",
  4: "Vanskelig",
  5: "Ekspert",
};

const DIFFICULTY_BG: Record<number, string> = {
  1: "bg-green-100",
  2: "bg-emerald-100",
  3: "bg-blue-100",
  4: "bg-amber-100",
  5: "bg-red-100",
};

const DIFFICULTY_TEXT: Record<number, string> = {
  1: "text-green-700",
  2: "text-emerald-700",
  3: "text-blue-700",
  4: "text-amber-700",
  5: "text-red-700",
};

type DifficultyBadgeProps = {
  difficulty: number;
};

export function DifficultyBadge({ difficulty }: DifficultyBadgeProps) {
  const level = Math.max(1, Math.min(5, difficulty));

  return (
    <View className={["self-start rounded-full px-2.5 py-1", DIFFICULTY_BG[level]].join(" ")}>
      <Text variant="caption" className={DIFFICULTY_TEXT[level]}>
        {DIFFICULTY_LABELS[level]}
      </Text>
    </View>
  );
}
