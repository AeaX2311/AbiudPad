import { useState } from "react";
import Dialog from "@mui/material/Dialog";
import Link from "@mui/material/Link";
import Box from "@mui/material/Box";
import BookCard from "./BookCard";
import PaidIcon from "./PaidIcon";

/** The book title; clicking it shows the big card in a dialog. */
export default function BookTitleDialog({ book }) {
  const [open, setOpen] = useState(false);

  return (
    <>
      <Box>
        <Link
          component="button"
          type="button"
          noWrap
          variant="subtitle1"
          sx={{
            fontWeight: "600",
            overflow: "hidden",
            maxHeight: 20,
            lineHeight: "18px",
            maxWidth: "100%",
          }}
          underline="hover"
          color="#222"
          onClick={() => setOpen(true)}
        >
          <div style={{ display: "flex", alignItems: "center" }}>
            {book.isPaid && <PaidIcon fontSize="1.1em" />}
            {book.title}
          </div>
        </Link>
      </Box>

      <Dialog
        open={open}
        onClose={() => setOpen(false)}
        sx={{
          width: "700px !important",
          marginLeft: "calc((100% - 700px) / 2) !important",
        }}
      >
        <BookCard book={book} scale={2} />
      </Dialog>
    </>
  );
}
