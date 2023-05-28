import "../NavBar.css";
import AppBar from "@mui/material/AppBar";
import HeaderM from "./MobileScreen/HeaderM";
import HeaderFS from "./FullScreen/HeaderFS";

export default function WEncabezadoNavbar() {
  return (
    <AppBar position="sticky">
      <div className="myNavbar">
        <HeaderFS />
        <HeaderM />
      </div>
    </AppBar>
  );
}
