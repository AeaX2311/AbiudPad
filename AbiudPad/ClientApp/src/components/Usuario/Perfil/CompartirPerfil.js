import { IconButton, Typography } from "@mui/material";
import FacebookOutlinedIcon from "@mui/icons-material/FacebookOutlined";
import TwitterIcon from "@mui/icons-material/Twitter";
import PinterestIcon from "@mui/icons-material/Pinterest";
import EmailIcon from "@mui/icons-material/Email";

export default function CompartirPerfil({ horizontalmente }) {
  return (
    <div
      style={{
        display: "flex",
        flexDirection: horizontalmente ? "row" : "column",
      }}
    >
      <IconButton className="btnJustIcon" aria-label="facebook">
        <FacebookOutlinedIcon
          style={{ width: "100%", height: "100%", color: "#3b5998" }}
        />
      </IconButton>
      <IconButton className="btnJustIcon" aria-label="twitter">
        <TwitterIcon
          style={{ width: "100%", height: "100%", color: "#55acee" }}
        />
      </IconButton>
      <IconButton className="btnJustIcon" aria-label="pinterest">
        <PinterestIcon
          style={{ width: "100%", height: "100%", color: "#bd081c" }}
        />
      </IconButton>
      <IconButton
        className="btnJustIcon"
        aria-label="tumblr"
        sx={{ backgroundColor: "#35465c" }}
      >
        <Typography color="white">T</Typography>
      </IconButton>
      <IconButton className="btnJustIcon" aria-label="mail">
        <EmailIcon
          style={{ width: "100%", height: "100%", color: "#b333a8" }}
        />
      </IconButton>
    </div>
  );
}
