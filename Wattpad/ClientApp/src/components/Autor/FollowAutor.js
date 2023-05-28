import "./Autor.css";
import { Button, Skeleton, Typography } from "@mui/material";
import Avatar from "@mui/material/Avatar";
import LinkAutor from "./LinkAutor";
import PersonAddAlt1Icon from "@mui/icons-material/PersonAddAlt1";
import CompartirPerfil from "../Usuario/Perfil/CompartirPerfil";

export default function FollowAutor({ autor }) {
  return (
    <>
      {autor ? (
        <div className="followAutor">
          <Avatar sx={{ width: "72px", height: "72px" }}>
            {autor.nombre[0]}
          </Avatar>
          <LinkAutor autor={autor} />
          <BotonFollow />
          <Typography variant="body2" color="text.secondary">
            Compartir
          </Typography>
          <CompartirPerfil
            horizontalmente={window.matchMedia("(max-width: 767px)").matches}
          />
        </div>
      ) : (
        <Skeleton variant="circular" width="72px" height="72px" />
      )}
    </>
  );
}

function BotonFollow() {
  return (
    <Button
      variant="outlined"
      startIcon={<PersonAddAlt1Icon />}
      className="btnFollow"
    >
      Seguir
    </Button>
  );
}
