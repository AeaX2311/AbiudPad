import { useState, useContext, useEffect } from 'react'; 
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
import { WUsuarioContext } from '../../context/WUsuarioContext';
import Link from '@mui/material/Link';
import './Usuario.css'

const modeloUsuario = {
    idUsuario: null,
    nombre: "",
    correoElectronico: "",
    diaNacimiento: "",
    mesNacimiento: "",
    anioNacimiento: "",
    contrasenia: "",
    contraseniaConfirm: "",
    fechaNacimiento: ""
}

const MenuProps = {
    PaperProps: {
        style: {
            maxHeight: 400
        },
    },
};

export default function CrearUsuarioDialog() {
    //Dialogo
    const [ open, setOpen ] = useState( false );
    const handleClickOpen = () => { setOpen( true ); };
    const handleClose = () => { setOpen( false ); };    

    //Usuario
    const { addUsuario } = useContext( WUsuarioContext );
    const [ usuario, setUsuario ] = useState( modeloUsuario );

    useEffect( () => {
        setUsuario( modeloUsuario );
    }, [ open ] );

    const handleChangeUser = ( e ) => {
        setUsuario( {
            ...usuario,
            [ e.target.name ]: e.target.value
        } )
    }

    const handleSubmitForm = ( e ) => {
        e.preventDefault();

        if ( !usuario.contrasenia === usuario.contraseniaConfirm ) {
            return;
        }

        try {
            usuario.fechaNacimiento = new Date( usuario.anioNacimiento, usuario.mesNacimiento, usuario.diaNacimiento );

            //TODO
            //Validar que no exista un usuario con el mismo nombre o mismo correo

            addUsuario( usuario );
        } catch {
            console.log("No se pudo agregar el usuario.")
        }

        handleClose();

        //Navegar a la pagina de inicio

        

    }
    //todo
    //- Mover tres seleccionables a otro componente
    return (
        <div>
            <Link underline="none" onClick={ handleClickOpen } className="btnLinkEncabezado">
                Crear cuenta
            </Link>
            <Dialog open={ open } onClose={ handleClose }>
                <DialogTitle className="dialogTittle">Unirse a Wattpad</DialogTitle>

                <DialogContent className="dialogContent">
                    <DialogContentText className="dialogContentP">Se parte de la gran comunidad de lectores y escritores, todos conectados entre si para brindar poder a la historia.</DialogContentText>

                    <div className="divInfo">
                        <h3 className="h3Form">Nombre usuario</h3>
                        <BootstrapTooltip placement="top" title="No tienes que usar tu nombre real. Puedes escoger cualquier otro nombre para proteger tu privacidad.">
                            <InfoSharpIcon />
                        </BootstrapTooltip >
                    </div>
                    <TextField
                        name="nombre"
                        type="text"
                        helperText="No puede estar vacio."
                        fullWidth
                        value={ usuario.nombre }
                        onChange={ ( e ) => handleChangeUser( e ) }
                        size="small"
                    />

                    <h3 className="h3Form">Correo electronico</h3>
                    <TextField
                        name="correoElectronico"
                        type="email"
                        helperText="El correo no es valido."
                        fullWidth
                        value={ usuario.correoElectronico }
                        onChange={ ( e ) => handleChangeUser( e ) }
                        size="small"
                    />

                    <h3 className="h3Form">Contraseña</h3>
                    <TextField
                        name="contrasenia"
                        type="password"
                        helperText="Debe tener minimo ocho caracateres."
                        fullWidth
                        value={ usuario.contrasenia }
                        onChange={ ( e ) => handleChangeUser( e ) }
                        size="small"
                    />

                    <h3 className="h3Form">Confirmar contraseña</h3>
                    <TextField
                        name="contraseniaConfirm"
                        type="password"
                        helperText="Debe tener minimo ocho caracateres."
                        fullWidth
                        value={ usuario.contraseniaConfirm }
                        onChange={ ( e ) => handleChangeUser( e ) }
                        size="small"
                    />

                    <div className="divInfo">
                        <h3 className="h3Form">Fecha cumpleaños</h3>
                        <BootstrapTooltip placement="top" title="Necesitas colocar la fecha en que naciste. Esta informacion solo estara visible para ti y para el soporte de Wattpad.">
                            <InfoSharpIcon />
                        </BootstrapTooltip >
                    </div>
                    
                    <div className="divInfo">
                        <FormControl sx={ { m: 1, width: 'calc(100% / 3 - 3px)' } } size="small">
                            <InputLabel id="lblDia">Día</InputLabel>
                            <Select
                                labelId="lblDia"
                                name="diaNacimiento"
                                value={ usuario.diaNacimiento }
                                onChange={ e => handleChangeUser(e) }
                                label="Día"
                                MenuProps={ MenuProps }
                            >
                                <MenuItem disabled value={ 0 }><em>Día</em></MenuItem>
                                { dias.map( dia => (
                                    <MenuItem value={ dia } key={ dia }>{ dia }</MenuItem>
                                ) ) }
                            </Select>
                            </FormControl>
                        <FormControl sx={ { m: 1, width: 'calc(100% / 3 - 3px)' } } size="small">
                            <InputLabel id="lblMes">Mes</InputLabel>
                            <Select
                                labelId="lblMes"
                                name="mesNacimiento"
                                label="Mes"
                                value={ usuario.mesNacimiento }
                                onChange={ e => handleChangeUser( e ) }
                                MenuProps={ MenuProps }
                            >
                                <MenuItem disabled value={ 0 }><em>Mes</em></MenuItem>
                                { meses.map( mes => (
                                    <MenuItem value={ mes } key={ mes }>{ mes }</MenuItem>
                                ) ) }
                            </Select>
                            </FormControl>
                        <FormControl sx={ { m: 1, width: 'calc(100% / 3 + 6px)' } } size="small">
                            <InputLabel id="lblAnio">Año</InputLabel>
                            <Select
                                labelId="lblAnio"
                                name="anioNacimiento"
                                label="Año"
                                value={ usuario.anioNacimiento }
                                onChange={ e => handleChangeUser( e ) }
                                MenuProps={ MenuProps }
                            >
                                <MenuItem disabled value={ 0 }><em>Año</em></MenuItem>
                                { anios.map( anio => (
                                    <MenuItem value={ anio } key={ anio }>{ anio }</MenuItem>
                                ) ) }
                            </Select>
                        </FormControl>
                    </div>

                    <FormGroup>
                        <FormControlLabel
                            control={ <Checkbox size="small" /> }
                            label={ <Typography sx={ { fontSize: 12} } color="textSecondary">He leído y acepto los terminos de servicio y politica de privacidad de Wattpad</Typography> }
                        />
                    </FormGroup>

                </DialogContent>

                <DialogActions>
                    <Button onClick={ handleClose }>Cancelar</Button>
                    <Button onClick={ handleSubmitForm }>Unirse con nuevo correo</Button>
                </DialogActions>
            </Dialog>
        </div>
    );
}