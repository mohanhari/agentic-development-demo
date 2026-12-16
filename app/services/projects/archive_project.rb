module Projects
  # Archives a project. Archiving twice keeps the original archived_at.
  class ArchiveProject
    def self.call(project:)
      new(project: project).call
    end

    def initialize(project:)
      @project = project
    end

    def call
      return project if project.archived?

      project.update!(archived_at: Time.current)
      project
    end

    private

    attr_reader :project
  end
end
