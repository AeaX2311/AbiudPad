import { useContext } from "react";
import { WLibroContext } from "../../../context/WLibroContext";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import { Skeleton, Grid, Typography, Button, Divider } from "@mui/material";
import { Link as LinkR } from "react-router-dom";
import TarjetaLibroForEdit from "../../Libro/Listado/TarjetaLibroForEdit";
import IconButton from "@mui/material/IconButton";
import FacebookOutlinedIcon from "@mui/icons-material/FacebookOutlined";
import TwitterIcon from "@mui/icons-material/Twitter";
import PinterestIcon from "@mui/icons-material/Pinterest";
import EmailIcon from "@mui/icons-material/Email";

export default function PerfilDetalle() {
  const { userRole } = useContext(WUsuarioContext);

  return (
    <Grid container spacing={2}>
      <Grid item xs={4}>
        <LeftContent />
      </Grid>
      <Grid item xs={8}>
        {userRole != null && userRole === "A" && <RightContent1 />}
        <RightContent2 />
      </Grid>
    </Grid>
  );
}

function LeftContent() {
  return (
    <div className="appContainer">
      <p>Descripcion...</p>
      <Divider />
      <p style={{ marginBottom: "0" }}>SIGUIENDO</p>
      <IconButton
        className="btnJustIcon"
        aria-label="wattpad"
        style={{
          backgroundImage: `url('/resources/WIcon1.jpg'`,
          marginBottom: "10px",
        }}
      />

      <Divider />
      <p style={{ marginBottom: "0" }}>COMPARTIR PERFIL</p>
      <div>
        <IconButton className="btnJustIcon" aria-label="facebook">
          <FacebookOutlinedIcon
            style={{ width: "100%", height: "100%", color: "#3b5998" }}
          />
        </IconButton>
        <IconButton className="btnJustIcon" aria-label="twitter">
          <TwitterIcon
            style={{ width: "100%", height: "100%", color: "#55acee" }}
          />
        </IconButton>
        <IconButton className="btnJustIcon" aria-label="pinterest">
          <PinterestIcon
            style={{ width: "100%", height: "100%", color: "#bd081c" }}
          />
        </IconButton>
        <IconButton
          className="btnJustIcon"
          aria-label="tumblr"
          sx={{ backgroundColor: "#35465c" }}
        >
          <Typography color="white">T</Typography>
        </IconButton>
        <IconButton className="btnJustIcon" aria-label="mail">
          <EmailIcon
            style={{ width: "100%", height: "100%", color: "#b333a8" }}
          />
        </IconButton>
      </div>
    </div>
  );
}

function RightContent1() {
  const { usuarioAutentificado } = useContext(WUsuarioContext);

  return (
    <div className="appContainer">
      <center>
        <h1>Historias por {usuarioAutentificado.nombre}</h1>
        <LinkR to="/AgregarLibro" underline="none" className="btnBanner">
          Escribir
        </LinkR>
      </center>
      <ListadoLibrosAutor idUsuario={usuarioAutentificado.idUsuario} />
    </div>
  );
}

function ListadoLibrosAutor({ idUsuario }) {
  const { findByAutor } = useContext(WLibroContext);
  const libros = findByAutor(idUsuario);

  return (
    <>
      <p>{libros?.length ?? 0} historias creadas.</p>
      <Grid
        container
        spacing={{ xs: 1, md: 3 }}
        columns={{ xs: 1, sm: 1, md: 1 }}
        id="listadoLibros"
      >
        {libros?.length ?? 0 !== 0 ? (
          libros.map((libro) => (
            <Grid
              item
              xs={1}
              sm={1}
              md={6}
              key={libro.idLibro}
              sx={{ height: 250 }}
            >
              <TarjetaLibroForEdit libro={libro} />
            </Grid>
          ))
        ) : (
          <></>
        )}
      </Grid>
    </>
  );
}

function RightContent2() {
  return (
    <div className="appContainer">
      <Skeleton
        variant="rectangular"
        animation={false}
        sx={{ width: "33%", height: "30px", marginBottom: "10px" }}
      />
      <Skeleton
        variant="rectangular"
        animation={false}
        sx={{ width: "23%", height: "18px", marginBottom: "15px" }}
      />
      <div style={{ position: "relative" }}>
        <div className="noReadingList">
          <Button variant="contained" className="btnBanner">
            Crear lista de lectura
          </Button>
        </div>
        <div style={{ display: "flex" }}>
          {Array.from({ length: 4 }).map((_, index) => (
            <Skeleton
              key={index}
              variant="rectangular"
              animation={false}
              sx={{ width: "22.5%", height: "220px", marginRight: "3.3%" }}
            />
          ))}
        </div>
      </div>
    </div>
  );
}
