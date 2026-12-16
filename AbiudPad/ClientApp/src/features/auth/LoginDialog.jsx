import { useState } from "react";
import { useNavigate } from "react-router-dom";
import Button from "@mui/material/Button";
import TextField from "@mui/material/TextField";
import Dialog from "@mui/material/Dialog";
import DialogActions from "@mui/material/DialogActions";
import DialogContent from "@mui/material/DialogContent";
import DialogTitle from "@mui/material/DialogTitle";
import Typography from "@mui/material/Typography";
import Grid from "@mui/material/Grid";
import Alert from "../../components/Alert";
import { demo } from "../../services";
import { useAuth } from "./AuthContext";
import { AuthDialogButton } from "./AuthDialogs";
import { useNotAvailable } from "../../components/DemoNotice/DemoNotice";

export default function LoginDialog({ open, onClose }) {
  // The form unmounts with the dialog, so it starts empty every time.
  return (
    <Dialog open={open} onClose={onClose}>
      <LoginForm onClose={onClose} />
    </Dialog>
  );
}

function validate({ email, password }) {
  const errors = {};
  if (!email.trim())
    errors.email = "El correo electronico no puede estar vacio";
  if (!password) errors.password = "La contraseña no puede estar vacia";
  return errors;
}

function LoginForm({ onClose }) {
  const { login } = useAuth();
  const navigate = useNavigate();
  const notAvailable = useNotAvailable();
  const [form, setForm] = useState({ email: "", password: "" });
  const [errors, setErrors] = useState({});
  const [error, setError] = useState(null);
  const [pending, setPending] = useState(false);

  const handleChange = (e) =>
    setForm({ ...form, [e.target.name]: e.target.value });

  async function handleSubmit(e) {
    e.preventDefault();
    const found = validate(form);
    setErrors(found);
    if (Object.keys(found).length > 0) return;

    setPending(true);
    setError(null);
    try {
      await login(form.email.trim(), form.password);
      onClose();
      navigate("/");
    } catch (err) {
      setError(
        err.status === 401
          ? `Lo sentimos, no podemos encontrar una cuenta para el usuario: ${form.email}.`
          : "No se pudo iniciar sesión. Inténtalo de nuevo.",
      );
      setPending(false);
    }
  }

  return (
    <form onSubmit={handleSubmit} noValidate>
      <DialogTitle className="dialogTitle">
        Iniciar sesión en AbiudPad
      </DialogTitle>

      <DialogContent className="dialogContent">
        <label className="formLabel" htmlFor="login-email">
          Correo electronico
        </label>
        <TextField
          id="login-email"
          name="email"
          type="email"
          autoComplete="email"
          sx={{ width: "100%" }}
          value={form.email}
          onChange={handleChange}
          error={Boolean(errors.email)}
          helperText={errors.email}
          size="small"
        />

        <label className="formLabel" htmlFor="login-password">
          Contraseña
        </label>
        <TextField
          id="login-password"
          name="password"
          type="password"
          autoComplete="current-password"
          sx={{ width: "100%" }}
          value={form.password}
          onChange={handleChange}
          error={Boolean(errors.password)}
          helperText={errors.password}
          size="small"
        />

        {demo && (
          // Demo only: fills the form but does not submit, so the normal login flow still runs.
          <Grid container spacing={1} columns={{ xs: 2 }} sx={{ mt: 1 }}>
            {[
              ["reader", "Iniciar sesión como lector"],
              ["writer", "Iniciar sesión como escritor"],
            ].map(([role, label]) => (
              <Grid item xs={2} sm={1} key={role}>
                <Button
                  variant="outlined"
                  size="small"
                  sx={{ width: "100%" }}
                  onClick={() => {
                    setForm(demo.credentials[role]);
                    setErrors({});
                  }}
                >
                  {label}
                </Button>
              </Grid>
            ))}
          </Grid>
        )}
      </DialogContent>

      <DialogActions>
        <Grid container spacing={1} columns={{ xs: 2 }}>
          <Grid item xs={2}>
            <Button
              type="submit"
              disabled={pending}
              sx={{ width: "100%" }}
              className="btnPrimary"
              size="small"
            >
              Iniciar sesión
            </Button>
          </Grid>
          <Grid item xs={2}>
            <Button
              // Closes the login dialog first: its focus trap would fight the demo dialog's "Más información".
              onClick={(event) => {
                onClose();
                notAvailable(event);
              }}
              sx={{ width: "100%" }}
              className="smallLinkButton"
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
            <AuthDialogButton dialog="register" />
          </Grid>
        </Grid>
      </DialogActions>

      <Alert message={error} />
    </form>
  );
}
