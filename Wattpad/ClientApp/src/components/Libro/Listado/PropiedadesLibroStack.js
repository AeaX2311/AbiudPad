import { Stack } from "@mui/material";
import Typography from "@mui/material/Typography";
import StarIcon from "@mui/icons-material/Star";
import RemoveRedEyeIcon from "@mui/icons-material/RemoveRedEye";
import AccessTimeIcon from "@mui/icons-material/AccessTime";

export default function PropiedadesLibroStack({ libro }) {
  return (
    <Stack
      direction="row"
      spacing={1}
      sx={{ height: 25, alignItems: "center" }}
    >
      <StarIcon fontSize="small" />
      <Typography variant="subtitle1" color="text.secondary" component="div">
        {libro.estrellas}K
      </Typography>
      <AccessTimeIcon fontSize="small" />
      <Typography variant="subtitle1" color="text.secondary" component="div">
        {libro.horasLecturaEstimadas}hrs
      </Typography>
      <RemoveRedEyeIcon fontSize="small" />
      <Typography variant="subtitle1" color="text.secondary" component="div">
        {libro.vistas}
      </Typography>
    </Stack>
  );
}
