import { useState } from "react";
import { View } from "react-native";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";

import { AuthErrorBanner } from "@/features/auth/components/AuthErrorBanner";
import { AuthFooterLink } from "@/features/auth/components/AuthFooterLink";
import { AuthHeader } from "@/features/auth/components/AuthHeader";
import { AuthScreenLayout } from "@/features/auth/components/AuthScreenLayout";
import { AuthSuccessBanner } from "@/features/auth/components/AuthSuccessBanner";
import { AuthTextField } from "@/features/auth/components/AuthTextField";
import { useSignUp } from "@/features/auth/hooks/useAuth";
import { registerSchema, type RegisterFormValues } from "@/features/auth/types";
import { Button } from "@/shared/components/ui/Button";

export function RegisterScreen() {
  const { signUp, isLoading } = useSignUp();
  const [formError, setFormError] = useState<string | null>(null);
  const [successMessage, setSuccessMessage] = useState<string | null>(null);

  const {
    control,
    handleSubmit,
    formState: { errors },
  } = useForm<RegisterFormValues>({
    resolver: zodResolver(registerSchema),
    defaultValues: {
      displayName: "",
      email: "",
      password: "",
      confirmPassword: "",
    },
  });

  const onSubmit = handleSubmit(async (values) => {
    setFormError(null);
    setSuccessMessage(null);

    try {
      const result = await signUp(
        values.email,
        values.password,
        values.displayName,
      );

      if (result.needsEmailConfirmation) {
        setSuccessMessage(
          "Konto opprettet. Sjekk e-posten din for å bekrefte kontoen før du logger inn.",
        );
      }
    } catch (error) {
      setFormError(
        error instanceof Error ? error.message : "Registrering mislyktes",
      );
    }
  });

  return (
    <AuthScreenLayout>
      <AuthHeader
        title="Opprett konto"
        subtitle="Start å øve og følg fremgangen din mot teoriprøven"
      />

      <View className="gap-4">
        {formError ? <AuthErrorBanner message={formError} /> : null}
        {successMessage ? <AuthSuccessBanner message={successMessage} /> : null}

        <AuthTextField
          control={control}
          name="displayName"
          label="Navn"
          error={errors.displayName?.message}
          inputProps={{
            autoCapitalize: "words",
            textContentType: "name",
            autoComplete: "name",
            placeholder: "Ditt navn",
          }}
        />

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

        <AuthTextField
          control={control}
          name="password"
          label="Passord"
          error={errors.password?.message}
          inputProps={{
            secureTextEntry: true,
            textContentType: "newPassword",
            autoComplete: "password-new",
            placeholder: "Minst 8 tegn",
          }}
        />

        <AuthTextField
          control={control}
          name="confirmPassword"
          label="Bekreft passord"
          error={errors.confirmPassword?.message}
          inputProps={{
            secureTextEntry: true,
            textContentType: "newPassword",
            autoComplete: "password-new",
            placeholder: "Gjenta passord",
          }}
        />

        <Button label="Registrer deg" loading={isLoading} onPress={onSubmit} />
      </View>

      <AuthFooterLink
        prompt="Har du allerede konto?"
        linkLabel="Logg inn"
        href="/(auth)/login"
      />
    </AuthScreenLayout>
  );
}
