import { useState } from "react";
import { Link } from "expo-router";
import { Pressable, View } from "react-native";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";

import { AuthErrorBanner } from "@/features/auth/components/AuthErrorBanner";
import { AuthFooterLink } from "@/features/auth/components/AuthFooterLink";
import { AuthHeader } from "@/features/auth/components/AuthHeader";
import { AuthScreenLayout } from "@/features/auth/components/AuthScreenLayout";
import { AuthTextField } from "@/features/auth/components/AuthTextField";
import { useSignIn } from "@/features/auth/hooks/useAuth";
import { loginSchema, type LoginFormValues } from "@/features/auth/types";
import { Button } from "@/shared/components/ui/Button";
import { Text } from "@/shared/components/ui/Text";

export function LoginScreen() {
  const { signIn, isLoading } = useSignIn();
  const [formError, setFormError] = useState<string | null>(null);

  const {
    control,
    handleSubmit,
    formState: { errors },
  } = useForm<LoginFormValues>({
    resolver: zodResolver(loginSchema),
    defaultValues: {
      email: "",
      password: "",
    },
  });

  const onSubmit = handleSubmit(async (values) => {
    setFormError(null);

    try {
      await signIn(values.email, values.password);
    } catch (error) {
      setFormError(error instanceof Error ? error.message : "Innlogging mislyktes");
    }
  });

  return (
    <AuthScreenLayout>
      <AuthHeader
        title="Logg inn"
        subtitle="Fortsett forberedelsen til elektrikerteoriprøven"
      />

      <View className="gap-4">
        {formError ? <AuthErrorBanner message={formError} /> : null}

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
            textContentType: "password",
            autoComplete: "password",
            placeholder: "••••••••",
          }}
        />

        <Link href="/(auth)/forgot-password" asChild>
          <Pressable className="self-end">
            <Text variant="label" className="text-primary-600">
              Glemt passord?
            </Text>
          </Pressable>
        </Link>

        <Button label="Logg inn" loading={isLoading} onPress={onSubmit} />
      </View>

      <AuthFooterLink
        prompt="Har du ikke konto?"
        linkLabel="Registrer deg"
        href="/(auth)/register"
      />
    </AuthScreenLayout>
  );
}
