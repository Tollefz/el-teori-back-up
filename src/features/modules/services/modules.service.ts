import { modulesRepository } from "@/infrastructure/supabase/repositories/modules.repository";

export const modulesService = {
  fetchAll: modulesRepository.fetchModulesWithProgress,
  fetchDetail: modulesRepository.fetchModuleDetail,
};
