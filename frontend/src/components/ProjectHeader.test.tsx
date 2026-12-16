import { screen } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { vi } from "vitest";
import { ProjectHeader } from "./ProjectHeader";
import { buildProject } from "../test/fixtures";
import { jsonResponse, mockFetch, renderWithClient } from "../test/utils";

describe("ProjectHeader", () => {
  it("shows the project name, description and owner", () => {
    renderWithClient(<ProjectHeader project={buildProject()} />);

    expect(screen.getByRole("heading", { name: "Website redesign" })).toBeInTheDocument();
    expect(screen.getByText("New marketing site")).toBeInTheDocument();
    expect(screen.getByText("Owner: Asha")).toBeInTheDocument();
  });

  it("archives the project after confirmation", async () => {
    vi.spyOn(window, "confirm").mockReturnValue(true);
    const fetchSpy = mockFetch(jsonResponse(buildProject({ archived_at: "2026-12-16T09:00:00Z" })));

    renderWithClient(<ProjectHeader project={buildProject({ id: 4 })} />);
    await userEvent.click(screen.getByRole("button", { name: "Archive" }));

    expect(fetchSpy).toHaveBeenCalledWith(
      "/api/projects/4/archive",
      expect.objectContaining({ method: "PATCH" }),
    );
  });

  it("does nothing when the confirmation is cancelled", async () => {
    vi.spyOn(window, "confirm").mockReturnValue(false);
    const fetchSpy = vi.spyOn(globalThis, "fetch");

    renderWithClient(<ProjectHeader project={buildProject()} />);
    await userEvent.click(screen.getByRole("button", { name: "Archive" }));

    expect(fetchSpy).not.toHaveBeenCalled();
  });

  it("shows the API error when archiving is forbidden", async () => {
    vi.spyOn(window, "confirm").mockReturnValue(true);
    mockFetch(jsonResponse({ error: "Forbidden" }, 403));

    renderWithClient(<ProjectHeader project={buildProject()} />);
    await userEvent.click(screen.getByRole("button", { name: "Archive" }));

    expect(await screen.findByRole("alert")).toHaveTextContent("Forbidden");
  });

  it("shows an Archived badge instead of the button for archived projects", () => {
    renderWithClient(
      <ProjectHeader project={buildProject({ archived_at: "2026-12-15T09:00:00Z" })} />,
    );

    expect(screen.getByText("Archived")).toBeInTheDocument();
    expect(screen.queryByRole("button", { name: "Archive" })).not.toBeInTheDocument();
  });
});
