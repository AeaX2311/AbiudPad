import { IconButton, Typography } from "@mui/material";
import NavigateNextOutlinedIcon from "@mui/icons-material/NavigateNextOutlined";

export default function LabelIconButton(props) {
  return (
    <IconButton className="btnExpanded">
      <props.icon />
      <Typography
        variant="subtitle1"
        sx={{ color: "black", paddingLeft: "7px", fontWeight: "bold" }}
      >
        {props.text}
      </Typography>
      <NavigateNextOutlinedIcon />
    </IconButton>
  );
}
