import { Stack } from "expo-router";

export default function ModuleLayout() {
  return (
    <Stack
      screenOptions={{
        headerShown: false,
        gestureEnabled: true,
        contentStyle: { backgroundColor: "#F1F5F9" },
      }}
    />
  );
}
