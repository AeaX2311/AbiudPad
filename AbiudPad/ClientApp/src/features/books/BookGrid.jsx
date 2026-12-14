import Grid from "@mui/material/Grid";
import { useMediaQuery } from "@mui/material";
import BookCard from "./BookCard";

/**
 * Two columns of book cards (one on narrow screens), or `empty` when there are none.
 * `action(book)` renders under each card; `children` go after the cards (ads).
 */
export default function BookGrid({ books, empty, action, children }) {
  // On narrow screens the title links straight to the detail page instead of opening the dialog.
  const narrow = useMediaQuery("(max-width: 670px)");

  return (
    <Grid
      container
      spacing={{ xs: 1, md: 3 }}
      columns={{ xs: 1, sm: 1, md: 12 }}
    >
      {books.length > 0
        ? books.map((book) => (
            <Grid
              item
              xs={1}
              sm={1}
              md={6}
              key={book.id}
              sx={{ minHeight: 250 }}
            >
              <BookCard book={book} linkToDetail={narrow} />
              {action?.(book)}
            </Grid>
          ))
        : empty}
      {children}
    </Grid>
  );
}
