import { useState } from "react";
import Tabs from "@mui/material/Tabs";
import Tab from "@mui/material/Tab";
import Box from "@mui/material/Box";
import TabPanel from "../../common/TabPanel";
import LecturasActuales from "./LecturasActuales";
import Archivo from "./Archivo";
import ListasDeLectura from "./ListasDeLectura";

export default function TabController() {
  const [value, setValue] = useState(0);
  const handleChange = (event, newValue) => {
    setValue(newValue);
  };

  return (
    <Box sx={{ width: "100%" }}>
      <Box sx={{ borderBottom: 1, borderColor: "#eee" }}>
        <Tabs value={value} onChange={handleChange} aria-label="Editar libro">
          <Tab label="Lecturas actuales" {...a11yProps(0)} />
          <Tab label="Archivo" {...a11yProps(1)} />
          <Tab label="Listas de lectura" {...a11yProps(2)} />
        </Tabs>
      </Box>
      <TabPanel value={value} index={0}>
        <LecturasActuales />
      </TabPanel>
      <TabPanel value={value} index={1}>
        <Archivo />
      </TabPanel>
      <TabPanel value={value} index={2}>
        <ListasDeLectura />
      </TabPanel>
    </Box>
  );
}

function a11yProps(index) {
  return {
    id: `simple-tab-${index}`,
    "aria-controls": `simple-tabpanel-${index}`,
  };
}
