import { createContext, useContext, useState } from "react";
import Box from "@mui/material/Box";
import Button from "@mui/material/Button";
import LoginOutlinedIcon from "@mui/icons-material/LoginOutlined";
import PersonAddAltOutlinedIcon from "@mui/icons-material/PersonAddAltOutlined";
import LoginDialog from "./LoginDialog";
import RegisterDialog from "./RegisterDialog";

const AuthDialogsContext = createContext(null);

/** Renders the login and sign-up dialogs once; any component can open them. */
export function AuthDialogsProvider({ children }) {
  // "login" | "register" | null
  const [dialog, setDialog] = useState(null);
  const close = () => setDialog(null);

  return (
    <AuthDialogsContext.Provider value={{ openDialog: setDialog }}>
      {children}
      <LoginDialog open={dialog === "login"} onClose={close} />
      <RegisterDialog open={dialog === "register"} onClose={close} />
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
    <Button onClick={() => openDialog(dialog)}>
      <Box sx={{ display: { xs: "flex", md: "none" } }}>
        <Icon aria-label={label} />
      </Box>
      <Box sx={{ display: { xs: "none", md: "flex" } }}>{label}</Box>
    </Button>
  );
}
