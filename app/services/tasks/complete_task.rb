module Tasks
  # Marks a task as done. Completing an already-completed task is a no-op,
  # so the original completion time and user are kept.
  class CompleteTask
    def self.call(task:, user:)
      new(task: task, user: user).call
    end

    def initialize(task:, user:)
      @task = task
      @user = user
    end

    def call
      return task if task.completed?

      task.update!(completed_at: Time.current, completed_by: user)
      task
    end

    private

    attr_reader :task, :user
  end
end
