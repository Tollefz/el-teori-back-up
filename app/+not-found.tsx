import { Link, Stack } from "expo-router";
import { View } from "react-native";

import { Screen } from "@/shared/components/layout/Screen";
import { Button } from "@/shared/components/ui/Button";
import { Text } from "@/shared/components/ui/Text";

export default function NotFoundScreen() {
  return (
    <>
      <Stack.Screen options={{ title: "Ikke funnet" }} />
      <Screen title="Siden finnes ikke">
        <View className="gap-4">
          <Text variant="body" className="text-slate-600">
            Denne siden finnes ikke i appen.
          </Text>
          <Link href="/" asChild>
            <Button label="Tilbake til hjem" variant="primary" />
          </Link>
        </View>
      </Screen>
    </>
  );
}
