import AsyncStorage from "@react-native-async-storage/async-storage";
import { createClient } from "@supabase/supabase-js";

import { env } from "@/shared/lib/env";

console.log("[supabase] Loaded Supabase URL:", env.EXPO_PUBLIC_SUPABASE_URL);
console.log("[supabase] Anon key present:", Boolean(env.EXPO_PUBLIC_SUPABASE_ANON_KEY));

export const supabase = createClient(
  env.EXPO_PUBLIC_SUPABASE_URL,
  env.EXPO_PUBLIC_SUPABASE_ANON_KEY,
  {
    auth: {
      storage: AsyncStorage,
      autoRefreshToken: true,
      persistSession: true,
      detectSessionInUrl: false,
    },
  },
);

console.log("[supabase] Client ready for:", env.EXPO_PUBLIC_SUPABASE_URL);