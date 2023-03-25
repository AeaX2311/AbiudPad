import * as React from 'react';
import { styled } from '@mui/material/styles';
import Box from '@mui/material/Box';
import ButtonBase from '@mui/material/ButtonBase';
import Typography from '@mui/material/Typography';
import AddPhotoAlternateIcon from '@mui/icons-material/AddPhotoAlternate';
import { Button } from '@mui/material';

const image = {
    //url: '/resources/Amelia.jpg',
    url: null
}


const ImageButton = styled( ButtonBase )( ( { theme } ) => ( {
    position: 'relative',
    height: 400,
    [ theme.breakpoints.down( 'sm' ) ]: {
        width: 256, // Overrides inline-style
        height: 400,
    },
    '&:hover, &.Mui-focusVisible': {
        zIndex: 1,
        '& .MuiImageBackdrop-root': {
            opacity: 0.15,
        },
        '& .MuiImageMarked-root': {
            opacity: 0,
        },
    },
} ) );

const UploadedBackgroundImage = styled( 'span' )( {
    position: 'absolute',
    left: 0,
    right: 0,
    top: 0,
    bottom: 0,
    backgroundSize: 'cover',
    backgroundPosition: 'center 40%',
} );

const Image = styled( 'span' )( ( { theme } ) => ( {
    position: 'absolute',
    left: 0,
    right: 0,
    top: 0,
    bottom: 0,
    display: 'flex',
    alignItems: 'center',
    justifyContent: 'center',
    color: theme.palette.common.white,
} ) );

const UnuploadedBackground = styled( 'span' )( ( { theme } ) => ( {
    position: 'absolute',
    left: 0,
    right: 0,
    top: 0,
    bottom: 0,
    backgroundColor: theme.palette.common.black,
    opacity: 0.1,
    transition: theme.transitions.create( 'opacity' ),
} ) );


function ImageUpload() {
    return (
        <Box sx={ { display: 'flex', flexWrap: 'wrap', width: 244, height:400 } }>
            <Button key={ image.title } style={ { width: "100%" } } component="label">
                <UploadedBackgroundImage style={ { backgroundImage: `url(${ image.url })` } } />
                <UnuploadedBackground className="MuiImageBackdrop-root" />
                <Image>{
                    image.url == null &&
                    <div style={ { textAlign: "center" } }><AddPhotoAlternateIcon sx={ { color: "#6f6f6f", fontSize: 70 } } />
                    <Typography variant="subtitle1" color="#6f6f6f">Agregar portada</Typography></div>
                }</Image>
                <input type="file" hidden/>
            </Button>
        </Box>
    );
}

export default ImageUpload;


