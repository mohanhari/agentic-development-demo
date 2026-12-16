require "rails_helper"

RSpec.describe Tasks::CompleteTask do
  let(:user) { create(:user) }

  it "sets completed_at and completed_by" do
    task = create(:task)

    described_class.call(task: task, user: user)

    expect(task.reload.completed_at).to be_within(5.seconds).of(Time.current)
    expect(task.completed_by).to eq(user)
  end

  it "keeps the original completion when the task is already done" do
    original_time = 3.days.ago.change(usec: 0)
    task = create(:task, completed_at: original_time)

    described_class.call(task: task, user: user)

    expect(task.reload.completed_at).to eq(original_time)
    expect(task.completed_by).to be_nil
  end
end
