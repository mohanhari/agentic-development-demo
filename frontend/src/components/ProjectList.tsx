import { useProjects } from "../api/projects";

type Props = {
  selectedId: number | null;
  onSelect: (id: number) => void;
};

export function ProjectList({ selectedId, onSelect }: Props) {
  const { data: projects, isPending, error } = useProjects();

  if (isPending) return <p className="muted">Loading projects…</p>;
  if (error) return <p role="alert">Couldn’t load projects: {error.message}</p>;
  if (projects.length === 0) return <p className="muted">No projects yet.</p>;

  return (
    <nav aria-label="Projects">
      <ul className="project-list">
        {projects.map((project) => (
          <li key={project.id}>
            <button
              type="button"
              className={project.id === selectedId ? "project-link active" : "project-link"}
              aria-current={project.id === selectedId ? "page" : undefined}
              onClick={() => onSelect(project.id)}
            >
              <span>{project.name}</span>
              <span className="count">{project.open_tasks_count ?? 0} open</span>
            </button>
          </li>
        ))}
      </ul>
    </nav>
  );
}
