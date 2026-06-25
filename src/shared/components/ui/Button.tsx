import {
  Pressable,
  type PressableProps,
  ActivityIndicator,
  View,
} from "react-native";

import { Text } from "./Text";

type ButtonVariant = "primary" | "secondary" | "ghost";

type ButtonProps = PressableProps & {
  label: string;
  variant?: ButtonVariant;
  loading?: boolean;
};

const variantStyles: Record<ButtonVariant, string> = {
  primary: "bg-primary-600 active:bg-primary-700",
  secondary: "bg-slate-100 active:bg-slate-200",
  ghost: "bg-transparent active:bg-slate-100",
};

const variantTextStyles: Record<ButtonVariant, string> = {
  primary: "text-white",
  secondary: "text-slate-900",
  ghost: "text-primary-600",
};

export function Button({
  label,
  variant = "primary",
  loading = false,
  disabled,
  className,
  ...props
}: ButtonProps & { className?: string }) {
  const isDisabled = disabled || loading;

  return (
    <Pressable
      accessibilityRole="button"
      disabled={isDisabled}
      className={[
        "items-center justify-center rounded-xl px-4 py-3",
        variantStyles[variant],
        isDisabled ? "opacity-50" : "",
        className ?? "",
      ].join(" ")}
      {...props}
    >
      {loading ? (
        <ActivityIndicator
          color={variant === "primary" ? "#FFFFFF" : "#2563EB"}
        />
      ) : (
        <Text
          variant="label"
          className={[variantTextStyles[variant], "text-center"].join(" ")}
        >
          {label}
        </Text>
      )}
    </Pressable>
  );
}
