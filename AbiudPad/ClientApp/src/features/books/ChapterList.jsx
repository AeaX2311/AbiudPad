import { Link } from "react-router-dom";
import ListItemButton from "@mui/material/ListItemButton";
import Container from "@mui/material/Container";
import Typography from "@mui/material/Typography";

/** "Abril 2023" */
function monthYear(isoDate) {
  const date = new Date(isoDate);
  const month = date.toLocaleDateString("es-MX", { month: "long" });
  return `${month[0].toUpperCase()}${month.slice(1)} ${date.getFullYear()}`;
}

/** Table of contents of the detail page. */
export default function ChapterList({ book }) {
  return (
    <Container className="appContainer">
      <br />
      <div className="infoRow">
        <h2>Tabla de contenidos</h2>
        <h4 className="updatedLabel">Actualizado</h4>
        <h4
          className="updatedLabel"
          style={{ fontWeight: "700", paddingLeft: 3 }}
        >
          {monthYear(book.updatedAt)}
        </h4>
      </div>
      {book.chapters.map((chapter) => (
        <ListItemButton
          key={chapter.id}
          component={Link}
          to={`/read/${book.id}/${chapter.id}`}
          sx={{ py: 0, minHeight: 32, color: "rgba(255,255,255,.8)" }}
        >
          <Typography align="left" width="100%">
            {chapter.title}
          </Typography>
        </ListItemButton>
      ))}
    </Container>
  );
}
