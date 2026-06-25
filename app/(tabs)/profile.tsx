import { useState } from "react";
import { View } from "react-native";

import { useAuth } from "@/features/auth/context/AuthProvider";
import { AuthErrorBanner } from "@/features/auth/components/AuthErrorBanner";
import { Screen } from "@/shared/components/layout/Screen";
import { Button } from "@/shared/components/ui/Button";
import { Card } from "@/shared/components/ui/Card";
import { Text } from "@/shared/components/ui/Text";
import { env } from "@/shared/lib/env";

export default function ProfileScreen() {
  const { user, signOut, isLoading } = useAuth();
  const [error, setError] = useState<string | null>(null);

  const handleSignOut = async () => {
    setError(null);

    try {
      await signOut();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Kunne ikke logge ut");
    }
  };

  return (
    <Screen title="Profil">
      <View className="gap-4">
        {error ? <AuthErrorBanner message={error} /> : null}

        <Card>
          <Text variant="subtitle">Konto</Text>
          <Text variant="body" className="mt-2 text-slate-600">
            {user?.email ?? "—"}
          </Text>
          {user?.user_metadata?.display_name ? (
            <Text variant="caption" className="mt-1 text-slate-500">
              {String(user.user_metadata.display_name)}
            </Text>
          ) : null}
        </Card>

        <Card>
          <Text variant="subtitle">Miljø</Text>
          <Text variant="caption" className="mt-1 text-slate-500">
            {env.EXPO_PUBLIC_APP_ENV}
          </Text>
        </Card>

        <Button
          label="Logg ut"
          variant="secondary"
          loading={isLoading}
          onPress={handleSignOut}
        />
      </View>
    </Screen>
  );
}
