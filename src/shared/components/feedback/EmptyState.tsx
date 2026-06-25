import { View } from "react-native";

import { Text } from "@/shared/components/ui/Text";
import { Button } from "@/shared/components/ui/Button";

type EmptyStateProps = {
  title: string;
  description?: string;
  actionLabel?: string;
  onAction?: () => void;
};

export function EmptyState({
  title,
  description,
  actionLabel,
  onAction,
}: EmptyStateProps) {
  return (
    <View className="items-center justify-center rounded-2xl border border-dashed border-slate-300 bg-white px-6 py-10">
      <Text variant="subtitle" className="text-center">
        {title}
      </Text>
      {description ? (
        <Text variant="body" className="mt-2 text-center text-slate-500">
          {description}
        </Text>
      ) : null}
      {actionLabel && onAction ? (
        <View className="mt-4 w-full">
          <Button label={actionLabel} onPress={onAction} />
        </View>
      ) : null}
    </View>
  );
}
