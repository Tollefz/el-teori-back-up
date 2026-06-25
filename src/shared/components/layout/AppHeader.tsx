import { Ionicons } from "@expo/vector-icons";
import { Pressable, StyleSheet, Text, View } from "react-native";
import { SafeAreaView } from "react-native-safe-area-context";

type AppHeaderProps = {
  title: string;
  onBack?: () => void;
  backLabel?: string;
};

export function AppHeader({
  title,
  onBack,
  backLabel = "Tilbake",
}: AppHeaderProps) {
  return (
    <SafeAreaView style={styles.safeArea} edges={["top"]}>
      <View style={styles.bar}>
        {onBack ? (
          <Pressable
            accessibilityRole="button"
            accessibilityLabel={backLabel}
            onPress={onBack}
            style={styles.backButton}
          >
            <Ionicons color="#2563EB" name="chevron-back" size={24} />
            <Text style={styles.backLabel}>{backLabel}</Text>
          </Pressable>
        ) : (
          <View style={styles.sidePlaceholder} />
        )}

        <Text ellipsizeMode="tail" numberOfLines={1} style={styles.title}>
          {title}
        </Text>

        <View style={styles.sidePlaceholder} />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  safeArea: {
    backgroundColor: "#F8FAFC",
    borderBottomColor: "#E2E8F0",
    borderBottomWidth: StyleSheet.hairlineWidth,
  },
  bar: {
    alignItems: "center",
    flexDirection: "row",
    minHeight: 44,
    paddingHorizontal: 8,
  },
  backButton: {
    alignItems: "center",
    flexDirection: "row",
    minWidth: 88,
    paddingHorizontal: 4,
    paddingVertical: 8,
  },
  backLabel: {
    color: "#2563EB",
    fontSize: 16,
    fontWeight: "600",
  },
  title: {
    color: "#0F172A",
    flex: 1,
    fontSize: 17,
    fontWeight: "700",
    textAlign: "center",
  },
  sidePlaceholder: {
    minWidth: 88,
  },
});
