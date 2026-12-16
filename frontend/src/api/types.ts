export type UserSummary = { id: number; name: string };

export type Task = {
  id: number;
  project_id: number;
  title: string;
  completed_at: string | null;
  completed_by_id: number | null;
};

export type Project = {
  id: number;
  name: string;
  description: string | null;
  owner: UserSummary;
  created_at: string;
  open_tasks_count?: number;
  tasks?: Task[];
};
