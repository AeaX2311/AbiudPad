import { Link } from "react-router-dom";
import Box from "@mui/material/Box";
import Button from "@mui/material/Button";
import Card from "@mui/material/Card";
import CardContent from "@mui/material/CardContent";
import CardMedia from "@mui/material/CardMedia";
import Typography from "@mui/material/Typography";
import AuthorLink from "./AuthorLink";
import BookStats from "./BookStats";
import BookTitleDialog from "./BookTitleDialog";
import CategoryChips from "./CategoryChips";
import PaidIcon from "./PaidIcon";

/**
 * A book with its cover.
 * - variant "full": title, author, stats, description and categories; "summary": title and stats;
 *   "edit": a short row with a "Continuar escribiendo" link to the editor.
 * - scale: 1 or 2 (the bigger card in the title dialog).
 * - linkToDetail: the title links to the detail page instead of opening the dialog (always at scale 2).
 */
export default function BookCard({
  book,
  variant = "full",
  scale = 1,
  linkToDetail = false,
}) {
  if (variant === "edit") {
    return (
      <Card className="editBookCard">
        <CardMedia
          component="img"
          sx={{ width: 80 }}
          image={book.coverUrl}
          alt={book.title}
        />
        <div className="editBookCardBody">
          <Box>
            <CardContent sx={{ flex: "1 0 auto" }}>
              <h3>{book.title}</h3>
              <BookStats book={book} />
            </CardContent>
          </Box>
          <Button
            component={Link}
            to={`/write/${book.id}`}
            className="accentButton"
            sx={{ height: 40 }}
          >
            Continuar escribiendo
          </Button>
        </div>
      </Card>
    );
  }

  const full = variant === "full";
  return (
    <Card sx={{ display: "flex", height: 222 * scale }}>
      <CardMedia
        component="img"
        sx={{ width: 151 * scale }}
        image={book.coverUrl}
        alt={book.title}
      />
      <Box
        sx={{ display: "flex", flexDirection: "column", height: 200 * scale }}
      >
        <CardContent sx={{ flex: "1 0 auto" }}>
          {linkToDetail || scale !== 1 ? (
            <Link to={`/books/${book.id}`} className="headerLink">
              <div style={{ display: "flex", alignItems: "center" }}>
                {book.isPaid && <PaidIcon fontSize="2em" />}
                {book.title}
              </div>
            </Link>
          ) : (
            <BookTitleDialog book={book} />
          )}
          {full && <AuthorLink author={book.author} />}
          <BookStats book={book} />
          {full && (
            <>
              <Typography
                variant="body2"
                color="text.secondary"
                component="div"
                sx={{ height: scale === 1 ? 85 : 220, overflow: "hidden" }}
              >
                {book.description}
              </Typography>
              <CategoryChips categories={book.categories} limit={3} />
            </>
          )}
        </CardContent>
      </Box>
    </Card>
  );
}
