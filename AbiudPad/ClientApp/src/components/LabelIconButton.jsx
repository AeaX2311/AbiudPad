import { IconButton, Typography } from "@mui/material";
import NavigateNextOutlinedIcon from "@mui/icons-material/NavigateNextOutlined";

export default function LabelIconButton({ text, icon: Icon }) {
  return (
    <IconButton className="expandedButton">
      <Icon />
      <Typography
        variant="subtitle1"
        sx={{ color: "black", paddingLeft: "7px", fontWeight: "bold" }}
      >
        {text}
      </Typography>
      <NavigateNextOutlinedIcon />
    </IconButton>
  );
}
