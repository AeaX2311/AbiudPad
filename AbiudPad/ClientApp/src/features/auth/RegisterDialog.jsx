import { useState } from "react";
import { useNavigate } from "react-router-dom";
import Button from "@mui/material/Button";
import TextField from "@mui/material/TextField";
import Dialog from "@mui/material/Dialog";
import DialogActions from "@mui/material/DialogActions";
import DialogContent from "@mui/material/DialogContent";
import DialogContentText from "@mui/material/DialogContentText";
import DialogTitle from "@mui/material/DialogTitle";
import InfoSharpIcon from "@mui/icons-material/InfoSharp";
import MenuItem from "@mui/material/MenuItem";
import FormControl from "@mui/material/FormControl";
import Select from "@mui/material/Select";
import InputLabel from "@mui/material/InputLabel";
import FormGroup from "@mui/material/FormGroup";
import FormControlLabel from "@mui/material/FormControlLabel";
import Typography from "@mui/material/Typography";
import Checkbox from "@mui/material/Checkbox";
import { RadioGroup, Radio } from "@mui/material";
import Alert from "../../components/Alert";
import DarkTooltip from "../../components/DarkTooltip";
import { errorMessage } from "../../services";
import { useAuth } from "./AuthContext";
import { ROLES } from "./constants";
import { days, months, years } from "./birthDateOptions";

const emptyForm = {
  name: "",
  email: "",
  password: "",
  passwordConfirm: "",
  day: "",
  month: "",
  year: "",
  role: ROLES.reader,
  acceptedTerms: false,
};

const selectMenuProps = { PaperProps: { style: { maxHeight: 400 } } };

export default function RegisterDialog({ open, onClose }) {
  // The form unmounts with the dialog, so it starts empty every time.
  return (
    <Dialog open={open} onClose={onClose}>
      <RegisterForm onClose={onClose} />
    </Dialog>
  );
}

function validate(form) {
  const errors = {};
  if (!form.name.trim())
    errors.name = "El nombre de usuario no puede estar vacio";
  if (!form.email.trim())
    errors.email = "El correo electronico no puede estar vacio";
  else if (!/^\S+@\S+\.\S+$/.test(form.email.trim()))
    errors.email = "El correo electronico no es valido";
  if (form.day === "")
    errors.birthDate = "El dia de nacimiento no puede estar vacio";
  else if (form.month === "")
    errors.birthDate = "El mes de nacimiento no puede estar vacio";
  else if (form.year === "")
    errors.birthDate = "El año de nacimiento no puede estar vacio";
  if (!form.password) errors.password = "La contraseña no puede estar vacia";
  else if (form.password.length < 6)
    errors.password = "La contraseña debe tener al menos 6 caracteres";
  if (form.password !== form.passwordConfirm)
    errors.passwordConfirm = "Las contraseñas no coinciden";
  if (!form.acceptedTerms)
    errors.acceptedTerms = "Debes aceptar los terminos y condiciones";
  return errors;
}

/** "yyyy-MM-dd" (the API takes a date without time zone); Feb 30 rolls over to March like Date does. */
function toDateOnly(year, month, day) {
  const date = new Date(year, month, day);
  return [
    date.getFullYear(),
    String(date.getMonth() + 1).padStart(2, "0"),
    String(date.getDate()).padStart(2, "0"),
  ].join("-");
}

function RegisterForm({ onClose }) {
  const { register } = useAuth();
  const navigate = useNavigate();
  const [form, setForm] = useState(emptyForm);
  const [errors, setErrors] = useState({});
  const [error, setError] = useState(null);
  const [pending, setPending] = useState(false);

  const handleChange = (e) => {
    const { name, value, type, checked } = e.target;
    setForm({ ...form, [name]: type === "checkbox" ? checked : value });
  };

  async function handleSubmit(e) {
    e.preventDefault();
    const found = validate(form);
    setErrors(found);
    if (Object.keys(found).length > 0) return;

    setPending(true);
    setError(null);
    try {
      await register({
        name: form.name.trim(),
        email: form.email.trim(),
        birthDate: toDateOnly(form.year, form.month, form.day),
        password: form.password,
        role: form.role,
      });
      onClose();
      navigate("/");
    } catch (err) {
      setError(
        err.status === 409
          ? "Ya existe una cuenta con ese correo electronico."
          : errorMessage(
              err,
              "No se pudo crear la cuenta. Inténtalo de nuevo.",
            ),
      );
      setPending(false);
    }
  }

  const dateSelects = [
    ["day", "Día", days.map((d) => [d, d])],
    ["month", "Mes", months.map(([label, index]) => [index, label])],
    ["year", "Año", years.map((y) => [y, y])],
  ];

  return (
    <form onSubmit={handleSubmit} noValidate>
      <DialogTitle className="dialogTitle">Unirse a AbiudPad</DialogTitle>

      <DialogContent className="dialogContent">
        <DialogContentText className="dialogText">
          Se parte de la gran comunidad de lectores y escritores, todos
          conectados entre si para brindar poder a la historia.
        </DialogContentText>

        <div className="infoRow">
          <label className="formLabel" htmlFor="register-name">
            Nombre usuario
          </label>
          <DarkTooltip
            placement="top"
            title="No tienes que usar tu nombre real. Puedes escoger cualquier otro nombre para proteger tu privacidad."
          >
            <InfoSharpIcon />
          </DarkTooltip>
        </div>
        <TextField
          id="register-name"
          name="name"
          autoComplete="username"
          fullWidth
          value={form.name}
          onChange={handleChange}
          error={Boolean(errors.name)}
          helperText={errors.name}
          size="small"
        />

        <label className="formLabel" htmlFor="register-email">
          Correo electronico
        </label>
        <TextField
          id="register-email"
          name="email"
          type="email"
          autoComplete="email"
          fullWidth
          value={form.email}
          onChange={handleChange}
          error={Boolean(errors.email)}
          helperText={errors.email}
          size="small"
        />

        <label className="formLabel" htmlFor="register-password">
          Contraseña
        </label>
        <TextField
          id="register-password"
          name="password"
          type="password"
          autoComplete="new-password"
          fullWidth
          value={form.password}
          onChange={handleChange}
          error={Boolean(errors.password)}
          helperText={errors.password}
          size="small"
        />

        <label className="formLabel" htmlFor="register-password-confirm">
          Confirmar contraseña
        </label>
        <TextField
          id="register-password-confirm"
          name="passwordConfirm"
          type="password"
          autoComplete="new-password"
          fullWidth
          value={form.passwordConfirm}
          onChange={handleChange}
          error={Boolean(errors.passwordConfirm)}
          helperText={errors.passwordConfirm}
          size="small"
        />

        <div className="infoRow">
          <p className="formLabel" id="register-birth-date">
            Fecha cumpleaños
          </p>
          <DarkTooltip
            placement="top"
            title="Necesitas colocar la fecha en que naciste. Esta informacion solo estara visible para ti y para el soporte de AbiudPad."
          >
            <InfoSharpIcon />
          </DarkTooltip>
        </div>

        <div
          className="infoRow"
          role="group"
          aria-labelledby="register-birth-date"
        >
          {dateSelects.map(([name, label, options], index) => (
            <FormControl
              key={name}
              sx={{
                m: 1,
                width:
                  index === 2 ? "calc(100% / 3 + 6px)" : "calc(100% / 3 - 3px)",
              }}
              size="small"
              error={Boolean(errors.birthDate) && form[name] === ""}
            >
              <InputLabel id={`register-${name}-label`}>{label}</InputLabel>
              <Select
                labelId={`register-${name}-label`}
                name={name}
                label={label}
                value={form[name]}
                onChange={handleChange}
                MenuProps={selectMenuProps}
              >
                {options.map(([value, text]) => (
                  <MenuItem value={value} key={value}>
                    {text}
                  </MenuItem>
                ))}
              </Select>
            </FormControl>
          ))}
        </div>
        {errors.birthDate && <p className="fieldError">{errors.birthDate}</p>}

        <FormControl>
          <p className="formLabel" id="register-role">
            Tipo usuario
          </p>
          <RadioGroup
            row
            aria-labelledby="register-role"
            name="role"
            value={form.role}
            onChange={handleChange}
          >
            <FormControlLabel
              value={ROLES.reader}
              control={<Radio />}
              label="Lector"
            />
            <FormControlLabel
              value={ROLES.writer}
              control={<Radio />}
              label="Autor"
            />
          </RadioGroup>
        </FormControl>

        <FormGroup>
          <FormControlLabel
            control={
              <Checkbox
                size="small"
                name="acceptedTerms"
                checked={form.acceptedTerms}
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
        {errors.acceptedTerms && (
          <p className="fieldError">{errors.acceptedTerms}</p>
        )}
      </DialogContent>

      <DialogActions>
        <Button onClick={onClose}>Cancelar</Button>
        <Button type="submit" disabled={pending}>
          Unirse con nuevo correo
        </Button>
      </DialogActions>

      <Alert message={error} />
    </form>
  );
}
