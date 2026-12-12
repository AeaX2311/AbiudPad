import { IconButton, Typography } from "@mui/material";
import FacebookOutlinedIcon from "@mui/icons-material/FacebookOutlined";
import TwitterIcon from "@mui/icons-material/Twitter";
import PinterestIcon from "@mui/icons-material/Pinterest";
import EmailIcon from "@mui/icons-material/Email";

const iconStyle = (color) => ({ width: "100%", height: "100%", color });

export default function ShareButtons({ horizontal }) {
  return (
    <div
      style={{ display: "flex", flexDirection: horizontal ? "row" : "column" }}
    >
      <IconButton className="iconOnlyButton" aria-label="facebook">
        <FacebookOutlinedIcon style={iconStyle("#3b5998")} />
      </IconButton>
      <IconButton className="iconOnlyButton" aria-label="twitter">
        <TwitterIcon style={iconStyle("#55acee")} />
      </IconButton>
      <IconButton className="iconOnlyButton" aria-label="pinterest">
        <PinterestIcon style={iconStyle("#bd081c")} />
      </IconButton>
      <IconButton
        className="iconOnlyButton"
        aria-label="tumblr"
        sx={{ backgroundColor: "#35465c" }}
      >
        <Typography color="white">T</Typography>
      </IconButton>
      <IconButton className="iconOnlyButton" aria-label="mail">
        <EmailIcon style={iconStyle("#b333a8")} />
      </IconButton>
    </div>
  );
}
