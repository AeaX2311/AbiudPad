import { useEffect, useState, useContext } from "react";
import { WLibroContext } from "../../context/WLibroContext";
import Tabs from "@mui/material/Tabs";
import Tab from "@mui/material/Tab";
import Box from "@mui/material/Box";
import TabPanel from "../common/TabPanel";
import { Divider } from "@mui/material";
import TarjetaLibro from "../Libro/Listado/TarjetaLibro";

export default function Libreria() {
  return (
    <>
      <h1>Libreria</h1>
      <Divider />
      <TabController />
    </>
  );
}

function TabController() {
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

function LecturasActuales() {
  const { findById } = useContext(WLibroContext);
  const [libro, setLibro] = useState(null);

  useEffect(() => {
    setLibro(findById("16"));
  }, []);

  return (
    <>
      <h1>Lecturas actuales</h1>
      <Divider />
      <TarjetaLibro libro={libro} multiplicador={2} />
    </>
  );
}

function Archivo() {
  return (
    <>
      <h1>Archivo</h1>
      <Divider />
      <p>No hay historias disponibles.</p>
    </>
  );
}

function ListasDeLectura() {
  return (
    <>
      <h1>Listas de lectura</h1>
      <Divider />
      <p>No hay listas de lectura disponibles.</p>
    </>
  );
}

function a11yProps(index) {
  return {
    id: `simple-tab-${index}`,
    "aria-controls": `simple-tabpanel-${index}`,
  };
}
