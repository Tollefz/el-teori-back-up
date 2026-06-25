import { View } from "react-native";

import { Text } from "@/shared/components/ui/Text";

type ReadinessRingProps = {
  score: number;
  size?: "sm" | "lg";
};

function getScoreColor(score: number): string {
  if (score >= 80) return "text-green-600";
  if (score >= 50) return "text-amber-600";
  return "text-red-600";
}

function getScoreLabel(score: number): string {
  if (score >= 80) return "Klar for prøve";
  if (score >= 50) return "God fremgang";
  return "Trenger mer øving";
}

export function ReadinessRing({ score, size = "lg" }: ReadinessRingProps) {
  const clamped = Math.max(0, Math.min(100, score));
  const isLarge = size === "lg";

  return (
    <View className="items-center">
      <View
        className={[
          "items-center justify-center rounded-full border-8 border-primary-100 bg-white",
          isLarge ? "h-36 w-36" : "h-24 w-24",
        ].join(" ")}
      >
        <Text
          variant="title"
          className={[getScoreColor(clamped), isLarge ? "text-4xl" : "text-2xl"].join(" ")}
        >
          {clamped}%
        </Text>
      </View>
      <Text variant="subtitle" className="mt-3">
        Eksamenklarhet
      </Text>
      <Text variant="caption" className="mt-1 text-slate-500">
        {getScoreLabel(clamped)}
      </Text>
    </View>
  );
}
