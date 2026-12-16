import { useNavigate } from "react-router-dom";
import { Divider, Grid } from "@mui/material";
import Button from "@mui/material/Button";
import { useAuth } from "../auth/AuthContext";
import BookStats from "../books/BookStats";
import PremiumButton from "../premium/PremiumButton";
import FollowAuthor from "./FollowAuthor";
import ChapterParagraphs from "./ChapterParagraphs";

/** Chapter text between the author column and the ad column; the Premium prompt when it is locked. */
export default function ChapterContent({ book, chapter, canRead }) {
  const { showAds } = useAuth();
  const navigate = useNavigate();
  const index = book.chapters.findIndex((c) => c.id === chapter.id);
  const next = book.chapters[index + 1];

  function goToNext() {
    navigate(`/read/${book.id}/${next.id}`);
    window.scrollTo({ top: 0, left: 0, behavior: "smooth" });
  }

  return (
    <Grid container spacing={2} maxWidth="lg">
      <Grid item xs={12} sm={3}>
        <div style={{ marginTop: "200px" }}>
          <FollowAuthor author={book.author} />
        </div>
      </Grid>
      <Grid item xs={12} sm={6}>
        <h2
          style={{ fontWeight: 600, color: "#222", margin: "48px 30px 24px" }}
        >
          {chapter.title}
        </h2>
        <div style={{ width: "fit-content" }}>
          <BookStats book={book} />
        </div>
        <Divider sx={{ marginTop: "60px", marginBottom: "60px" }} />
        {canRead ? (
          <div style={{ padding: 15 }}>
            <ChapterParagraphs content={chapter.content} />
            {next && (
              <Button onClick={goToNext} className="nextChapterButton">
                Continuar siguiente parte
              </Button>
            )}
          </div>
        ) : (
          <div>
            <p>
              No te pierdas de esta innédita historia! Cámbiate a Premium+ y
              disfruta de todas tus historias favoritas sin límites!
            </p>
            <PremiumButton />
          </div>
        )}
        <br />
      </Grid>
      <Grid item xs={12} sm={3}>
        {showAds && (
          <img
            src="/resources/Anuncio2.svg"
            alt="Anuncio"
            width="300"
            height="250"
            loading="lazy"
            decoding="async"
            style={{ marginTop: "200px" }}
          />
        )}
      </Grid>
      {showAds && (
        <Grid item xs={12}>
          <img
            src="/resources/Anuncio3.svg"
            alt="Anuncio"
            width="728"
            height="90"
            loading="lazy"
            decoding="async"
            style={{
              height: "auto",
              marginTop: "70px",
              marginBottom: "30px",
              maxWidth: "100%",
            }}
          />
        </Grid>
      )}
    </Grid>
  );
}
