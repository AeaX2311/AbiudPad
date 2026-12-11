import "../Usuario.css";
import { useState, useContext, useEffect } from "react";
import { WUsuarioContext, ROLES } from "../../../context/WUsuarioContext";
import { dias, meses, anios } from "./FechasData";
import Button from "@mui/material/Button";
import TextField from "@mui/material/TextField";
import Dialog from "@mui/material/Dialog";
import DialogActions from "@mui/material/DialogActions";
import DialogContent from "@mui/material/DialogContent";
import DialogContentText from "@mui/material/DialogContentText";
import DialogTitle from "@mui/material/DialogTitle";
import InfoSharpIcon from "@mui/icons-material/InfoSharp";
import BootstrapTooltip from "../../Tooltip/BootstrapTooltip";
import MenuItem from "@mui/material/MenuItem";
import FormControl from "@mui/material/FormControl";
import Select from "@mui/material/Select";
import InputLabel from "@mui/material/InputLabel";
import FormGroup from "@mui/material/FormGroup";
import FormControlLabel from "@mui/material/FormControlLabel";
import Typography from "@mui/material/Typography";
import Checkbox from "@mui/material/Checkbox";
import { RadioGroup, Radio } from "@mui/material";
import ErrorAlert from "../../Alertas/ErrorAlert";
import Box from "@mui/material/Box";
import PersonAddAltOutlinedIcon from "@mui/icons-material/PersonAddAltOutlined";

const modeloUsuario = {
  idUsuario: null,
  nombre: "",
  correoElectronico: "",
  diaNacimiento: "",
  mesNacimiento: "",
  anioNacimiento: "",
  contrasenia: "",
  contraseniaConfirm: "",
  fechaNacimiento: null,
  tipoUsuario: ROLES.reader,
  idTipoMembresia: 1,
};

const MenuProps = {
  PaperProps: {
    style: {
      maxHeight: 400,
    },
  },
};

export default function CrearUsuarioDialog() {
  const { isAuthenticated, iniciarSesion } = useContext(WUsuarioContext);
  const [error, setError] = useState(null);

  //Dialogo
  const [open, setOpen] = useState(false);
  const handleClickOpen = () => {
    setOpen(true);
  };
  const handleClose = () => {
    setOpen(false);
  };

  //Usuario
  const { addUsuario } = useContext(WUsuarioContext);
  const [usuario, setUsuario] = useState(modeloUsuario);

  //Checkbox
  const [terminosCondiciones, setTerminosCondiciones] = useState(false);

  const handleChange = (event) => {
    setTerminosCondiciones(event.target.checked);
  };

  useEffect(() => {
    setUsuario(modeloUsuario);
  }, [open]);

  const handleChangeUser = (e) => {
    setUsuario({
      ...usuario,
      [e.target.name]: e.target.value,
    });
  };

  function validarDatosUsuario() {
    if (usuario.nombre === "")
      throw new Error("El nombre de usuario no puede estar vacio");
    if (usuario.correoElectronico === "")
      throw new Error("El correo electronico no puede estar vacio");
    if (usuario.diaNacimiento === "")
      throw new Error("El dia de nacimiento no puede estar vacio");
    if (usuario.mesNacimiento === "")
      throw new Error("El mes de nacimiento no puede estar vacio");
    if (usuario.anioNacimiento === "")
      throw new Error("El año de nacimiento no puede estar vacio");
    if (usuario.contrasenia === "")
      throw new Error("La contraseña no puede estar vacia");
    if (!(usuario.contrasenia === usuario.contraseniaConfirm))
      throw new Error("Las contraseñas no coinciden");
    if (usuario.contrasenia.length < 6)
      throw new Error("La contraseña debe tener al menos 6 caracteres");
    if (!terminosCondiciones)
      throw new Error("Debes aceptar los terminos y condiciones");
  }

  const handleSubmitForm = async (e) => {
    e.preventDefault();

    try {
      validarDatosUsuario();

      usuario.fechaNacimiento = new Date(
        usuario.anioNacimiento,
        usuario.mesNacimiento,
        usuario.diaNacimiento
      );

      await addUsuario(usuario);
      handleClose();
      await iniciarSesion(usuario);
      window.location.href = "/";
    } catch (error) {
      setError(error.message);
    }
  };
  //todo
  //- Mover tres seleccionables a otro componente
  return (
    <div>
      {!isAuthenticated && (
        <Button id="btnRegistrarse" onClick={handleClickOpen}>
          <Box sx={{ display: { xs: "flex", md: "none" } }}>
            <PersonAddAltOutlinedIcon />
          </Box>
          <Box sx={{ display: { xs: "none", md: "flex" } }}>Crear cuenta</Box>
        </Button>
      )}

      <Dialog open={open} onClose={handleClose}>
        <DialogTitle className="dialogTittle">Unirse a AbiudPad</DialogTitle>

        <DialogContent className="dialogContent">
          <DialogContentText className="dialogContentP">
            Se parte de la gran comunidad de lectores y escritores, todos
            conectados entre si para brindar poder a la historia.
          </DialogContentText>

          <div className="divInfo">
            <h3 className="h3Form">Nombre usuario</h3>
            <BootstrapTooltip
              placement="top"
              title="No tienes que usar tu nombre real. Puedes escoger cualquier otro nombre para proteger tu privacidad."
            >
              <InfoSharpIcon />
            </BootstrapTooltip>
          </div>
          <TextField
            name="nombre"
            type="text"
            fullWidth
            value={usuario.nombre}
            onChange={(e) => handleChangeUser(e)}
            size="small"
          />

          <h3 className="h3Form">Correo electronico</h3>
          <TextField
            name="correoElectronico"
            type="email"
            fullWidth
            value={usuario.correoElectronico}
            onChange={(e) => handleChangeUser(e)}
            size="small"
          />

          <h3 className="h3Form">Contraseña</h3>
          <TextField
            name="contrasenia"
            type="password"
            fullWidth
            value={usuario.contrasenia}
            onChange={(e) => handleChangeUser(e)}
            size="small"
          />

          <h3 className="h3Form">Confirmar contraseña</h3>
          <TextField
            name="contraseniaConfirm"
            type="password"
            fullWidth
            value={usuario.contraseniaConfirm}
            onChange={(e) => handleChangeUser(e)}
            size="small"
          />

          <div className="divInfo">
            <h3 className="h3Form">Fecha cumpleaños</h3>
            <BootstrapTooltip
              placement="top"
              title="Necesitas colocar la fecha en que naciste. Esta informacion solo estara visible para ti y para el soporte de AbiudPad."
            >
              <InfoSharpIcon />
            </BootstrapTooltip>
          </div>

          <div className="divInfo">
            <FormControl
              sx={{ m: 1, width: "calc(100% / 3 - 3px)" }}
              size="small"
            >
              <InputLabel id="lblDia">Día</InputLabel>
              <Select
                labelId="lblDia"
                name="diaNacimiento"
                value={usuario.diaNacimiento}
                onChange={(e) => handleChangeUser(e)}
                label="Día"
                MenuProps={MenuProps}
              >
                <MenuItem disabled value={0}>
                  <em>Día</em>
                </MenuItem>
                {dias.map((dia) => (
                  <MenuItem value={dia} key={dia}>
                    {dia}
                  </MenuItem>
                ))}
              </Select>
            </FormControl>
            <FormControl
              sx={{ m: 1, width: "calc(100% / 3 - 3px)" }}
              size="small"
            >
              <InputLabel id="lblMes">Mes</InputLabel>
              <Select
                labelId="lblMes"
                name="mesNacimiento"
                label="Mes"
                value={usuario.mesNacimiento}
                onChange={(e) => handleChangeUser(e)}
                MenuProps={MenuProps}
              >
                <MenuItem disabled value={0}>
                  <em>Mes</em>
                </MenuItem>
                {meses.map((mes) => (
                  <MenuItem value={mes[1]} key={mes[1]}>
                    {mes[0]}
                  </MenuItem>
                ))}
              </Select>
            </FormControl>
            <FormControl
              sx={{ m: 1, width: "calc(100% / 3 + 6px)" }}
              size="small"
            >
              <InputLabel id="lblAnio">Año</InputLabel>
              <Select
                labelId="lblAnio"
                name="anioNacimiento"
                label="Año"
                value={usuario.anioNacimiento}
                onChange={(e) => handleChangeUser(e)}
                MenuProps={MenuProps}
              >
                <MenuItem disabled value={0}>
                  <em>Año</em>
                </MenuItem>
                {anios.map((anio) => (
                  <MenuItem value={anio} key={anio}>
                    {anio}
                  </MenuItem>
                ))}
              </Select>
            </FormControl>
          </div>

          <FormControl>
            <h3 className="h3Form">Tipo usuario</h3>
            <RadioGroup
              row
              aria-labelledby="lblTU"
              name="tipoUsuario"
              value={usuario.tipoUsuario}
              onChange={(e) => handleChangeUser(e)}
            >
              <FormControlLabel value={ROLES.reader} control={<Radio />} label="Lector" />
              <FormControlLabel value={ROLES.writer} control={<Radio />} label="Autor" />
            </RadioGroup>
          </FormControl>

          <FormGroup>
            <FormControlLabel
              control={
                <Checkbox
                  size="small"
                  checked={terminosCondiciones}
                  onChange={handleChange}
                />
              }
              label={
                <Typography sx={{ fontSize: 12 }} color="textSecondary">
                  He leído y acepto los terminos de servicio y politica de
                  privacidad de AbiudPad
                </Typography>
              }
            />
          </FormGroup>
        </DialogContent>

        <DialogActions>
          <Button onClick={handleClose}>Cancelar</Button>
          <Button onClick={handleSubmitForm}>Unirse con nuevo correo</Button>
        </DialogActions>

        <ErrorAlert message={error} />
      </Dialog>
    </div>
  );
}
