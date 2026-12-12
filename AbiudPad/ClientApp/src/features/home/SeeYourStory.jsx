import TvOutlinedIcon from "@mui/icons-material/TvOutlined";
import LocalMoviesOutlinedIcon from "@mui/icons-material/LocalMoviesOutlined";
import ImportContactsOutlinedIcon from "@mui/icons-material/ImportContactsOutlined";

export default function SeeYourStory() {
  return (
    <div className="seeYourStory">
      <h3>Ver mi historia..</h3>
      <div className="seeYourStoryItems">
        <div className="seeYourStoryItem">
          <TvOutlinedIcon /> Ver producción de peliculas
        </div>
        <div className="seeYourStoryItem">
          <LocalMoviesOutlinedIcon /> Ver series adaptadas
        </div>
        <div className="seeYourStoryItem">
          <ImportContactsOutlinedIcon /> Ver publicaciones
        </div>
      </div>
    </div>
  );
}
