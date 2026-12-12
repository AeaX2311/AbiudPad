import { Stack } from "@mui/material";
import Typography from "@mui/material/Typography";
import StarIcon from "@mui/icons-material/Star";
import RemoveRedEyeIcon from "@mui/icons-material/RemoveRedEye";
import AccessTimeIcon from "@mui/icons-material/AccessTime";

/** Rating, estimated reading hours and views. */
export default function BookStats({ book }) {
  const stats = [
    [StarIcon, book.rating, "Calificación"],
    [AccessTimeIcon, `${book.estimatedReadingHours}hrs`, "Tiempo de lectura"],
    [RemoveRedEyeIcon, book.views, "Vistas"],
  ];

  return (
    <Stack
      direction="row"
      spacing={1}
      sx={{ height: 25, alignItems: "center" }}
    >
      {stats.map(([Icon, value, label]) => (
        <Stack key={label} direction="row" spacing={1} alignItems="center">
          <Icon fontSize="small" titleAccess={label} />
          <Typography
            variant="subtitle1"
            color="text.secondary"
            component="div"
          >
            {value}
          </Typography>
        </Stack>
      ))}
    </Stack>
  );
}
