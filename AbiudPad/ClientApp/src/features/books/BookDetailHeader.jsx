import Box from "@mui/material/Box";
import Card from "@mui/material/Card";
import CardContent from "@mui/material/CardContent";
import CardMedia from "@mui/material/CardMedia";
import BookStats from "./BookStats";
import PaidIcon from "./PaidIcon";
import ReadButton from "./ReadButton";

export default function BookDetailHeader({ book }) {
  return (
    <div className="bookDetailHeader">
      <div className="centered">
        <Card className="bookDetailHeaderCard">
          <CardMedia
            component="img"
            sx={{ width: 183, height: 287 }}
            image={book.coverUrl}
            alt={book.title}
            // LCP element of the detail page; React 18 passes the lowercase attribute through.
            fetchpriority="high"
          />

          <Box
            sx={{ display: "flex", flexDirection: "column", width: "300px" }}
          >
            <CardContent sx={{ flex: "1 0 auto" }}>
              <div className="bookDetailTitle">
                {book.isPaid && <PaidIcon fontSize="2.7em" />}
                <h1 style={{ textAlign: "initial" }}>{book.title}</h1>
              </div>

              <Box
                sx={{
                  display: { xs: "none", md: "flex" },
                  flexDirection: "column",
                  alignItems: "center",
                }}
              >
                <BookStats book={book} />
                <ReadButton book={book} />
              </Box>
            </CardContent>
          </Box>
        </Card>
      </div>
    </div>
  );
}
