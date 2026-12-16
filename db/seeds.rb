# Demo data. Safe to run more than once.
# Asha (id 1) owns two projects; Ben (id 2) owns one. The React app lets you
# switch between them to see authorization in action.

asha = User.find_or_create_by!(email: "asha@example.com") { |u| u.name = "Asha" }
ben  = User.find_or_create_by!(email: "ben@example.com")  { |u| u.name = "Ben" }

{
  [ "Website redesign", "New marketing site and pricing page", asha ] => [
    [ "Audit current pages", true ],
    [ "Draft new information architecture", true ],
    [ "Build pricing page", false ],
    [ "Set up redirects", false ]
  ],
  [ "Mobile app v2", "Offline mode and push notifications", asha ] => [
    [ "Spike: offline storage options", true ],
    [ "Push notification permissions flow", false ],
    [ "Beta test plan", false ]
  ],
  [ "Data warehouse migration", "Move reporting off the old cluster", ben ] => [
    [ "Inventory existing reports", false ],
    [ "Pick ETL tool", false ]
  ]
}.each do |(name, description, owner), tasks|
  project = Project.find_or_create_by!(name: name) do |p|
    p.description = description
    p.owner = owner
  end

  tasks.each do |title, done|
    project.tasks.find_or_create_by!(title: title) do |t|
      if done
        t.completed_at = 2.days.ago
        t.completed_by = owner
      end
    end
  end
end

puts "Seeded #{User.count} users, #{Project.count} projects, #{Task.count} tasks."
