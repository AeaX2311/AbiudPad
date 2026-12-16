import { useState } from "react";
import { Link } from "react-router-dom";
import Menu from "@mui/material/Menu";
import MenuItem from "@mui/material/MenuItem";
import Typography from "@mui/material/Typography";

/**
 * A header drop-down menu. `trigger` renders the button that opens it and receives the props to spread on it.
 * Each item has a `label` and either `to` (a route) or `onClick`.
 */
export default function NavMenu({ id, trigger, items }) {
  const [anchor, setAnchor] = useState(null);
  const close = () => setAnchor(null);

  return (
    <>
      {trigger({
        onClick: (event) => setAnchor(event.currentTarget),
        "aria-controls": id,
        "aria-haspopup": "true",
        "aria-expanded": Boolean(anchor),
      })}
      <Menu
        id={id}
        sx={{ mt: "45px" }}
        anchorEl={anchor}
        keepMounted
        open={Boolean(anchor)}
        onClose={close}
        anchorOrigin={{ vertical: "top", horizontal: "right" }}
        transformOrigin={{ vertical: "top", horizontal: "right" }}
      >
        {items.map((item) => (
          <MenuItem
            key={item.label}
            {...(item.to ? { component: Link, to: item.to } : {})}
            onClick={() => {
              close();
              item.onClick?.();
            }}
          >
            <Typography className="itemSelectionMenu">{item.label}</Typography>
          </MenuItem>
        ))}
      </Menu>
    </>
  );
}
