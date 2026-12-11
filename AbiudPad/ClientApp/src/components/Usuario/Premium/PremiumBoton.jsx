import "./Premium.css";
import { useContext } from "react";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import { Link as LinkR } from "react-router-dom";
import BoltIcon from "@mui/icons-material/Bolt";

export default function PremiumBoton() {
  const { usuarioAutentificado } = useContext(WUsuarioContext);
  const textoBoton =
    usuarioAutentificado.idTipoMembresia === 2
      ? "Prueba Premium+"
      : "Cámbiate a Premium";

  return (
    <>
      {usuarioAutentificado.idTipoMembresia !== 3 && (
        <LinkR
          to="/Premium"
          key="btnPremium"
          underline="none"
          className="btnPremium"
        >
          <div
            style={{ display: "flex", alignItems: "center", height: "100%" }}
          >
            <BoltIcon sx={{ color: "var(--ap-premium-light)" }} />
            {textoBoton}
          </div>
        </LinkR>
      )}
    </>
  );
}
