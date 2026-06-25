import { View } from "react-native";

import { Text } from "@/shared/components/ui/Text";

import type { LessonBlock } from "../types/lesson-document.types";

type LessonBlockRendererProps = {
  block: LessonBlock;
};

export function LessonBlockRenderer({ block }: LessonBlockRendererProps) {
  if (block.type === "paragraph") {
    return (
      <Text variant="body" className="text-slate-700">
        {block.text}
      </Text>
    );
  }

  if (block.type === "bullet_list") {
    return (
      <View className="gap-2">
        {block.items.map((item) => (
          <View key={item} className="flex-row gap-2">
            <Text variant="body" className="text-primary-600">
              •
            </Text>
            <Text variant="body" className="flex-1 text-slate-700">
              {item}
            </Text>
          </View>
        ))}
      </View>
    );
  }

  if (block.type === "callout") {
    const isWarning = block.variant !== "tip" && block.variant !== "info";
    return (
      <View
        className={
          isWarning
            ? "rounded-xl border border-amber-200 bg-amber-50 p-3"
            : "rounded-xl border border-sky-200 bg-sky-50 p-3"
        }
      >
        <Text
          variant="subtitle"
          className={isWarning ? "text-amber-900" : "text-sky-900"}
        >
          {isWarning ? "⚠️ " : ""}
          {block.title}
        </Text>
        <Text
          variant="body"
          className={`mt-2 ${isWarning ? "text-amber-900" : "text-sky-900"}`}
        >
          {block.text}
        </Text>
      </View>
    );
  }

  return (
    <View className="rounded-xl border border-dashed border-slate-300 bg-slate-50 p-3">
      <Text variant="caption" className="text-slate-500">
        Media: {block.asset_id}
      </Text>
      {block.caption ? (
        <Text variant="body" className="mt-1 text-slate-600">
          {block.caption}
        </Text>
      ) : null}
    </View>
  );
}
