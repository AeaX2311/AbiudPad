import { Container } from "@mui/material";
import SeeYourStory from "./SeeYourStory";
import StoriesCarousel from "./StoriesCarousel";
import StudiosInfo from "./StudiosInfo";

export default function MainContent() {
  return (
    <div className="homeMain">
      <Container maxWidth="lg">
        <SeeYourStory />
        <StudiosInfo />
        <StoriesCarousel />
      </Container>
    </div>
  );
}
