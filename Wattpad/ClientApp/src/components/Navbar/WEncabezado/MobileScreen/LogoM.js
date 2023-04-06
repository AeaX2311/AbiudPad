import Box from "@mui/material/Box";
import Button from "@mui/material/Button";
import { Link as LinkR } from "react-router-dom";

export default function LogoM() {
  return (
    <Box sx={{ flexGrow: 1, display: { xs: "flex", md: "none" } }}>
      <LinkR to="/">
        <Button
          variant="text"
          size="small"
          style={{ display: "flex", flexDirection: "column" }}
        >
          <img src="/resources/FullLogo.png" width="150" alt="folder" />
        </Button>
      </LinkR>
    </Box>
  );
}
