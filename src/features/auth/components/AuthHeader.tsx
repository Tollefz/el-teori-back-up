import { View } from "react-native";

import { Text } from "@/shared/components/ui/Text";
import { APP_NAME } from "@/shared/lib/constants";

type AuthHeaderProps = {
  title: string;
  subtitle?: string;
};

export function AuthHeader({ title, subtitle }: AuthHeaderProps) {
  return (
    <View className="mb-8">
      <Text variant="caption" className="mb-2 uppercase tracking-wide text-primary-600">
        {APP_NAME}
      </Text>
      <Text variant="title">{title}</Text>
      {subtitle ? (
        <Text variant="body" className="mt-2 text-slate-500">
          {subtitle}
        </Text>
      ) : null}
    </View>
  );
}
