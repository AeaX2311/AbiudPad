import Chip from "@mui/material/Chip";

/** The book's categories; with `limit`, small chips and a "+N more" chip for the rest. */
export default function CategoryChips({ categories, limit }) {
  const shown = limit ? categories.slice(0, limit) : categories;
  const hidden = categories.length - shown.length;
  const size = limit ? "small" : "medium";

  // onClick only gives the chips their clickable look; category pages come later (PROGRESS.md).
  return (
    <div className="categoryChips">
      {shown.map((category) => (
        <Chip
          key={category.id}
          label={category.name}
          onClick={() => {}}
          size={size}
          sx={{ mr: 1 }}
        />
      ))}
      {hidden > 0 && (
        <Chip
          label={`+${hidden} more`}
          onClick={() => {}}
          size={size}
          sx={{ mr: 1 }}
        />
      )}
    </div>
  );
}
