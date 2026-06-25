import { useState } from "react";
import {
  ActivityIndicator,
  Pressable,
  Text,
  TextInput,
  View,
} from "react-native";

import { useSignUp } from "@/features/auth/hooks/useAuth";
import {
  TempAuthScreen,
  tempAuthStyles as styles,
} from "@/features/auth/components/TempAuthScreen";

export default function RegisterScreen() {
  const { signUp, isLoading } = useSignUp();
  const [displayName, setDisplayName] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [formError, setFormError] = useState<string | null>(null);
  const [successMessage, setSuccessMessage] = useState<string | null>(null);

  async function handleSubmit() {
    setFormError(null);
    setSuccessMessage(null);

    if (!displayName.trim() || !email.trim() || !password) {
      setFormError("Fyll inn navn, e-post og passord.");
      return;
    }

    if (password.length < 8) {
      setFormError("Passordet må være minst 8 tegn.");
      return;
    }

    try {
      const result = await signUp(email.trim(), password, displayName.trim());

      if (result.needsEmailConfirmation) {
        setSuccessMessage(
          "Konto opprettet. Sjekk e-posten din for å bekrefte kontoen.",
        );
      }
    } catch (error) {
      setFormError(
        error instanceof Error ? error.message : "Registrering mislyktes",
      );
    }
  }

  return (
    <TempAuthScreen>
      <Text style={styles.title}>Opprett konto</Text>

      {formError ? (
        <View style={styles.banner}>
          <Text style={styles.bannerText}>{formError}</Text>
        </View>
      ) : null}

      {successMessage ? (
        <View style={[styles.banner, { backgroundColor: "#052E16", borderColor: "#166534" }]}>
          <Text style={[styles.bannerText, { color: "#BBF7D0" }]}>
            {successMessage}
          </Text>
        </View>
      ) : null}

      <View style={styles.fieldGroup}>
        <Text style={styles.label}>Navn</Text>
        <TextInput
          autoCapitalize="words"
          autoComplete="name"
          autoCorrect={false}
          placeholder="Ditt navn"
          placeholderTextColor="#64748B"
          style={styles.input}
          textContentType="name"
          value={displayName}
          onChangeText={setDisplayName}
        />
      </View>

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
          autoComplete="password-new"
          placeholder="Minst 8 tegn"
          placeholderTextColor="#64748B"
          secureTextEntry
          style={styles.input}
          textContentType="newPassword"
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
          <Text style={styles.primaryButtonText}>Opprett konto</Text>
        )}
      </Pressable>
    </TempAuthScreen>
  );
}
