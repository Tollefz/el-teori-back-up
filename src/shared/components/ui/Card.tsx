import { View, type ViewProps } from "react-native";

type CardProps = ViewProps & {
  className?: string;
};

export function Card({ children, className, ...props }: CardProps) {
  return (
    <View
      className={[
        "rounded-2xl border border-slate-200 bg-white p-4",
        className ?? "",
      ].join(" ")}
      {...props}
    >
      {children}
    </View>
  );
}
