import Box from "@mui/material/Box";
import MenuItem from "@mui/material/MenuItem";
import FormControl from "@mui/material/FormControl";
import Select from "@mui/material/Select";
import Chip from "@mui/material/Chip";
import { useCategories } from "./CategoriesContext";

const menuProps = {
  PaperProps: { style: { maxHeight: 48 * 4.5 + 8, width: 250 } },
};

/** Multiple choice of categories by id. */
/** `labelId` is the id of the <label> that names it. */
export default function CategorySelect({
  id,
  labelId,
  value,
  onChange,
  error,
}) {
  const { categories } = useCategories();
  const nameOf = (categoryId) =>
    categories.find((c) => c.id === categoryId)?.name ?? "";

  return (
    <FormControl sx={{ m: 1, width: "100%" }} error={error}>
      <Select
        id={id}
        labelId={labelId}
        multiple
        value={value}
        onChange={(e) => onChange(e.target.value)}
        renderValue={(selected) => (
          <Box sx={{ display: "flex", flexWrap: "wrap", gap: 0.5 }}>
            {selected.map((categoryId) => (
              <Chip key={categoryId} label={nameOf(categoryId)} />
            ))}
          </Box>
        )}
        MenuProps={menuProps}
        size="small"
      >
        {categories.map((category) => (
          <MenuItem key={category.id} value={category.id}>
            {category.name}
          </MenuItem>
        ))}
      </Select>
    </FormControl>
  );
}
