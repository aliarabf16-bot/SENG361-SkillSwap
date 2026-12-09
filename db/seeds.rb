ahmed = Student.find_or_create_by!(email: "ahmed@example.com") do |s|
  s.name = "Ahmed"
end

sara = Student.find_or_create_by!(email: "sara@example.com") do |s|
  s.name = "Sara"
end

omar = Student.find_or_create_by!(email: "omar@example.com") do |s|
  s.name = "Omar"
end

nora = Student.find_or_create_by!(email: "nora@example.com") do |s|
  s.name = "Nora"
end

ruby_skill = Skill.find_or_create_by!(
  student: ahmed,
  name: "Ruby Programming"
) do |s|
  s.description = "Learn Ruby programming basics."
end

Skill.find_or_create_by!(
  student: sara,
  name: "Web Design"
) do |s|
  s.description = "Learn HTML and CSS."
end

Skill.find_or_create_by!(
  student: omar,
  name: "Database Design"
) do |s|
  s.description = "Learn SQL and database relationships."
end

request = HelpRequest.find_or_create_by!(
  student: nora,
  topic: "Ruby Programming"
) do |r|
  r.description = "I need help learning Ruby."
  r.status = "Open"
end

HelpRequest.find_or_create_by!(
  student: ahmed,
  topic: "Web Design"
) do |r|
  r.description = "I need help with CSS."
  r.status = "Open"
end

LearningSession.find_or_create_by!(
  skill: ruby_skill,
  help_request: request
) do |s|
  s.scheduled_at = 1.day.from_now
  s.status = "Scheduled"
end

request.update!(status: "Matched")

puts "SkillSwap demo data created successfully!"