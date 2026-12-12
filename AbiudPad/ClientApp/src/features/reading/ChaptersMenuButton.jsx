import { useState } from "react";
import { Link } from "react-router-dom";
import { Button, Divider } from "@mui/material";
import ExpandMoreIcon from "@mui/icons-material/ExpandMore";
import CardMedia from "@mui/material/CardMedia";
import Menu from "@mui/material/Menu";
import MenuItem from "@mui/material/MenuItem";

/** Cover and title of the book; opens its table of contents. */
export default function ChaptersMenuButton({ book, chapterId }) {
  const [anchor, setAnchor] = useState(null);
  const close = () => setAnchor(null);

  return (
    <>
      <Button
        id="chapters-button"
        className="chaptersButton"
        endIcon={<ExpandMoreIcon />}
        aria-controls="chapters-menu"
        aria-haspopup="true"
        aria-expanded={Boolean(anchor)}
        onClick={(event) => setAnchor(event.currentTarget)}
      >
        <CardMedia
          component="img"
          image={book.coverUrl}
          alt={book.title}
          sx={{ width: 28, height: 43 }}
        />
        <div style={{ paddingLeft: "10px", textAlign: "left" }}>
          <h2 className="chaptersButtonTitle">{book.title}</h2>
          <h3 className="chaptersButtonSubtitle">by {book.author.name}</h3>
        </div>
      </Button>

      <Menu
        id="chapters-menu"
        MenuListProps={{ "aria-labelledby": "chapters-button" }}
        anchorEl={anchor}
        open={Boolean(anchor)}
        onClose={close}
        PaperProps={{ style: { maxHeight: "480px", minWidth: "300px" } }}
      >
        <div className="centered" style={{ padding: "10px 60px" }}>
          <h2 className="chaptersButtonTitle">{book.title}</h2>
          <h3 className="chaptersButtonSubtitle">Tabla de contenidos</h3>
        </div>
        <Divider />
        {book.chapters.map((chapter) => (
          <MenuItem
            key={chapter.id}
            component={Link}
            to={`/read/${book.id}/${chapter.id}`}
            selected={chapter.id === chapterId}
            onClick={close}
          >
            {chapter.title}
          </MenuItem>
        ))}
      </Menu>
    </>
  );
}
