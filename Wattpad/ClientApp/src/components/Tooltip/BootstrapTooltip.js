import Tooltip, { tooltipClasses } from '@mui/material/Tooltip';
import { styled } from '@mui/material/styles';

const BootstrapTooltip = styled( ( { className, ...props } ) => (
    <Tooltip { ...props } arrow classes={ { popper: className } } />
) )
( () => ( {
    [ `& .${ tooltipClasses.arrow }` ]: {
        color: '#383838',
    }, [ `& .${ tooltipClasses.tooltip }` ]: {
        backgroundColor: '#383838',
        maxWidth: 200,
        height: 'auto',
        textAlign: 'center',
        fontSize: 13,
    },
} ) );


export default BootstrapTooltip;