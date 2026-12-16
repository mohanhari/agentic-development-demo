import { screen } from "@testing-library/react";
import { ProjectHeader } from "./ProjectHeader";
import { buildProject } from "../test/fixtures";
import { renderWithClient } from "../test/utils";

describe("ProjectHeader", () => {
  it("shows the project name, description and owner", () => {
    renderWithClient(<ProjectHeader project={buildProject()} />);

    expect(screen.getByRole("heading", { name: "Website redesign" })).toBeInTheDocument();
    expect(screen.getByText("New marketing site")).toBeInTheDocument();
    expect(screen.getByText("Owner: Asha")).toBeInTheDocument();
  });
});
