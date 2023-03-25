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
import { WUsuarioContext } from '../../context/WUsuarioContext';
import Link from '@mui/material/Link';
import TextareaAutosize from '@mui/base/TextareaAutosize';
import Grid from '@mui/material/Grid';
import Item from '@mui/material/Grid';
import './Libro.css'
import '../Usuario/Usuario.css'
import ImageUpload from '../Image/ImageUpload';
import CategoriasMultipleSelect from '../Categoria/MultipleSelect';

const modeloLibro = {
    nombre: '',
    portadaNombreImagen: '',
    descripcion: '',
    contenido: '',
    horasLecturaEstimadas: '',
    vistas: 0,
    estrellas: 0
}

function AgregarLibro() {
    const [ libro, setLibro ] = useState( modeloLibro );

    //useEffect( () => {
    //    setLibro( modeloLibro );
    //}, [])

    function handleChangeLibro(e) {
        setLibro( {
            ...libro,
            [ e.target.name ]: e.target.value
        } );
    }

    function handleSubmitForm() {
//
        ///........
        //TODO
        // - setear como autor el usuario que crea

    }

    return (
        <div id="formAgregarLibro">

            <Grid container spacing={ 1 } columns={ { xs: 1, sm: 3, md: 3 } }>
                <Grid item xs={ 1 } sm={ 1 } md={ 1 }>
                    <Item>
                        <ImageUpload/>
                    </Item>
                </Grid>
                <Grid item xs={ 1 } sm={ 2 } md={ 2 }>
                    <Item>
                        <Typography variant="h2" component="h2">Crear nuevo libro</Typography>

                        <h3 className="h3Form">Nombre libro</h3>
                        <TextField
                            name="nombre"
                            type="text"
                            fullWidth
                            value={ libro.nombre }
                            onChange={ ( e ) => handleChangeLibro( e ) }
                            placeholder="Sin titulo"
                            size="small"
                        />

                        <h3 className="h3Form">Descripción</h3>
                        <TextareaAutosize
                            name="descripcion"
                            minRows={ 5 }
                            type="text"
                            style={ { width: '100%' } }
                            placeholder="Sin descripcion"
                            value={ libro.descripcion }
                            onChange={ ( e ) => handleChangeLibro( e ) }
                            size="small"
                        />

                        <h3 className="h3Form">Categorías</h3>
                        <CategoriasMultipleSelect/>

                        <h3 className="h3Form">Contenido</h3>
                        <TextareaAutosize
                            placeholder="Preludio o introduccion al libro.."
                            minRows={ 40 }
                            style={ { width: '100%' } }
                            value={ libro.contenido }
                            onChange={ ( e ) => handleChangeLibro( e ) }
                            name="contenido"
                        />

                        <Button onClick={ handleSubmitForm }>Crear libro</Button>
                    </Item>
                </Grid>
            </Grid>            
        </div>
    );
}

export default AgregarLibro;