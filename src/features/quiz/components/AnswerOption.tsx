import { Pressable, View } from "react-native";
import { Ionicons } from "@expo/vector-icons";

import type { AnswerOptionVisualState } from "@/features/quiz/types";
import { Text } from "@/shared/components/ui/Text";

type AnswerOptionProps = {
  label: string;
  text: string;
  state: AnswerOptionVisualState;
  disabled?: boolean;
  onPress: () => void;
};

const containerStyles: Record<AnswerOptionVisualState, string> = {
  default: "border-slate-200 bg-white",
  selected: "border-primary-500 bg-primary-50",
  correct: "border-green-500 bg-green-50",
  incorrect: "border-red-500 bg-red-50",
  muted: "border-slate-100 bg-slate-50 opacity-70",
};

const labelBgStyles: Record<AnswerOptionVisualState, string> = {
  default: "bg-slate-100",
  selected: "bg-primary-600",
  correct: "bg-green-600",
  incorrect: "bg-red-600",
  muted: "bg-slate-200",
};

const labelTextStyles: Record<AnswerOptionVisualState, string> = {
  default: "text-slate-700",
  selected: "text-white",
  correct: "text-white",
  incorrect: "text-white",
  muted: "text-slate-500",
};

function OptionIcon({ state }: { state: AnswerOptionVisualState }) {
  if (state === "correct") {
    return <Ionicons name="checkmark-circle" size={20} color="#16A34A" />;
  }
  if (state === "incorrect") {
    return <Ionicons name="close-circle" size={20} color="#DC2626" />;
  }
  return null;
}

export function AnswerOption({
  label,
  text,
  state,
  disabled = false,
  onPress,
}: AnswerOptionProps) {
  return (
    <Pressable
      accessibilityRole="radio"
      accessibilityState={{ selected: state === "selected", disabled }}
      disabled={disabled}
      onPress={onPress}
      className={[
        "flex-row items-center gap-3 rounded-xl border-2 px-4 py-3",
        containerStyles[state],
        disabled ? "opacity-90" : "active:opacity-80",
      ].join(" ")}
    >
      <View
        className={[
          "h-8 w-8 items-center justify-center rounded-full",
          labelBgStyles[state],
        ].join(" ")}
      >
        <Text variant="label" className={labelTextStyles[state]}>
          {label}
        </Text>
      </View>
      <Text variant="body" className="flex-1 text-slate-900">
        {text}
      </Text>
      <OptionIcon state={state} />
    </Pressable>
  );
}

type AnswerOptionListProps = {
  options: Array<{ id: string; label: string; option_text: string }>;
  getOptionState: (optionId: string) => AnswerOptionVisualState;
  disabled?: boolean;
  onSelect: (optionId: string) => void;
};

export function AnswerOptionList({
  options,
  getOptionState,
  disabled = false,
  onSelect,
}: AnswerOptionListProps) {
  return (
    <View className="gap-3">
      {options.map((option) => (
        <AnswerOption
          key={option.id}
          label={option.label}
          text={option.option_text}
          state={getOptionState(option.id)}
          disabled={disabled}
          onPress={() => onSelect(option.id)}
        />
      ))}
    </View>
  );
}
