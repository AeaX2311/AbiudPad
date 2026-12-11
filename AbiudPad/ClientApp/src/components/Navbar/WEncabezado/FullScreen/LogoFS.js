import Button from "@mui/material/Button";
import { Link as LinkR } from "react-router-dom";

export default function LogoFS() {
  return (
    <LinkR to="/">
      <Button
        variant="text"
        size="small"
        style={{ display: "flex", flexDirection: "column" }}
      >
        <img src="/resources/Logo.svg" width="150" alt="AbiudPad" />
      </Button>
    </LinkR>
  );
}
