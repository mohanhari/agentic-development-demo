import { screen } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { TaskList } from "./TaskList";
import { buildTask } from "../test/fixtures";
import { jsonResponse, mockFetch, renderWithClient } from "../test/utils";

describe("TaskList", () => {
  it("completes a task through the API", async () => {
    const task = buildTask({ id: 7 });
    const fetchSpy = mockFetch(jsonResponse({ ...task, completed_at: "2026-12-16T09:00:00Z" }));

    renderWithClient(<TaskList tasks={[task]} />);
    await userEvent.click(screen.getByRole("button", { name: "Complete" }));

    expect(fetchSpy).toHaveBeenCalledWith(
      "/api/tasks/7/complete",
      expect.objectContaining({ method: "PATCH" }),
    );
  });

  it("shows completed tasks as done, with no button", () => {
    renderWithClient(<TaskList tasks={[buildTask({ completed_at: "2026-12-15T09:00:00Z" })]} />);

    expect(screen.getByText("Done")).toBeInTheDocument();
    expect(screen.queryByRole("button", { name: "Complete" })).not.toBeInTheDocument();
  });

  it("shows the API error when completing fails", async () => {
    mockFetch(jsonResponse({ error: "Forbidden" }, 403));

    renderWithClient(<TaskList tasks={[buildTask()]} />);
    await userEvent.click(screen.getByRole("button", { name: "Complete" }));

    expect(await screen.findByRole("alert")).toHaveTextContent("Forbidden");
  });
});
