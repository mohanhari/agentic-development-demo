import { screen } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { vi } from "vitest";
import { ProjectList } from "./ProjectList";
import { buildProject } from "../test/fixtures";
import { jsonResponse, mockFetch, renderWithClient } from "../test/utils";

describe("ProjectList", () => {
  it("lists projects with open task counts and selects one", async () => {
    mockFetch(jsonResponse([buildProject({ id: 3, name: "Mobile app v2", open_tasks_count: 2 })]));
    const onSelect = vi.fn();

    renderWithClient(<ProjectList selectedId={null} onSelect={onSelect} />);
    await userEvent.click(await screen.findByRole("button", { name: /Mobile app v2/ }));

    expect(screen.getByText("2 open")).toBeInTheDocument();
    expect(onSelect).toHaveBeenCalledWith(3);
  });

  it("sends the acting user's id to the API", async () => {
    localStorage.setItem("acme.userId", "2");
    const fetchSpy = mockFetch(jsonResponse([]));

    renderWithClient(<ProjectList selectedId={null} onSelect={() => {}} />);

    expect(await screen.findByText("No projects yet.")).toBeInTheDocument();
    const [, init] = fetchSpy.mock.calls[0];
    expect((init?.headers as Record<string, string>)["X-User-Id"]).toBe("2");
  });
});
