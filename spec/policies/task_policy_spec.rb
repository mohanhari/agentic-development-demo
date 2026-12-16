require "rails_helper"

RSpec.describe TaskPolicy do
  let(:owner) { create(:user) }
  let(:task) { create(:task, project: create(:project, owner: owner)) }

  it "lets the project owner complete tasks" do
    expect(described_class.new(owner, task).complete?).to be(true)
  end

  it "stops anyone else completing tasks" do
    expect(described_class.new(create(:user), task).complete?).to be(false)
  end
end
