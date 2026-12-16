import { useArchiveProject } from "../api/projects";
import type { Project } from "../api/types";

export function ProjectHeader({ project }: { project: Project }) {
  const archiveProject = useArchiveProject();

  function handleArchive() {
    if (!window.confirm(`Archive “${project.name}”? It will be hidden from the project list.`)) {
      return;
    }
    archiveProject.mutate(project.id);
  }

  return (
    <div className="project-header">
      <div>
        <h2>{project.name}</h2>
        {project.description && <p className="muted">{project.description}</p>}
        <p className="owner">Owner: {project.owner.name}</p>
        {archiveProject.error && (
          <p role="alert" className="error">
            Couldn’t archive the project: {archiveProject.error.message}
          </p>
        )}
      </div>
      <div className="project-actions">
        {project.archived_at ? (
          <span className="badge">Archived</span>
        ) : (
          <button
            type="button"
            className="secondary"
            onClick={handleArchive}
            disabled={archiveProject.isPending}
          >
            {archiveProject.isPending ? "Archiving…" : "Archive"}
          </button>
        )}
      </div>
    </div>
  );
}
