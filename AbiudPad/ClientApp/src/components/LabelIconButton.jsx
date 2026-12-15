import { IconButton, Typography } from "@mui/material";
import NavigateNextOutlinedIcon from "@mui/icons-material/NavigateNextOutlined";

export default function LabelIconButton({ text, icon: Icon, onClick }) {
  return (
    <IconButton className="expandedButton" onClick={onClick}>
      <Icon />
      <Typography
        variant="subtitle1"
        component="span"
        sx={{ color: "black", paddingLeft: "7px", fontWeight: "bold" }}
      >
        {text}
      </Typography>
      <NavigateNextOutlinedIcon />
    </IconButton>
  );
}
