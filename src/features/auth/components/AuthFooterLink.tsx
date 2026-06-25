import { Pressable, View } from "react-native";
import { Link } from "expo-router";

import { Text } from "@/shared/components/ui/Text";

type AuthFooterLinkProps = {
  prompt: string;
  linkLabel: string;
  href: "/(auth)/login" | "/(auth)/register" | "/(auth)/forgot-password";
};

export function AuthFooterLink({ prompt, linkLabel, href }: AuthFooterLinkProps) {
  return (
    <View className="mt-6 flex-row items-center justify-center gap-1">
      <Text variant="body" className="text-slate-500">
        {prompt}
      </Text>
      <Link href={href} asChild>
        <Pressable>
          <Text variant="label" className="text-primary-600">
            {linkLabel}
          </Text>
        </Pressable>
      </Link>
    </View>
  );
}
