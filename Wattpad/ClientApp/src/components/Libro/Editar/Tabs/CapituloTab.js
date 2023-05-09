import { useContext } from "react";
import { WLibroContext } from "../../../../context/WLibroContext";
import { Link as LinkR } from "react-router-dom";
import { useNavigate } from "react-router-dom";
import { Button, Divider } from "@mui/material";
import AddIcon from "@mui/icons-material/Add";
import DeleteIcon from "@mui/icons-material/Delete";
import IconButton from "@mui/material/IconButton";

export default function CapituloTab({ idLibro, capitulos }) {
  const navigate = useNavigate();

  return (
    <div>
      <Button
        startIcon={<AddIcon />}
        className="btnBanner"
        onClick={() => navigate(`/AgregarCapitulo/${idLibro}`)}
      >
        Nuevo capitulo
      </Button>
      <Divider sx={{ pt: 1, pb: 1 }} />
      <ListadoCapitulos capitulos={capitulos} />
    </div>
  );
}

function ListadoCapitulos({ capitulos }) {
  const { deleteCap } = useContext(WLibroContext);
  const navigate = useNavigate();

  function deleteCapitulo(capitulo) {
    try {
      const capituloAPI = {
        idLibro: capitulo.idLibro,
        idCapitulo: capitulo.idCapitulo,
        titulo: "",
        contenido: "",
      };

      deleteCap(capituloAPI);

      navigate("/EditarLibro/" + capitulo.idLibro);
    } catch (error) {
      console.log(error);
    }
  }

  return capitulos.length > 0 ? (
    <div>
      {capitulos.map((capitulo) => (
        <div key={capitulo.idCapitulo}>
          <div
            style={{
              display: "flex",
              justifyContent: "space-between",
              alignItems: "center",
            }}
          >
            <LinkR
              to={`/EditarCapitulo/${capitulo.idLibro}/${capitulo.idCapitulo}`}
            >
              {capitulo.titulo}
            </LinkR>
            <IconButton
              aria-label="delete"
              onClick={() => {
                deleteCapitulo(capitulo);
              }}
            >
              <DeleteIcon />
            </IconButton>
          </div>
          <Divider sx={{ pt: 1, pb: 1 }} />
        </div>
      ))}
    </div>
  ) : (
    <p>No hay capitulos por el momento.</p>
  );
}
