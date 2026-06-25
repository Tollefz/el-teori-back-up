import { View } from "react-native";

type LoadingSkeletonProps = {
  lines?: number;
};

export function LoadingSkeleton({ lines = 3 }: LoadingSkeletonProps) {
  return (
    <View className="gap-3">
      {Array.from({ length: lines }).map((_, index) => (
        <View
          key={index}
          className="h-4 rounded-lg bg-slate-200"
          style={{ width: `${100 - index * 12}%` }}
        />
      ))}
    </View>
  );
}
