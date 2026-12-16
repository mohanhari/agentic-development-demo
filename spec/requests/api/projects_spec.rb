require "rails_helper"

RSpec.describe "Projects API", type: :request do
  let(:user) { create(:user) }

  describe "GET /api/projects" do
    it "lists projects alphabetically with their open task counts" do
      beta = create(:project, name: "Beta")
      alpha = create(:project, name: "Alpha")
      create_list(:task, 2, project: alpha)
      create(:task, :completed, project: alpha)

      get "/api/projects", headers: auth_headers(user)

      expect(response).to have_http_status(:ok)
      body = response.parsed_body
      expect(body.map { |p| p["id"] }).to eq([ alpha.id, beta.id ])
      expect(body.first["open_tasks_count"]).to eq(2)
      expect(body.last["open_tasks_count"]).to eq(0)
    end

    it "requires a user" do
      get "/api/projects"

      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe "GET /api/projects/:id" do
    it "returns the project with its tasks and owner" do
      project = create(:project)
      task = create(:task, project: project)

      get "/api/projects/#{project.id}", headers: auth_headers(user)

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body["owner"]["id"]).to eq(project.owner_id)
      expect(response.parsed_body["tasks"].map { |t| t["id"] }).to eq([ task.id ])
    end
  end

  describe "POST /api/projects" do
    it "creates a project owned by the current user" do
      post "/api/projects",
           params: { project: { name: "New thing" } }, headers: auth_headers(user), as: :json

      expect(response).to have_http_status(:created)
      expect(Project.last.owner).to eq(user)
    end
  end
end
