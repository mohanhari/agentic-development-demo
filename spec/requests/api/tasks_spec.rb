require "rails_helper"

RSpec.describe "Tasks API", type: :request do
  let(:owner) { create(:user) }
  let(:other_user) { create(:user) }
  let(:project) { create(:project, owner: owner) }

  describe "GET /api/projects/:project_id/tasks" do
    it "lists the project's tasks in creation order" do
      first = create(:task, project: project, title: "First")
      second = create(:task, project: project, title: "Second")

      get "/api/projects/#{project.id}/tasks", headers: auth_headers(other_user)

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body.map { |t| t["id"] }).to eq([ first.id, second.id ])
    end
  end

  describe "POST /api/projects/:project_id/tasks" do
    it "creates a task for the project owner" do
      post "/api/projects/#{project.id}/tasks",
           params: { task: { title: "Ship it" } }, headers: auth_headers(owner), as: :json

      expect(response).to have_http_status(:created)
      expect(project.tasks.pluck(:title)).to eq([ "Ship it" ])
    end

    it "is forbidden for someone who doesn't own the project" do
      post "/api/projects/#{project.id}/tasks",
           params: { task: { title: "Ship it" } }, headers: auth_headers(other_user), as: :json

      expect(response).to have_http_status(:forbidden)
      expect(project.tasks).to be_empty
    end

    it "returns validation errors" do
      post "/api/projects/#{project.id}/tasks",
           params: { task: { title: "" } }, headers: auth_headers(owner), as: :json

      expect(response).to have_http_status(:unprocessable_entity)
      expect(response.parsed_body["errors"]).to include("Title can't be blank")
    end
  end

  describe "PATCH /api/tasks/:id/complete" do
    let(:task) { create(:task, project: project) }

    it "completes the task and records who did it" do
      patch "/api/tasks/#{task.id}/complete", headers: auth_headers(owner)

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body["completed_at"]).to be_present
      expect(task.reload).to be_completed
      expect(task.completed_by).to eq(owner)
    end

    it "is forbidden for someone who doesn't own the project" do
      patch "/api/tasks/#{task.id}/complete", headers: auth_headers(other_user)

      expect(response).to have_http_status(:forbidden)
      expect(task.reload).not_to be_completed
    end

    it "requires a user" do
      patch "/api/tasks/#{task.id}/complete"

      expect(response).to have_http_status(:unauthorized)
    end

    it "returns 404 for a task that doesn't exist" do
      patch "/api/tasks/0/complete", headers: auth_headers(owner)

      expect(response).to have_http_status(:not_found)
    end
  end
end
