import TvOutlinedIcon from "@mui/icons-material/TvOutlined";
import LocalMoviesOutlinedIcon from "@mui/icons-material/LocalMoviesOutlined";
import ImportContactsOutlinedIcon from "@mui/icons-material/ImportContactsOutlined";

export default function SeeYourStory() {
  return (
    <div className="containerSeeYourStory">
      <h3>Ver mi historia..</h3>
      <div className="containerSYSI">
        <div className="containerSYSII">
          <TvOutlinedIcon /> Ver producción de peliculas
        </div>
        <div className="containerSYSII">
          <LocalMoviesOutlinedIcon /> Ver series adaptadas
        </div>
        <div className="containerSYSII">
          <ImportContactsOutlinedIcon /> Ver publicaciones
        </div>
      </div>
    </div>
  );
}
