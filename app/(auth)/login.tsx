import { useState } from "react";
import {
  ActivityIndicator,
  Pressable,
  Text,
  TextInput,
  View,
} from "react-native";

import { useSignIn } from "@/features/auth/hooks/useAuth";
import {
  TempAuthScreen,
  tempAuthStyles as styles,
} from "@/features/auth/components/TempAuthScreen";

export default function LoginScreen() {
  const { signIn, isLoading } = useSignIn();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [formError, setFormError] = useState<string | null>(null);

  async function handleSubmit() {
    setFormError(null);

    if (!email.trim() || !password) {
      setFormError("Fyll inn e-post og passord.");
      return;
    }

    try {
      await signIn(email.trim(), password);
    } catch (error) {
      setFormError(
        error instanceof Error ? error.message : "Innlogging mislyktes",
      );
    }
  }

  return (
    <TempAuthScreen>
      <Text style={styles.title}>Logg inn</Text>

      {formError ? (
        <View style={styles.banner}>
          <Text style={styles.bannerText}>{formError}</Text>
        </View>
      ) : null}

      <View style={styles.fieldGroup}>
        <Text style={styles.label}>E-post</Text>
        <TextInput
          autoCapitalize="none"
          autoComplete="email"
          autoCorrect={false}
          keyboardType="email-address"
          placeholder="din@epost.no"
          placeholderTextColor="#64748B"
          style={styles.input}
          textContentType="emailAddress"
          value={email}
          onChangeText={setEmail}
        />
      </View>

      <View style={styles.fieldGroup}>
        <Text style={styles.label}>Passord</Text>
        <TextInput
          autoComplete="password"
          placeholder="••••••••"
          placeholderTextColor="#64748B"
          secureTextEntry
          style={styles.input}
          textContentType="password"
          value={password}
          onChangeText={setPassword}
        />
      </View>

      <Pressable
        accessibilityRole="button"
        disabled={isLoading}
        onPress={handleSubmit}
        style={[styles.primaryButton, isLoading && styles.primaryButtonDisabled]}
      >
        {isLoading ? (
          <ActivityIndicator color="#FFFFFF" />
        ) : (
          <Text style={styles.primaryButtonText}>Logg inn</Text>
        )}
      </Pressable>
    </TempAuthScreen>
  );
}
