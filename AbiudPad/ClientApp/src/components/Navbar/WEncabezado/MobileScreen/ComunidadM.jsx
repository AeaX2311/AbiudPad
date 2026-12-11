import { useContext } from "react";
import { WUsuarioContext } from "../../../../context/WUsuarioContext";
import ForumOutlinedIcon from "@mui/icons-material/ForumOutlined";
import IconButton from "@mui/material/IconButton";
import { Link as LinkR } from "react-router-dom";

export default function ComunidadM() {
  const { isAuthenticated } = useContext(WUsuarioContext);

  return (
    <>
      {isAuthenticated && (
        <LinkR
          to="/DetalleLibro/16"
          key="btnComunidad"
          underline="none"
          className="btnLinkEncabezado"
        >
          <IconButton aria-label="delete" disabled color="primary">
            <ForumOutlinedIcon />
          </IconButton>
        </LinkR>
      )}
    </>
  );
}
