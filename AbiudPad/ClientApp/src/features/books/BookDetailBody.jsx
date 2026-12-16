import { Link } from "react-router-dom";
import Grid from "@mui/material/Grid";
import { IconButton } from "@mui/material";
import Avatar from "@mui/material/Avatar";
import Typography from "@mui/material/Typography";
import CopyrightIcon from "@mui/icons-material/Copyright";
import OutlinedFlagIcon from "@mui/icons-material/OutlinedFlag";
import InsertLinkOutlinedIcon from "@mui/icons-material/InsertLinkOutlined";
import { useAuth } from "../auth/AuthContext";
import { UserName } from "../../components/layout/UserMenu";
import LabelIconButton from "../../components/LabelIconButton";
import CategoryChips from "./CategoryChips";
import ChapterList from "./ChapterList";
import { useNotAvailable } from "../../components/DemoNotice/DemoNotice";

export default function BookDetailBody({ book }) {
  const { showAds } = useAuth();
  const notAvailable = useNotAvailable();

  return (
    <Grid container spacing={2}>
      <Grid item xs={12} sm={8}>
        <IconButton
          component={Link}
          to={`/authors/${book.author.id}`}
          sx={{ p: 0 }}
        >
          <Avatar>{book.author.name[0]}</Avatar>
          <UserName name={book.author.name} />
        </IconButton>
        <Typography variant="body1">{book.description}</Typography>
        <br />
        <div className="infoRow">
          <CopyrightIcon />
          <Typography variant="body1">
            Todos los derechos reservados.
          </Typography>
        </div>
        <br />
        <CategoryChips categories={book.categories} />
        <br />
        <ChapterList book={book} />
      </Grid>
      <Grid item xs={12} sm={4}>
        <div className="centered">
          {showAds && (
            <img
              src="/resources/Anuncio1.svg"
              alt="Anuncio"
              width="300"
              height="250"
              loading="lazy"
              decoding="async"
            />
          )}
          <br />
          <br />
          <LabelIconButton
            text="Guia de contenido"
            icon={InsertLinkOutlinedIcon}
            onClick={notAvailable}
          />
          <LabelIconButton
            text="Reportar esta historia"
            icon={OutlinedFlagIcon}
            onClick={notAvailable}
          />
        </div>
      </Grid>
    </Grid>
  );
}
