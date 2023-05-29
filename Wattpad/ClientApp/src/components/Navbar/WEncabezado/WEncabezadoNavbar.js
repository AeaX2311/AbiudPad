import "../NavBar.css";
import { useContext } from "react";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import PremiumBoton from "../../Usuario/Premium/PremiumBoton";
import AppBar from "@mui/material/AppBar";
import HeaderM from "./MobileScreen/HeaderM";
import HeaderFS from "./FullScreen/HeaderFS";
import Box from "@mui/material/Box";

export default function WEncabezadoNavbar() {
  const { isAuthenticated } = useContext(WUsuarioContext);

  return (
    <>
      <AppBar position="sticky">
        <div className="myNavbar">
          <HeaderFS />
          <HeaderM />
        </div>
      </AppBar>
      <Box
        sx={{
          display: { xs: "flex", md: "none" },
          backgroundColor: "white",
          alignItems: "center",
          justifyContent: "center",
          marginTop: 1,
          marginBottom: 1,
        }}
      >
        {isAuthenticated && <PremiumBoton />}
      </Box>
    </>
  );
}
