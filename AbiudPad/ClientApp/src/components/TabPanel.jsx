import Box from "@mui/material/Box";

export default function TabPanel({
  children,
  value,
  index,
  idPrefix = "tabs",
  ...other
}) {
  return (
    <div
      role="tabpanel"
      hidden={value !== index}
      id={`${idPrefix}-tabpanel-${index}`}
      aria-labelledby={`${idPrefix}-tab-${index}`}
      {...other}
    >
      {value === index && <Box sx={{ p: 3 }}>{children}</Box>}
    </div>
  );
}
