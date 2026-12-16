module Api
  class ProjectsController < BaseController
    # GET /api/projects
    # Archived projects are hidden unless ?include_archived=true.
    def index
      authorize Project
      projects = policy_scope(Project).includes(:owner).order(:name)
      projects = projects.active unless include_archived?
      open_counts = Task.incomplete.where(project_id: projects.select(:id)).group(:project_id).count

      render json: projects.map { |project|
        ProjectSerializer.new(project, open_tasks_count: open_counts.fetch(project.id, 0)).as_json
      }
    end

    # GET /api/projects/:id
    def show
      project = Project.includes(:owner, :tasks).find(params[:id])
      authorize project

      render json: ProjectSerializer.new(project, include_tasks: true).as_json
    end

    # POST /api/projects
    def create
      project = current_user.owned_projects.new(project_params)
      authorize project

      if project.save
        render json: ProjectSerializer.new(project).as_json, status: :created
      else
        render_errors(project)
      end
    end

    # PATCH /api/projects/:id/archive
    def archive
      project = Project.find(params[:id])
      authorize project

      Projects::ArchiveProject.call(project: project)

      render json: ProjectSerializer.new(project).as_json
    end

    private

    def include_archived?
      ActiveModel::Type::Boolean.new.cast(params[:include_archived]) == true
    end

    def project_params
      params.expect(project: %i[ name description ])
    end
  end
end
