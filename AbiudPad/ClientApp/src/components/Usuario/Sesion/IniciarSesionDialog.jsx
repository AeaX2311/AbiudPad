import "../Usuario.css";
import { useState, useContext } from "react";
import { WUsuarioContext } from "../../../context/WUsuarioContext";
import Button from "@mui/material/Button";
import TextField from "@mui/material/TextField";
import Dialog from "@mui/material/Dialog";
import DialogActions from "@mui/material/DialogActions";
import DialogContent from "@mui/material/DialogContent";
import DialogTitle from "@mui/material/DialogTitle";
import Typography from "@mui/material/Typography";
import CrearUsuarioDialog from "../Agregar/CrearUsuarioDialog";
import Grid from "@mui/material/Grid";
import ErrorAlert from "../../Alertas/ErrorAlert";
import LoginOutlinedIcon from "@mui/icons-material/LoginOutlined";
import Box from "@mui/material/Box";

const modeloLoginUsuario = {
  correoElectronico: "",
  contrasenia: "",
};

export default function IniciarSesionDialog() {
  const { isAuthenticated } = useContext(WUsuarioContext);
  const [error, setError] = useState(null);

  //Dialogo
  const [open, setOpen] = useState(false);
  const handleClickOpen = () => {
    setOpen(true);
  };
  const handleClose = () => {
    setOpen(false);
    setError(null);
  };

  //Usuario
  const { iniciarSesion } = useContext(WUsuarioContext);
  const [usuario, setUsuario] = useState(modeloLoginUsuario);
  const handleChangeUser = (e) => {
    setUsuario({
      ...usuario,
      [e.target.name]: e.target.value,
    });
  };

  const handleSubmitForm = async (e) => {
    try {
      await iniciarSesion(usuario);
      window.location.href = "/";
    } catch (error) {
      setError(error.message);
    }
  };

  return (
    <div>
      {!isAuthenticated && (
        <Button id="btnIniciarSesion" onClick={handleClickOpen}>
          <Box sx={{ display: { xs: "flex", md: "none" } }}>
            <LoginOutlinedIcon />
          </Box>
          <Box sx={{ display: { xs: "none", md: "flex" } }}>Iniciar sesión</Box>
        </Button>
      )}

      <Dialog open={open} onClose={handleClose}>
        <DialogTitle className="dialogTittle">
          Iniciar sesión en AbiudPad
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
              <Button
                onClick={handleSubmitForm}
                sx={{ width: "100%" }}
                className="btnPrimary"
                size="small"
              >
                Iniciar sesión
              </Button>
            </Grid>
            <Grid item xs={2}>
              <Button
                onClick={handleClose}
                sx={{ width: "100%" }}
                className="btnLinkPequenio"
              >
                ¿Olvidaste tu contraseña?
              </Button>
            </Grid>
            <Grid item xs={1}>
              <Typography variant="body2" color="text.secondary" align="center">
                ¿No tienes una cuenta?
              </Typography>
            </Grid>
            <Grid item xs={1}>
              <CrearUsuarioDialog />
            </Grid>
          </Grid>
        </DialogActions>

        <ErrorAlert message={error} />
      </Dialog>
    </div>
  );
}
