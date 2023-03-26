import { useState, useContext } from "react";
import { WUsuarioContext } from "../../context/WUsuarioContext";
import Button from "@mui/material/Button";
import TextField from "@mui/material/TextField";
import Dialog from "@mui/material/Dialog";
import DialogActions from "@mui/material/DialogActions";
import DialogContent from "@mui/material/DialogContent";
import DialogContentText from "@mui/material/DialogContentText";
import DialogTitle from "@mui/material/DialogTitle";
import InfoSharpIcon from "@mui/icons-material/InfoSharp";
import BootstrapTooltip from "../Tooltip/BootstrapTooltip";
import MenuItem from "@mui/material/MenuItem";
import FormControl from "@mui/material/FormControl";
import Select from "@mui/material/Select";
import InputLabel from "@mui/material/InputLabel";
import FormGroup from "@mui/material/FormGroup";
import FormControlLabel from "@mui/material/FormControlLabel";
import Typography from "@mui/material/Typography";
import Checkbox from "@mui/material/Checkbox";
import { dias, meses, anios } from "./FechasData";
import Link from "@mui/material/Link";
import Grid from "@mui/material/Grid";
import Item from "@mui/material/Grid";
import "./Usuario.css";

const modeloUsuario = {
  correoElectronico: "",
  contrasenia: "",
};

function IniciarSesionDialog() {
  //Dialogo
  const [open, setOpen] = useState(false);
  const handleClickOpen = () => {
    setOpen(true);
  };
  const handleClose = () => {
    setOpen(false);
  };

  //Usuario
  const { iniciarSesion, usuarioAutentificado } = useContext( WUsuarioContext );
  const [usuario, setUsuario] = useState(modeloUsuario);
  const handleChangeUser = (e) => {
    setUsuario({
      ...usuario,
      [e.target.name]: e.target.value,
    });
  };

  const handleSubmitForm = async (e) => {
    e.preventDefault();

    console.log(JSON.stringify({ usuario }))
    const response = await fetch('api/WUsuario/Login', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json'
      },
      body: JSON.stringify({ usuario })
    });

    if (response.ok) {
      const data = await response.json();
      const token = data.token;

      // Guardar token de acceso en el almacenamiento local
      localStorage.setItem('token', token);
      console.log("Token guardado en el almacenamiento local" + token)

      // Redirigir al usuario a la página de inicio
      window.location.href = '/';
    } else {
      const data = await response.json();
      const mensaje = data.mensaje;
      console.log(mensaje)
    }
  };

  // const handleSubmitForm = (e) => {
  //   try {
  //       iniciarSesion( usuario );
        
  //       if(usuarioAutentificado != null) {
  //           console.log( "Usuario autenticado");
  //           console.log( usuarioAutentificado );
  //           console.log( usuarioAutentificado.tipoUsuario  + " " + usuarioAutentificado.nombre)
  //       }

  //       else
  //           console.log( "Usuario no autenticado" );

  //       handleClose();
  //   } catch (error) {
  //       console.log( error );
  //   }

  // };

  return (
    <div>
      <Button onClick={handleClickOpen}>
        Iniciar sesión
      </Button>
      <Dialog open={open} onClose={handleClose}>
        <DialogTitle className="dialogTittle">
          Iniciar sesion en Wattpad
        </DialogTitle>

        <DialogContent className="dialogContent">
          <h3 className="h3Form">Correo electronico</h3>
          <TextField
            name="correoElectronico"
            type="text"
            sx={{ width: "100%" }}
            value={usuario.correoElectronico}
            onChange={(e) => handleChangeUser(e)}
            size="small"
          />

          <h3 className="h3Form">Contraseña</h3>
          <TextField
            name="contrasenia"
            type="password"
            sx={{ width: "100%" }}
            value={usuario.contrasenia}
            onChange={(e) => handleChangeUser(e)}
            size="small"
          />
        </DialogContent>

        <DialogActions>
          <Grid container spacing={1} columns={{ xs: 2 }}>
            <Grid item xs={2}>
              <Button onClick={handleSubmitForm} sx={{ width: "100%" }} className="btnPrimary" size="small">
                Iniciar sesión
              </Button>
            </Grid>
            <Grid item xs={2}>
            <Button onClick={handleClose} sx={{ width: "100%" }} className="btnLinkPequenio">
                ¿Olvidaste tu contraseña?
              </Button>
            </Grid>
            <Grid item xs={1}>
              <Typography variant="body2" color="text.secondary" align="center">
                ¿No tienes una cuenta?
              </Typography>
            </Grid>
            <Grid item xs={1}>
              <Link to="/crear-cuenta" className="link">
                Crear cuenta
              </Link>
            </Grid>
          </Grid>
        </DialogActions>
      </Dialog>
    </div>
  );
}

export default IniciarSesionDialog;