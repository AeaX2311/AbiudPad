import { useContext, useEffect, useState } from "react";
import Box from "@mui/material/Box";
import MenuItem from "@mui/material/MenuItem";
import FormControl from "@mui/material/FormControl";
import Select from "@mui/material/Select";
import Chip from "@mui/material/Chip";
import { WCategoriaContext } from "../../context/WCategoriaContext";

export default function CategoriasMultipleSelect({
  categoriasSelecteds,
  onChangeCategorias,
}) {
  const { categorias } = useContext(WCategoriaContext);
  const [categoriasSelected, setCategoriasSelected] = useState([]);

  const categoriasList = categorias.map((categoria) => categoria.nombre);

  useEffect(() => {
    if(!categoriasSelecteds) return;
    setCategoriasSelected(categoriasSelecteds);
  }, [categoriasSelecteds]);

  useEffect(() => {
    onChangeCategorias(categoriasSelected);
  }, [categoriasSelected]);

  const handleChange = (e) => {
    const {
      target: { value },
    } = e;
    setCategoriasSelected(typeof value === "string" ? value.split(",") : value);
  };

  return (
    <FormControl sx={{ m: 1, width: "100%" }}>
      <Select
        id="multipleCategorias"
        multiple
        value={categoriasSelected}
        onChange={handleChange}
        renderValue={(selected) => (
          <Box sx={{ display: "flex", flexWrap: "wrap", gap: 0.5 }}>
            {selected.map((value) => (
              <Chip key={value} label={value} />
            ))}
          </Box>
        )}
        MenuProps={MenuProps}
        size="small"
      >
        {categoriasList.map((categoriaE) => (
          <MenuItem key={categoriaE} value={categoriaE}>
            {" "}
            {categoriaE}{" "}
          </MenuItem>
        ))}
      </Select>
    </FormControl>
  );
}

const MenuProps = {
  PaperProps: {
    style: {
      maxHeight: 48 * 4.5 + 8,
      width: 250,
    },
  },
};
