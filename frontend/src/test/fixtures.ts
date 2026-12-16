import type { Project, Task } from "../api/types";

export function buildTask(overrides: Partial<Task> = {}): Task {
  return {
    id: 7,
    project_id: 1,
    title: "Build pricing page",
    completed_at: null,
    completed_by_id: null,
    ...overrides,
  };
}

export function buildProject(overrides: Partial<Project> = {}): Project {
  return {
    id: 1,
    name: "Website redesign",
    description: "New marketing site",
    owner: { id: 1, name: "Asha" },
    created_at: "2026-12-01T10:00:00Z",
    archived_at: null,
    open_tasks_count: 1,
    tasks: [buildTask()],
    ...overrides,
  };
}
