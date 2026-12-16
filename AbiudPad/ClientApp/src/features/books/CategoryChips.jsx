import { Link } from "react-router-dom";
import Chip from "@mui/material/Chip";
import { useNotAvailable } from "../../components/DemoNotice/DemoNotice";

/** The book's categories; with `limit`, small chips and a "+N more" chip for the rest. */
export default function CategoryChips({ categories, limit }) {
  const shown = limit ? categories.slice(0, limit) : categories;
  const hidden = categories.length - shown.length;
  const size = limit ? "small" : "medium";
  const notAvailable = useNotAvailable();

  return (
    <div className="categoryChips">
      {shown.map((category) => (
        <Chip
          key={category.id}
          label={category.name}
          component={Link}
          to={`/categories/${category.id}`}
          clickable
          size={size}
          sx={{ mr: 1 }}
        />
      ))}
      {hidden > 0 && (
        <Chip
          label={`+${hidden} more`}
          onClick={notAvailable}
          size={size}
          sx={{ mr: 1 }}
        />
      )}
    </div>
  );
}
