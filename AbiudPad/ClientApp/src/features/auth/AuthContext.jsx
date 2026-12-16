import { createContext, useContext, useEffect, useState } from "react";
import { authService, userService } from "../../services";
import { MEMBERSHIP, ROLES } from "./constants";

const AuthContext = createContext(null);

/** The signed-in user and the session actions. */
export function AuthProvider({ children }) {
  // undefined while a stored session is being validated, null when signed out.
  const [user, setUser] = useState(() =>
    authService.hasSession() ? undefined : null,
  );

  useEffect(() => {
    authService.onSessionExpired(() => setUser(null));
    if (!authService.hasSession()) return;
    userService.getCurrent().then(setUser, () => setUser(null));
  }, []);

  async function login(email, password) {
    await authService.login(email, password);
    setUser(await userService.getCurrent());
  }

  async function logout() {
    await authService.logout();
    setUser(null);
  }

  /** Creates the account and signs in with it. */
  async function register(input) {
    await userService.register(input);
    await login(input.email, input.password);
  }

  async function changeMembership(tier) {
    setUser(await userService.changeMembership(tier));
  }

  const value = {
    user,
    loading: user === undefined,
    isWriter: user?.role === ROLES.writer,
    // Ads are shown to Basic members only.
    showAds: (user?.membershipTier ?? MEMBERSHIP.basic) === MEMBERSHIP.basic,
    login,
    logout,
    register,
    changeMembership,
  };

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
}

export const useAuth = () => useContext(AuthContext);
