import { useContext, useState } from 'react';
import { useTheme } from '@mui/material/styles';
import Box from '@mui/material/Box';
import OutlinedInput from '@mui/material/OutlinedInput';
import InputLabel from '@mui/material/InputLabel';
import MenuItem from '@mui/material/MenuItem';
import FormControl from '@mui/material/FormControl';
import Select from '@mui/material/Select';
import Chip from '@mui/material/Chip';
import { WCategoriaContext } from '../../context/WCategoriaContext';

const MenuProps = {
    PaperProps: {
        style: {
            maxHeight: 48 * 4.5 + 8,
            width: 250,
        },
    },
};

function CategoriasMultipleSelect() {
    const { categorias } = useContext( WCategoriaContext );
    const categoriasList = categorias.map(categoria => categoria.nombre);
    const [ personName, setPersonName ] = useState( [] );

    const handleChange = ( event ) => {
        const {
            target: { value },
        } = event;
        setPersonName(
            typeof value === 'string' ? value.split( ',' ) : value,
        );
    };

    return (
        <div>
            <FormControl sx={ { m: 1, width: "100%" } }>
                <Select
                    id="multipleCategorias"
                    multiple
                    value={ personName }
                    onChange={ handleChange }
                    renderValue={ ( selected ) => (
                        <Box sx={ { display: 'flex', flexWrap: 'wrap', gap: 0.5 } }>
                            { selected.map( ( value ) => (
                                <Chip key={ value } label={ value } />
                            ) ) }
                        </Box>
                    ) }
                    MenuProps={ MenuProps }
                    size="small"
                >
                    { categoriasList.map( ( categoriaE ) => (
                        <MenuItem key={ categoriaE } value={ categoriaE }> { categoriaE } </MenuItem>
                    ) ) }
                </Select>
            </FormControl>
        </div>
    );
}

export default CategoriasMultipleSelect;