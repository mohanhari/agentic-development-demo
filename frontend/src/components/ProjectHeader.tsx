import type { Project } from "../api/types";

export function ProjectHeader({ project }: { project: Project }) {
  return (
    <div className="project-header">
      <div>
        <h2>{project.name}</h2>
        {project.description && <p className="muted">{project.description}</p>}
        <p className="owner">Owner: {project.owner.name}</p>
      </div>
      <div className="project-actions">{/* Project actions go here. */}</div>
    </div>
  );
}
