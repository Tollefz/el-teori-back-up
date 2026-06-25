import { View } from "react-native";

import { Text } from "@/shared/components/ui/Text";

type ProgressBarProps = {
  value: number;
  className?: string;
  showLabel?: boolean;
};

export function ProgressBar({
  value,
  className,
  showLabel = false,
}: ProgressBarProps) {
  const clamped = Math.max(0, Math.min(100, value));

  return (
    <View className={className}>
      <View className="h-2.5 overflow-hidden rounded-full bg-slate-200">
        <View
          className="h-full rounded-full bg-primary-600"
          style={{ width: `${clamped}%` }}
        />
      </View>
      {showLabel ? (
        <Text variant="caption" className="mt-1 text-slate-500">
          {clamped}%
        </Text>
      ) : null}
    </View>
  );
}
