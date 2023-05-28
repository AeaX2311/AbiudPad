import Box from "@mui/material/Box";
import ComunidadM from "./ComunidadM";
import LogoM from "./LogoM";
import MenuM from "./MenuM";
import UsuarioM from "./UsuarioM";
import EscribirM from "./EscribirM";

export default function HeaderM() {
  return (
    <Box sx={{ display: { xs: "flex", md: "none" } }} className="headerM">
      <LogoM />
      <MenuM />
      <ComunidadM />
      <EscribirM />
      <UsuarioM />
      {/* {isAuthenticated && <PremiumBoton />} */}
    </Box>
  );
}
