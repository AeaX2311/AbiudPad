import { Grid, Typography } from "@mui/material";

export default function DescripcionLibro({maxHeight, libro}) {
  return (
    <Grid>
      <Typography
        variant="body2"
        color="text.secondary"
        component="div"
        sx={{ height: maxHeight, overflow: "hidden" }}
      >
        {libro.descripcion}
      </Typography>
    </Grid>
  );
}
