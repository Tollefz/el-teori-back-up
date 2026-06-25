import { useState } from "react";
import {
  KeyboardAvoidingView,
  Platform,
  ScrollView,
  StyleSheet,
  View,
} from "react-native";
import { useRouter } from "expo-router";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";

import { AuthErrorBanner } from "@/features/auth/components/AuthErrorBanner";
import { AuthFooterLink } from "@/features/auth/components/AuthFooterLink";
import { AuthHeader } from "@/features/auth/components/AuthHeader";
import { AuthSuccessBanner } from "@/features/auth/components/AuthSuccessBanner";
import { AuthTextField } from "@/features/auth/components/AuthTextField";
import { useResetPassword } from "@/features/auth/hooks/useAuth";
import {
  forgotPasswordSchema,
  type ForgotPasswordFormValues,
} from "@/features/auth/types";
import { AppHeader } from "@/shared/components/layout/AppHeader";
import { Button } from "@/shared/components/ui/Button";

export function ForgotPasswordScreen() {
  const router = useRouter();
  const { resetPassword, isLoading } = useResetPassword();
  const [formError, setFormError] = useState<string | null>(null);
  const [successMessage, setSuccessMessage] = useState<string | null>(null);

  const {
    control,
    handleSubmit,
    formState: { errors },
  } = useForm<ForgotPasswordFormValues>({
    resolver: zodResolver(forgotPasswordSchema),
    defaultValues: {
      email: "",
    },
  });

  const onSubmit = handleSubmit(async (values) => {
    setFormError(null);
    setSuccessMessage(null);

    try {
      await resetPassword(values.email);
      setSuccessMessage(
        "Hvis kontoen finnes, har vi sendt en e-post med instruksjoner for å tilbakestille passordet.",
      );
    } catch (error) {
      setFormError(
        error instanceof Error
          ? error.message
          : "Kunne ikke sende tilbakestillingslenke",
      );
    }
  });

  return (
    <View style={styles.screen}>
      <AppHeader title="Glemt passord" onBack={() => router.back()} />
      <KeyboardAvoidingView
        behavior={Platform.OS === "ios" ? "padding" : "height"}
        style={styles.flex}
      >
        <ScrollView
          contentContainerStyle={styles.scrollContent}
          keyboardShouldPersistTaps="handled"
        >
          <AuthHeader
            title="Tilbakestill passord"
            subtitle="Skriv inn e-postadressen din, så sender vi en tilbakestillingslenke"
          />

          <View className="gap-4">
            {formError ? <AuthErrorBanner message={formError} /> : null}
            {successMessage ? <AuthSuccessBanner message={successMessage} /> : null}

            <AuthTextField
              control={control}
              name="email"
              label="E-post"
              error={errors.email?.message}
              inputProps={{
                keyboardType: "email-address",
                textContentType: "emailAddress",
                autoComplete: "email",
                placeholder: "din@epost.no",
              }}
            />

            <Button
              label="Send tilbakestillingslenke"
              loading={isLoading}
              onPress={onSubmit}
            />
          </View>

          <AuthFooterLink
            prompt="Husker du passordet?"
            linkLabel="Logg inn"
            href="/(auth)/login"
          />
        </ScrollView>
      </KeyboardAvoidingView>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: {
    flex: 1,
    backgroundColor: "#F1F5F9",
  },
  flex: {
    flex: 1,
  },
  scrollContent: {
    flexGrow: 1,
    gap: 24,
    paddingHorizontal: 24,
    paddingVertical: 24,
  },
});
