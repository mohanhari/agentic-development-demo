require "rails_helper"

RSpec.describe ProjectPolicy do
  let(:owner) { create(:user) }
  let(:project) { create(:project, owner: owner) }

  it "lets the owner archive the project" do
    expect(described_class.new(owner, project).archive?).to be(true)
  end

  it "stops anyone else archiving it" do
    expect(described_class.new(create(:user), project).archive?).to be(false)
  end
end
