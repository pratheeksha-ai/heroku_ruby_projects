# Seed Data for Vox | Secure Online Voting

puts "Cleaning database..."
Vote.destroy_all
Candidate.destroy_all
Poll.destroy_all
User.destroy_all

puts "Creating Admin..."
admin = User.create!(
  email: "admin@example.com",
  password: "password123",
  role: :admin,
  approved: true
)
puts "Admin created: admin@example.com / password123"

puts "Creating Voters..."
voter1 = User.create!(
  email: "voter1@example.com",
  password: "password123",
  role: :user,
  approved: true
)
voter2 = User.create!(
  email: "voter2@example.com",
  password: "password123",
  role: :user,
  approved: false
)
puts "Approved voter: voter1@example.com / password123"
puts "Pending voter: voter2@example.com / password123"

puts "Creating Polls..."
poll1 = Poll.create!(
  title: "City Center Modernization",
  description: "Cast your vote for the preferred architectural style for the new city center renovation project. We want to ensure the heart of our city reflects the community's vision.",
  status: :active
)

poll2 = Poll.create!(
  title: "Community Park Features",
  description: "Which of these features should be prioritized in the upcoming community park expansion? Your input will help us allocate budget effectively.",
  status: :active
)

puts "Creating Candidates..."
["Futuristic Glass", "Classic Stone", "Eco-Friendly Green"].each do |name|
  poll1.candidates.create!(name: name)
end

["Swimming Pool", "Dog Park", "Outdoor Gym", "Amphitheater"].each do |name|
  poll2.candidates.create!(name: name)
end

puts "Simulating Votes..."
# Voter 1 votes for poll 1
poll1.votes.create!(user: voter1, candidate: poll1.candidates.first)

puts "Seeds finished successfully!"
