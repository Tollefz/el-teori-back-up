import { View } from "react-native";

import { Text } from "@/shared/components/ui/Text";

type AuthErrorBannerProps = {
  message: string;
};

export function AuthErrorBanner({ message }: AuthErrorBannerProps) {
  return (
    <View className="rounded-xl border border-red-200 bg-red-50 px-4 py-3">
      <Text variant="body" className="text-red-700">
        {message}
      </Text>
    </View>
  );
}
