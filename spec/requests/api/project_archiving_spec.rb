require "rails_helper"

RSpec.describe "Project archiving", type: :request do
  let(:owner) { create(:user) }
  let(:other_user) { create(:user) }
  let(:project) { create(:project, owner: owner) }

  describe "PATCH /api/projects/:id/archive" do
    it "archives the project for its owner" do
      patch "/api/projects/#{project.id}/archive", headers: auth_headers(owner)

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body["archived_at"]).to be_present
      expect(project.reload).to be_archived
    end

    it "is forbidden for someone who doesn't own the project" do
      patch "/api/projects/#{project.id}/archive", headers: auth_headers(other_user)

      expect(response).to have_http_status(:forbidden)
      expect(project.reload).not_to be_archived
    end

    it "requires a user" do
      patch "/api/projects/#{project.id}/archive"

      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe "GET /api/projects" do
    let!(:active) { create(:project, name: "Active") }
    let!(:archived) { create(:project, name: "Archived", archived_at: 1.day.ago) }

    it "hides archived projects by default" do
      get "/api/projects", headers: auth_headers(owner)

      expect(response.parsed_body.map { |p| p["id"] }).to eq([ active.id ])
    end

    it "includes archived projects when asked" do
      get "/api/projects", params: { include_archived: "true" }, headers: auth_headers(owner)

      expect(response.parsed_body.map { |p| p["id"] }).to contain_exactly(active.id, archived.id)
    end
  end
end
