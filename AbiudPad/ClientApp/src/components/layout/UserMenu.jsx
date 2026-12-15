import { IconButton } from "@mui/material";
import Avatar from "@mui/material/Avatar";
import Typography from "@mui/material/Typography";
import Box from "@mui/material/Box";
import ArrowDropDownIcon from "@mui/icons-material/ArrowDropDown";
import { useAuth } from "../../features/auth/AuthContext";
import NavMenu from "./NavMenu";
import ResetDemoData from "../ResetDemoData";

const links = [
  { label: "Mi perfil", to: "/profile" },
  { label: "Mensajes", to: "/messages" },
  { label: "Notificaciones", to: "/notifications" },
  { label: "Libreria", to: "/library" },
  { label: "Ayuda", to: "/help" },
  { label: "Configuraciones", to: "/settings" },
];

/** Avatar and name of the signed-in user, opening the account menu. */
export default function UserMenu() {
  const { user, logout } = useAuth();

  return (
    <ResetDemoData>
      {(openReset) => (
        <NavMenu
          id="user-menu"
          items={[
            ...links,
            ...(openReset
              ? [{ label: "Restablecer datos de la demo", onClick: openReset }]
              : []),
            { label: "Cerrar Sesion", onClick: logout },
          ]}
          trigger={(props) => (
            <IconButton sx={{ p: 0 }} aria-label="Cuenta" {...props}>
              <Avatar>{user.name[0]}</Avatar>
              <Box sx={{ display: { xs: "none", md: "flex" } }}>
                <UserName name={user.name} />
                <ArrowDropDownIcon />
              </Box>
            </IconButton>
          )}
        />
      )}
    </ResetDemoData>
  );
}

export function UserName({ name }) {
  return (
    <Typography
      variant="subtitle1"
      component="span"
      sx={{ color: "black", paddingLeft: "7px", fontWeight: "bold" }}
    >
      {name}
    </Typography>
  );
}
