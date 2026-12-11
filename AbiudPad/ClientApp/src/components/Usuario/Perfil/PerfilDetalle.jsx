import { useContext, useEffect, useState } from "react";
import { WLibroContext } from "../../../context/WLibroContext";
import { WUsuarioContext, ROLES } from "../../../context/WUsuarioContext";
import { Skeleton, Grid, Button, Divider } from "@mui/material";
import { Link as LinkR } from "react-router-dom";
import IconButton from "@mui/material/IconButton";
import CompartirPerfil from "./CompartirPerfil";
import Alert from "../../Alertas/Alert";
import TarjetaLibroForEditJV from "../../Libro/Listado/TarjetaLibroForEditJV";

export default function PerfilDetalle() {
  const { userRole, getTipoMembresia, setTipoMembresia } =
    useContext(WUsuarioContext);
  const [membresia, setMembresia] = useState("Básica");
  const [alerta, setAlerta] = useState(null);

  useEffect(() => {
    setMembresia(getTipoMembresia);
  }, []);

  return (
    <Grid container spacing={2}>
      <Grid item xs={12}>
        <center>
          <h3>Tu membresia actual es: {membresia}</h3>
          <Button
            variant="outlined"
            color="error"
            security="warning"
            onClick={async () => {
              setAlerta("Membresia cancelada");
              setTipoMembresia(1);
            }}
          >
            Cancelar suscripción
          </Button>
        </center>
      </Grid>
      <Grid item xs={12} sm={4}>
        <LeftContent />
      </Grid>
      <Grid item xs={12} sm={8}>
        {userRole != null && userRole === ROLES.writer && <RightContent1 />}
        <RightContent2 />
      </Grid>

      <Alert message={alerta} severity="success" />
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
        aria-label="AbiudPad"
        style={{
          backgroundImage: `url('/resources/Icon.svg'`,
          marginBottom: "10px",
        }}
      />

      <Divider />
      <p style={{ marginBottom: "0" }}>COMPARTIR PERFIL</p>
      <CompartirPerfil horizontalmente={true} />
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
              <TarjetaLibroForEditJV libro={libro} />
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
