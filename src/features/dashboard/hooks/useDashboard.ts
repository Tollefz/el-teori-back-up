import { useQuery } from "@tanstack/react-query";

import { useAuthSession } from "@/features/auth/hooks/useAuth";
import { dashboardService } from "@/features/dashboard/services/dashboard.service";
import { QUERY_KEYS } from "@/shared/lib/constants";

export function useDashboard() {
  const { user, isAuthenticated } = useAuthSession();

  return useQuery({
    queryKey: QUERY_KEYS.dashboard(user?.id ?? ""),
    queryFn: () => dashboardService.fetchDashboard(user!.id),
    enabled: isAuthenticated && !!user?.id,
  });
}
