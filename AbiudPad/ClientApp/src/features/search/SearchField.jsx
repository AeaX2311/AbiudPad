import { useNavigate } from "react-router-dom";
import InputAdornment from "@mui/material/InputAdornment";
import TextField from "@mui/material/TextField";
import SearchIcon from "@mui/icons-material/Search";

/** "Buscar" box: Enter opens /search?q=… (the header and the results page use it). */
export default function SearchField({ defaultValue = "", className }) {
  const navigate = useNavigate();

  const handleSubmit = (event) => {
    event.preventDefault();
    const query = new FormData(event.currentTarget).get("q").trim();
    if (query) navigate(`/search?q=${encodeURIComponent(query)}`);
  };

  return (
    <form role="search" onSubmit={handleSubmit} className={className}>
      <TextField
        name="q"
        type="search"
        size="small"
        placeholder="Buscar"
        defaultValue={defaultValue}
        fullWidth
        inputProps={{ "aria-label": "Buscar historias, autores o categorías" }}
        InputProps={{
          startAdornment: (
            <InputAdornment position="start">
              <SearchIcon />
            </InputAdornment>
          ),
        }}
      />
    </form>
  );
}
