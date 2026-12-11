import HomeOutlinedIcon from '@mui/icons-material/HomeOutlined';
import Button from "@mui/material/Button";
import { Link as LinkR } from "react-router-dom";

export default function LogoM() {
  return (
    <LinkR to="/">
      <Button
        variant="text"
        size="small"
        style={{ display: "flex", flexDirection: "column" }}
      >
        <HomeOutlinedIcon />
      </Button>
    </LinkR>
  );
}
