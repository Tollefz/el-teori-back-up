import * as Linking from "expo-linking";
import { useRouter } from "expo-router";
import { useEffect, useState } from "react";
import {
  ActivityIndicator,
  Pressable,
  StyleSheet,
  Text,
  View,
} from "react-native";

import { createSessionFromCallbackUrl } from "@/features/auth/services/auth-callback.service";
import { useAuthStore } from "@/features/auth/store/auth.store";
import { AppHeader } from "@/shared/components/layout/AppHeader";

const CALLBACK_TIMEOUT_MS = 10_000;

export default function AuthCallbackScreen() {
  const router = useRouter();
  const setAuth = useAuthStore((state) => state.setAuth);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);
  const [isProcessing, setIsProcessing] = useState(false);

  useEffect(() => {
    let mounted = true;
    let timeoutId: ReturnType<typeof setTimeout> | null = null;
    let handled = false;

    const fail = (message: string) => {
      if (!mounted || handled) return;
      handled = true;
      if (timeoutId) clearTimeout(timeoutId);
      setIsProcessing(false);
      setErrorMessage(message);
    };

    const scheduleTimeout = () => {
      timeoutId = setTimeout(() => {
        fail(
          "Bekreftelseslenken ble ikke mottatt. Prøv igjen fra e-posten, eller gå tilbake til forsiden.",
        );
      }, CALLBACK_TIMEOUT_MS);
    };

    async function processCallbackUrl(url: string) {
      console.log("[auth/callback] Processing deep link:", url);
      setIsProcessing(true);

      const session = await createSessionFromCallbackUrl(url);

      if (!mounted) return;

      if (!session) {
        throw new Error("Ingen sesjon mottatt fra bekreftelseslenken.");
      }

      handled = true;
      if (timeoutId) clearTimeout(timeoutId);
      setAuth(session);
      console.log("[auth/callback] Success — redirecting to dashboard");
      router.replace("/(tabs)");
    }

    async function handleInitialCallback() {
      scheduleTimeout();

      try {
        const initialUrl = await Linking.getInitialURL();
        console.log("[auth/callback] Route opened, initialUrl:", initialUrl ?? "(none)");

        if (initialUrl?.includes("auth/callback")) {
          await processCallbackUrl(initialUrl);
        }
      } catch (error) {
        const message =
          error instanceof Error
            ? error.message
            : "Bekreftelse av e-post mislyktes.";
        console.error("[auth/callback] Failure:", message);
        fail(message);
      }
    }

    handleInitialCallback();

    const subscription = Linking.addEventListener("url", ({ url }) => {
      if (!url.includes("auth/callback")) return;

      processCallbackUrl(url).catch((error) => {
        const message =
          error instanceof Error
            ? error.message
            : "Bekreftelse av e-post mislyktes.";
        console.error("[auth/callback] Failure:", message);
        fail(message);
      });
    });

    return () => {
      mounted = false;
      if (timeoutId) clearTimeout(timeoutId);
      subscription.remove();
    };
  }, [router, setAuth]);

  const goHome = () => router.replace("/");

  return (
    <View style={styles.screen}>
      <AppHeader
        title="Bekrefter konto"
        onBack={goHome}
        backLabel="Avbryt"
      />
      <View style={styles.container}>
        {errorMessage ? (
          <>
            <Text style={styles.title}>Bekreftelse mislyktes</Text>
            <Text style={styles.message}>{errorMessage}</Text>
            <Pressable
              accessibilityRole="button"
              onPress={goHome}
              style={styles.button}
            >
              <Text style={styles.buttonText}>Tilbake til forsiden</Text>
            </Pressable>
          </>
        ) : (
          <>
            <ActivityIndicator color="#2563EB" size="large" />
            <Text style={styles.message}>
              {isProcessing
                ? "Bekrefter kontoen din …"
                : "Venter på bekreftelseslenke …"}
            </Text>
            <Pressable
              accessibilityRole="button"
              onPress={goHome}
              style={styles.secondaryButton}
            >
              <Text style={styles.secondaryButtonText}>Avbryt og gå til forsiden</Text>
            </Pressable>
          </>
        )}
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: {
    flex: 1,
    backgroundColor: "#F1F5F9",
  },
  container: {
    flex: 1,
    alignItems: "center",
    gap: 16,
    justifyContent: "center",
    paddingHorizontal: 24,
  },
  title: {
    color: "#0F172A",
    fontSize: 22,
    fontWeight: "700",
    textAlign: "center",
  },
  message: {
    color: "#64748B",
    fontSize: 16,
    lineHeight: 24,
    textAlign: "center",
  },
  button: {
    backgroundColor: "#2563EB",
    borderRadius: 12,
    marginTop: 8,
    paddingHorizontal: 20,
    paddingVertical: 14,
  },
  buttonText: {
    color: "#FFFFFF",
    fontSize: 16,
    fontWeight: "700",
  },
  secondaryButton: {
    borderColor: "#CBD5E1",
    borderRadius: 12,
    borderWidth: 1,
    marginTop: 8,
    paddingHorizontal: 20,
    paddingVertical: 14,
  },
  secondaryButtonText: {
    color: "#475569",
    fontSize: 16,
    fontWeight: "600",
  },
});
