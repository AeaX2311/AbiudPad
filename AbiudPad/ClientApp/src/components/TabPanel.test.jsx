import { describe, expect, it } from "vitest";
import { render, screen } from "@testing-library/react";
import TabPanel from "./TabPanel";

// Smoke test for the Vitest + jsdom + jest-dom setup; real tests come in Stage 10.
describe("TabPanel", () => {
  it("shows its content only when it is the selected tab", () => {
    render(
      <>
        <TabPanel value={0} index={0}>
          Primera
        </TabPanel>
        <TabPanel value={0} index={1}>
          Segunda
        </TabPanel>
      </>,
    );
    expect(screen.getByText("Primera")).toBeVisible();
    expect(screen.queryByText("Segunda")).not.toBeInTheDocument();
  });
});
