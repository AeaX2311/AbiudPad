import { createContext, lazy, Suspense, useContext, useState } from "react";
import Box from "@mui/material/Box";
import Button from "@mui/material/Button";
import LoginOutlinedIcon from "@mui/icons-material/LoginOutlined";
import PersonAddAltOutlinedIcon from "@mui/icons-material/PersonAddAltOutlined";

// Loaded on first open: they are most of the auth code and every visitor pays for the shell.
const LoginDialog = lazy(() => import("./LoginDialog"));
const RegisterDialog = lazy(() => import("./RegisterDialog"));

const AuthDialogsContext = createContext(null);

/** Renders the login and sign-up dialogs once; any component can open them. */
export function AuthDialogsProvider({ children }) {
  // "login" | "register" | null
  const [dialog, setDialog] = useState(null);
  // Dialogs opened at least once stay mounted, so closing still plays the transition.
  const [mounted, setMounted] = useState({});
  const close = () => setDialog(null);
  const openDialog = (name) => {
    setMounted((m) => ({ ...m, [name]: true }));
    setDialog(name);
  };

  return (
    <AuthDialogsContext.Provider value={{ openDialog }}>
      {children}
      <Suspense fallback={null}>
        {mounted.login && (
          <LoginDialog open={dialog === "login"} onClose={close} />
        )}
        {mounted.register && (
          <RegisterDialog open={dialog === "register"} onClose={close} />
        )}
      </Suspense>
    </AuthDialogsContext.Provider>
  );
}

export const useAuthDialogs = () => useContext(AuthDialogsContext);

const buttons = {
  login: { label: "Iniciar sesión", Icon: LoginOutlinedIcon },
  register: { label: "Crear cuenta", Icon: PersonAddAltOutlinedIcon },
};

/** Opens a dialog; shows only its icon on small screens. */
export function AuthDialogButton({ dialog }) {
  const { openDialog } = useAuthDialogs();
  const { label, Icon } = buttons[dialog];

  return (
    <Button onClick={() => openDialog(dialog)} aria-label={label}>
      <Box sx={{ display: { xs: "flex", md: "none" } }}>
        <Icon />
      </Box>
      <Box sx={{ display: { xs: "none", md: "flex" } }}>{label}</Box>
    </Button>
  );
}
