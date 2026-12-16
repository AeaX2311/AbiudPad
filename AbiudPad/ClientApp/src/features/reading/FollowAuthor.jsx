import { Button, Typography, useMediaQuery } from "@mui/material";
import Avatar from "@mui/material/Avatar";
import PersonAddAlt1Icon from "@mui/icons-material/PersonAddAlt1";
import AuthorLink from "../books/AuthorLink";
import ShareButtons from "../profile/ShareButtons";
import { useNotAvailable } from "../../components/DemoNotice/DemoNotice";

export default function FollowAuthor({ author }) {
  const narrow = useMediaQuery("(max-width: 767px)");
  const notAvailable = useNotAvailable();

  return (
    <div className="followAuthor">
      <Avatar sx={{ width: "72px", height: "72px" }}>{author.name[0]}</Avatar>
      <AuthorLink author={author} />
      <Button
        variant="outlined"
        startIcon={<PersonAddAlt1Icon />}
        className="followButton"
        onClick={notAvailable}
      >
        Seguir
      </Button>
      <Typography variant="body2" color="text.secondary">
        Compartir
      </Typography>
      <ShareButtons horizontal={narrow} />
    </div>
  );
}
