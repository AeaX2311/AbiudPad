import { useState } from "react";
import Tabs from "@mui/material/Tabs";
import Tab from "@mui/material/Tab";
import Box from "@mui/material/Box";
import TabPanel from "../../../common/TabPanel";
import LibroTab from "./LibroTab";
import CapituloTab from "./CapituloTab";
import NotasTab from "./NotasTab";

export default function TabController({ libro }) {
  const [value, setValue] = useState(0);
  const handleChange = (event, newValue) => {
    setValue(newValue);
  };

  return (
    <Box sx={{ width: "100%" }}>
      <Box sx={{ borderBottom: 1, borderColor: "#eee" }}>
        <Tabs value={value} onChange={handleChange} aria-label="Editar libro">
          <Tab label="Detalles de la historia" {...a11yProps(0)} />
          <Tab label="Tabla de contenidos" {...a11yProps(1)} />
          <Tab label="Notas de la historia" {...a11yProps(2)} />
        </Tabs>
      </Box>
      <TabPanel value={value} index={0}>
        <LibroTab libroOriginal={libro} />
      </TabPanel>
      <TabPanel value={value} index={1}>
        <CapituloTab idLibro={libro.idLibro} capitulos={libro.capitulos} />
      </TabPanel>
      <TabPanel value={value} index={2}>
        <NotasTab />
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
