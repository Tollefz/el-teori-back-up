import { View } from "react-native";

import { Text } from "@/shared/components/ui/Text";

type AuthSuccessBannerProps = {
  message: string;
};

export function AuthSuccessBanner({ message }: AuthSuccessBannerProps) {
  return (
    <View className="rounded-xl border border-green-200 bg-green-50 px-4 py-3">
      <Text variant="body" className="text-green-700">
        {message}
      </Text>
    </View>
  );
}
