import Box from "@mui/material/Box";
import LogoFS from "./LogoFS";
import MenuFS from "./MenuFS";
import UserFS from "./UserFS";

export default function HeaderFS() {
  return (
    <Box sx={{ display: { xs: "none", md: "flex" } }} className="headerFS">
      <div>
        <LogoFS />
        <MenuFS />
      </div>
      <UserFS />
    </Box>
  );
}
