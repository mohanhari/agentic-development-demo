class ProjectSerializer
  def initialize(project, open_tasks_count: nil, include_tasks: false)
    @project = project
    @open_tasks_count = open_tasks_count
    @include_tasks = include_tasks
  end

  def as_json(*)
    data = {
      id: project.id,
      name: project.name,
      description: project.description,
      owner: { id: project.owner.id, name: project.owner.name },
      created_at: project.created_at,
      archived_at: project.archived_at
    }
    data[:open_tasks_count] = open_tasks_count unless open_tasks_count.nil?
    if include_tasks
      data[:tasks] = project.tasks.sort_by(&:created_at).map { |task| TaskSerializer.new(task).as_json }
    end
    data
  end

  private

  attr_reader :project, :open_tasks_count, :include_tasks
end
