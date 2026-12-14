import { useEffect, useState } from "react";
import ChaptersMenuButton from "./ChaptersMenuButton";
import VoteButton from "./VoteButton";
import AddToListButton from "./AddToListButton";

/** Fixed bar of the reading page with the chapter menu and the reading progress. */
export default function ReadingBar({ book, chapterId }) {
  const [progress, setProgress] = useState(0.5);

  useEffect(() => {
    const onScroll = () => {
      const scrolled =
        document.body.scrollTop || document.documentElement.scrollTop;
      const height =
        document.documentElement.scrollHeight -
        document.documentElement.clientHeight;
      const percent = Math.round(((scrolled / height) * 100) / 10) * 10;
      setProgress(percent < 10 ? 0.5 : percent);
    };

    window.addEventListener("scroll", onScroll);
    return () => window.removeEventListener("scroll", onScroll);
  }, []);

  return (
    <div className="readingBar">
      <div className="readingBarButtons">
        <ChaptersMenuButton book={book} chapterId={chapterId} />
        <div>
          <AddToListButton bookId={book.id} />
          <VoteButton />
        </div>
      </div>
      <div className="progressBarContainer">
        <div className="progressBar" style={{ width: `${progress}%` }} />
      </div>
    </div>
  );
}
