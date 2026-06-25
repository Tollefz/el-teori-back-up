import { useRouter } from "expo-router";

import { ModulesScreen } from "@/features/modules/screens/ModulesScreen";

export default function PracticeScreen() {
  const router = useRouter();

  return (
    <ModulesScreen
      onModulePress={(moduleId) =>
        router.push({
          pathname: "/module/[moduleId]",
          params: { moduleId },
        })
      }
    />
  );
}
