module Api
  class TasksController < BaseController
    # GET /api/projects/:project_id/tasks
    def index
      project = Project.find(params[:project_id])
      authorize project, :show?

      render json: project.tasks.order(:created_at).map { |task| TaskSerializer.new(task).as_json }
    end

    # POST /api/projects/:project_id/tasks
    def create
      project = Project.find(params[:project_id])
      task = project.tasks.new(task_params)
      authorize task

      if task.save
        render json: TaskSerializer.new(task).as_json, status: :created
      else
        render_errors(task)
      end
    end

    # PATCH /api/tasks/:id/complete
    #
    # This is the reference pattern for "state change" endpoints:
    # find the record, authorize it, call a service object, render the serializer.
    def complete
      task = Task.find(params[:id])
      authorize task

      Tasks::CompleteTask.call(task: task, user: current_user)

      render json: TaskSerializer.new(task).as_json
    end

    private

    def task_params
      params.expect(task: %i[ title ])
    end
  end
end
