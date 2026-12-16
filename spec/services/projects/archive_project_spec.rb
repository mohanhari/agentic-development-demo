require "rails_helper"

RSpec.describe Projects::ArchiveProject do
  it "sets archived_at" do
    project = create(:project)

    described_class.call(project: project)

    expect(project.reload.archived_at).to be_within(5.seconds).of(Time.current)
  end

  it "keeps the original archived_at when already archived" do
    original_time = 2.days.ago.change(usec: 0)
    project = create(:project, archived_at: original_time)

    described_class.call(project: project)

    expect(project.reload.archived_at).to eq(original_time)
  end
end
