import TvOutlinedIcon from "@mui/icons-material/TvOutlined";
import LocalMoviesOutlinedIcon from "@mui/icons-material/LocalMoviesOutlined";
import ImportContactsOutlinedIcon from "@mui/icons-material/ImportContactsOutlined";
import { useNotAvailable } from "../../components/DemoNotice/DemoNotice";

export default function SeeYourStory() {
  const notAvailable = useNotAvailable();
  return (
    <div className="seeYourStory">
      <h3>Ver mi historia..</h3>
      <div className="seeYourStoryItems">
        <button
          type="button"
          className="seeYourStoryItem"
          onClick={notAvailable}
        >
          <TvOutlinedIcon /> Ver producción de peliculas
        </button>
        <button
          type="button"
          className="seeYourStoryItem"
          onClick={notAvailable}
        >
          <LocalMoviesOutlinedIcon /> Ver series adaptadas
        </button>
        <button
          type="button"
          className="seeYourStoryItem"
          onClick={notAvailable}
        >
          <ImportContactsOutlinedIcon /> Ver publicaciones
        </button>
      </div>
    </div>
  );
}
