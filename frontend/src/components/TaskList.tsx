import { useCompleteTask } from "../api/projects";
import type { Task } from "../api/types";

export function TaskList({ tasks }: { tasks: Task[] }) {
  const completeTask = useCompleteTask();

  if (tasks.length === 0) return <p className="muted">No tasks yet.</p>;

  return (
    <>
      {completeTask.error && (
        <p role="alert" className="error">
          Couldn’t complete the task: {completeTask.error.message}
        </p>
      )}
      <ul className="task-list">
        {tasks.map((task) => (
          <li key={task.id} className={task.completed_at ? "task done" : "task"}>
            <span>{task.title}</span>
            {task.completed_at ? (
              <span className="badge">Done</span>
            ) : (
              <button
                type="button"
                onClick={() => completeTask.mutate(task.id)}
                disabled={completeTask.isPending && completeTask.variables === task.id}
              >
                Complete
              </button>
            )}
          </li>
        ))}
      </ul>
    </>
  );
}
