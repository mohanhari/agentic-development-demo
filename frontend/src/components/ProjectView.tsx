import { useProject } from "../api/projects";
import { ProjectHeader } from "./ProjectHeader";
import { TaskList } from "./TaskList";

export function ProjectView({ projectId }: { projectId: number }) {
  const { data: project, isPending, error } = useProject(projectId);

  if (isPending) return <p className="muted">Loading project…</p>;
  if (error) return <p role="alert">Couldn’t load the project: {error.message}</p>;

  return (
    <section>
      <ProjectHeader project={project} />
      <TaskList tasks={project.tasks ?? []} />
    </section>
  );
}
