import { IconButton, Typography } from "@mui/material";
import FacebookOutlinedIcon from "@mui/icons-material/FacebookOutlined";
import TwitterIcon from "@mui/icons-material/Twitter";
import PinterestIcon from "@mui/icons-material/Pinterest";
import EmailIcon from "@mui/icons-material/Email";
import { useNotAvailable } from "../../components/DemoNotice/DemoNotice";

const iconStyle = (color) => ({ width: "100%", height: "100%", color });

export default function ShareButtons({ horizontal }) {
  const notAvailable = useNotAvailable();
  return (
    <div
      style={{ display: "flex", flexDirection: horizontal ? "row" : "column" }}
    >
      <IconButton
        className="iconOnlyButton"
        aria-label="Compartir en Facebook"
        onClick={notAvailable}
      >
        <FacebookOutlinedIcon style={iconStyle("#3b5998")} />
      </IconButton>
      <IconButton
        className="iconOnlyButton"
        aria-label="Compartir en Twitter"
        onClick={notAvailable}
      >
        <TwitterIcon style={iconStyle("#55acee")} />
      </IconButton>
      <IconButton
        className="iconOnlyButton"
        aria-label="Compartir en Pinterest"
        onClick={notAvailable}
      >
        <PinterestIcon style={iconStyle("#bd081c")} />
      </IconButton>
      <IconButton
        className="iconOnlyButton"
        aria-label="Compartir en Tumblr"
        onClick={notAvailable}
        sx={{ backgroundColor: "#35465c" }}
      >
        <Typography color="white">T</Typography>
      </IconButton>
      <IconButton
        className="iconOnlyButton"
        aria-label="Compartir por correo electrónico"
        onClick={notAvailable}
      >
        <EmailIcon style={iconStyle("#b333a8")} />
      </IconButton>
    </div>
  );
}
