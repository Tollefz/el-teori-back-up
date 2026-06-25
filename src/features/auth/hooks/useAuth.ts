import { useAuth } from "@/features/auth/context/AuthProvider";

export function useAuthSession() {
  const { session, user, isAuthenticated, isInitialized } = useAuth();
  return { session, user, isAuthenticated, isInitialized };
}

export function useSignIn() {
  const { signIn, isLoading } = useAuth();
  return { signIn, isLoading };
}

export function useSignUp() {
  const { signUp, isLoading } = useAuth();
  return { signUp, isLoading };
}

export function useSignOut() {
  const { signOut, isLoading } = useAuth();
  return { signOut, isLoading };
}

export function useResetPassword() {
  const { resetPassword, isLoading } = useAuth();
  return { resetPassword, isLoading };
}
