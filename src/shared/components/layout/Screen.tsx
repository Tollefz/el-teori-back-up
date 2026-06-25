import {
  RefreshControl,
  ScrollView,
  StyleSheet,
  View,
  type ScrollViewProps,
} from "react-native";
import { SafeAreaView } from "react-native-safe-area-context";
import type { ReactNode } from "react";

import { Text } from "@/shared/components/ui/Text";

type ScreenProps = ScrollViewProps & {
  title?: string;
  children: ReactNode;
  padded?: boolean;
  scrollable?: boolean;
  refreshing?: boolean;
  onRefresh?: () => void;
};

export function Screen({
  title,
  children,
  padded = true,
  scrollable = true,
  contentContainerStyle,
  refreshing,
  onRefresh,
  ...props
}: ScreenProps) {
  const content = (
    <View style={[styles.content, padded ? styles.padded : undefined]}>
      {title ? (
        <Text variant="title" className="mb-4">
          {title}
        </Text>
      ) : null}
      {children}
    </View>
  );

  return (
    <SafeAreaView style={styles.safeArea} edges={["top"]}>
      {scrollable ? (
        <ScrollView
          style={styles.flex}
          contentContainerStyle={[{ flexGrow: 1 }, contentContainerStyle]}
          keyboardShouldPersistTaps="handled"
          refreshControl={
            onRefresh ? (
              <RefreshControl
                refreshing={refreshing ?? false}
                onRefresh={onRefresh}
              />
            ) : undefined
          }
          {...props}
        >
          {content}
        </ScrollView>
      ) : (
        content
      )}
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  safeArea: {
    flex: 1,
    backgroundColor: "#F1F5F9",
  },
  flex: {
    flex: 1,
  },
  content: {
    flex: 1,
  },
  padded: {
    padding: 16,
  },
});
