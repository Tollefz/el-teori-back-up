import { useRouter } from "expo-router";
import {
  Pressable,
  StyleSheet,
  Text,
  View,
} from "react-native";
import { SafeAreaView } from "react-native-safe-area-context";

export default function LandingScreen() {
  const router = useRouter();

  return (
    <SafeAreaView style={styles.safeArea} edges={["top", "bottom", "left", "right"]}>
      <View style={styles.container}>
        <View style={styles.hero}>
          <Text style={styles.title}>El-Teori</Text>
          <Text style={styles.subtitle}>Forberedelse til elektrikerprøven</Text>
        </View>

        <View style={styles.actions}>
          <Pressable
            accessibilityRole="button"
            onPress={() => router.push("/(auth)/login")}
            style={styles.primaryButton}
          >
            <Text style={styles.primaryButtonText}>Logg inn</Text>
          </Pressable>

          <Pressable
            accessibilityRole="button"
            onPress={() => router.push("/(auth)/register")}
            style={styles.secondaryButton}
          >
            <Text style={styles.secondaryButtonText}>Opprett konto</Text>
          </Pressable>
        </View>
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  safeArea: {
    flex: 1,
    backgroundColor: "#0F172A",
  },
  container: {
    flex: 1,
    justifyContent: "space-between",
    paddingHorizontal: 24,
    paddingVertical: 32,
    width: "100%",
  },
  hero: {
    flex: 1,
    gap: 12,
    justifyContent: "center",
    width: "100%",
  },
  title: {
    color: "#F8FAFC",
    fontSize: 36,
    fontWeight: "700",
    includeFontPadding: false,
    width: "100%",
  },
  subtitle: {
    color: "#94A3B8",
    fontSize: 18,
    includeFontPadding: false,
    lineHeight: 26,
    width: "100%",
  },
  actions: {
    gap: 12,
    width: "100%",
  },
  primaryButton: {
    alignItems: "center",
    backgroundColor: "#2563EB",
    borderRadius: 12,
    paddingVertical: 16,
  },
  primaryButtonText: {
    color: "#FFFFFF",
    fontSize: 16,
    fontWeight: "700",
  },
  secondaryButton: {
    alignItems: "center",
    backgroundColor: "#1E293B",
    borderColor: "#334155",
    borderRadius: 12,
    borderWidth: 1,
    paddingVertical: 16,
  },
  secondaryButtonText: {
    color: "#F8FAFC",
    fontSize: 16,
    fontWeight: "700",
  },
});
