import { useQuery } from "@tanstack/react-query";

import { useAuthSession } from "@/features/auth/hooks/useAuth";
import { modulesService } from "@/features/modules/services/modules.service";
import { QUERY_KEYS } from "@/shared/lib/constants";

export function useModules() {
  const { user, isAuthenticated } = useAuthSession();

  return useQuery({
    queryKey: QUERY_KEYS.modules(user?.id ?? ""),
    queryFn: () => modulesService.fetchAll(user!.id),
    enabled: isAuthenticated && !!user?.id,
  });
}

export function useModuleDetail(moduleId: string) {
  const { user, isAuthenticated } = useAuthSession();

  return useQuery({
    queryKey: QUERY_KEYS.module(user?.id ?? "", moduleId),
    queryFn: () => modulesService.fetchDetail(moduleId, user!.id),
    enabled: isAuthenticated && !!user?.id && !!moduleId,
  });
}
