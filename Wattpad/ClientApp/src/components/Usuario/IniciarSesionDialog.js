import { useState } from 'react';
import Button from '@mui/material/Button';
import TextField from '@mui/material/TextField';
import Dialog from '@mui/material/Dialog';
import DialogActions from '@mui/material/DialogActions';
import DialogContent from '@mui/material/DialogContent';
import DialogContentText from '@mui/material/DialogContentText';
import DialogTitle from '@mui/material/DialogTitle';
import InfoSharpIcon from '@mui/icons-material/InfoSharp';
import BootstrapTooltip from '../Tooltip/BootstrapTooltip';
import MenuItem from '@mui/material/MenuItem';
import FormControl from '@mui/material/FormControl';
import Select from '@mui/material/Select';
import InputLabel from '@mui/material/InputLabel';
import FormGroup from '@mui/material/FormGroup';
import FormControlLabel from '@mui/material/FormControlLabel';
import Typography from '@mui/material/Typography';
import Checkbox from '@mui/material/Checkbox';
import { dias, meses, anios } from './FechasData';
import Link from '@mui/material/Link';
import './Usuario.css'

const modeloUsuario = {
    nombreOCorreo: "",
    contrasenia: ""
}

function IniciarSesionDialog() {
    //Dialogo
    const [ open, setOpen ] = useState( false );
    const handleClickOpen = () => { setOpen( true ); };
    const handleClose = () => { setOpen( false ); };

    //Usuario

    const [ usuario, setUsuario ] = useState( modeloUsuario );
    const handleChangeUser = ( e ) => {
        setUsuario( {
            ...usuario,
            [ e.target.name ]: e.target.value
        } )
        console.log( usuario )
    }

    const handleSubmitForm = ( e ) => {
        e.preventDefault();
    }



    return (
        <div>
            <Button variant="outlined" onClick={ handleClickOpen }>
                Crear cuenta
            </Button>
            <Dialog open={ open } onClose={ handleClose }>
                <DialogTitle className="dialogTittle">Iniciar sesion en Wattpad</DialogTitle>

                <DialogContent className="dialogContent">
                    <h3 className="h3Form">Nombre usuario o correo</h3>
                    <TextField
                        name="nombreOCorreo"
                        type="text"
                        helperText="No puede estar vacio."
                        sx={ { width: '100%' } }
                        value={ usuario.nombreOCorreo }
                        onChange={ ( e ) => handleChangeUser( e ) }
                        size="small"
                    />

                    <h3 className="h3Form">Contraseña</h3>
                    <TextField
                        name="contrasenia"
                        type="password"
                        helperText="Debe tener minimo ocho caracateres."
                        sx={ { width: '100%' } }
                        value={ usuario.contrasenia }
                        onChange={ ( e ) => handleChangeUser( e ) }
                        size="small"
                    />
                </DialogContent>

                <DialogActions>
                    <Button onClick={ handleClose }>Iniciar sesión</Button>
                    <Link to="/recuperar-contrasenia" className="link">¿Olvidaste tu contraseña?</Link>
                    <div className="divInfo">
                        <Typography variant="body2" color="text.secondary" align="center">¿No tienes una cuenta?</Typography>
                        <Link to="/crear-cuenta" className="link">Crear cuenta</Link>
                    </div>
                </DialogActions>
            </Dialog>
        </div>
    );
}

export default IniciarSesionDialog;