class TaskSerializer
  def initialize(task)
    @task = task
  end

  def as_json(*)
    {
      id: task.id,
      project_id: task.project_id,
      title: task.title,
      completed_at: task.completed_at,
      completed_by_id: task.completed_by_id
    }
  end

  private

  attr_reader :task
end
