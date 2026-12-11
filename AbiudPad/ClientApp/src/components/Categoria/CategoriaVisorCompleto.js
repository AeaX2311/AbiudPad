import Chip from "@mui/material/Chip";

export default function CategoriaVisorCompleto({ categorias }) {
  return (
    <div id="categoriasVisor">
      {categorias.map((cat) => (
        <Chip
          key={cat.idCategoria}
          label={cat.nombre}
          onClick={() => {}}
          sx={{ mr: 1 }}
        />
      ))}
    </div>
  );
}
