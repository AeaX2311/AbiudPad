import { useId, useState } from "react";
import Tabs from "@mui/material/Tabs";
import Tab from "@mui/material/Tab";
import Box from "@mui/material/Box";
import TabPanel from "./TabPanel";

/** Tabs with one panel each: `tabs` is a list of `{ label, content }`. */
export default function TabbedPanels({ label, tabs }) {
  const id = useId();
  const [value, setValue] = useState(0);

  return (
    <Box sx={{ width: "100%" }}>
      <Box sx={{ borderBottom: 1, borderColor: "#eee" }}>
        <Tabs
          value={value}
          onChange={(event, newValue) => setValue(newValue)}
          aria-label={label}
        >
          {tabs.map((tab, index) => (
            <Tab
              key={tab.label}
              label={tab.label}
              id={`${id}-tab-${index}`}
              aria-controls={`${id}-tabpanel-${index}`}
            />
          ))}
        </Tabs>
      </Box>
      {tabs.map((tab, index) => (
        <TabPanel key={tab.label} value={value} index={index} idPrefix={id}>
          {tab.content}
        </TabPanel>
      ))}
    </Box>
  );
}
