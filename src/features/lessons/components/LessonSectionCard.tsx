import { View } from "react-native";

import { Card } from "@/shared/components/ui/Card";
import { Text } from "@/shared/components/ui/Text";

import type { LessonSection } from "../types/lesson-document.types";
import { SECTION_ICONS } from "../types/lesson-document.types";
import { LessonBlockRenderer } from "./LessonBlockRenderer";

type LessonSectionCardProps = {
  section: LessonSection;
};

export function LessonSectionCard({ section }: LessonSectionCardProps) {
  const icon = SECTION_ICONS[section.key];
  const isRemember = section.key === "remember";

  return (
    <Card className={isRemember ? "border-primary-200 bg-primary-50/40" : undefined}>
      <View className="flex-row items-start gap-2">
        <Text variant="body">{icon}</Text>
        <Text variant="subtitle" className="flex-1">
          {section.title}
        </Text>
      </View>
      <View className="mt-3 gap-3">
        {section.blocks.map((block, index) => (
          <LessonBlockRenderer
            key={`${section.key}-${index}-${block.type}`}
            block={block}
          />
        ))}
      </View>
    </Card>
  );
}
