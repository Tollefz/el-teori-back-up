import { Text as RNText, type TextProps as RNTextProps } from "react-native";

type TextVariant = "title" | "subtitle" | "body" | "caption" | "label";

type TextProps = RNTextProps & {
  variant?: TextVariant;
  className?: string;
};

const variantStyles: Record<TextVariant, string> = {
  title: "text-2xl font-bold text-slate-900",
  subtitle: "text-lg font-semibold text-slate-900",
  body: "text-base text-slate-900",
  caption: "text-sm text-slate-500",
  label: "text-base font-semibold",
};

export function Text({
  variant = "body",
  className,
  ...props
}: TextProps) {
  return (
    <RNText
      className={[variantStyles[variant], className ?? ""].join(" ")}
      {...props}
    />
  );
}
