import {
  TextInput,
  View,
  type TextInputProps,
} from "react-native";
import { Controller, type Control, type FieldPath, type FieldValues } from "react-hook-form";

import { Text } from "@/shared/components/ui/Text";

type AuthTextFieldProps<T extends FieldValues> = {
  control: Control<T>;
  name: FieldPath<T>;
  label: string;
  error?: string;
  inputProps?: TextInputProps;
};

export function AuthTextField<T extends FieldValues>({
  control,
  name,
  label,
  error,
  inputProps,
}: AuthTextFieldProps<T>) {
  return (
    <View className="gap-1.5">
      <Text variant="label" className="text-slate-700">
        {label}
      </Text>
      <Controller
        control={control}
        name={name}
        render={({ field: { onChange, onBlur, value } }) => (
          <TextInput
            autoCapitalize="none"
            autoCorrect={false}
            className={[
              "rounded-xl border bg-white px-4 py-3 text-base text-slate-900",
              error ? "border-red-500" : "border-slate-200",
            ].join(" ")}
            placeholderTextColor="#94A3B8"
            onBlur={onBlur}
            onChangeText={onChange}
            value={value ?? ""}
            {...inputProps}
          />
        )}
      />
      {error ? (
        <Text variant="caption" className="text-red-600">
          {error}
        </Text>
      ) : null}
    </View>
  );
}
