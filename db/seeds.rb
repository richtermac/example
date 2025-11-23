# Create default user
user = User.find_or_create_by!(email: "admin@example.com") do |u|
  u.password = "password123"
  u.password_confirmation = "password123"
end

puts "Created user: #{user.email}"

# Create sample clients
client1 = user.clients.find_or_create_by!(name: "John Smith") do |c|
  c.fiverr_username = "johnsmith_dev"
  c.info = "Regular client for web development projects. Prefers React and Node.js."
  c.chat_history = "Initial contact: Needed help with WordPress site migration.\nFollow-up: Requested ongoing maintenance."
end

client1.emails.find_or_create_by!(address: "john.smith@example.com")
client1.emails.find_or_create_by!(address: "john.work@company.com")
client1.phones.find_or_create_by!(number: "+1 555-123-4567")

client2 = user.clients.find_or_create_by!(name: "Sarah Johnson") do |c|
  c.fiverr_username = "sarahj_design"
  c.info = "E-commerce client. Has multiple Shopify stores."
  c.chat_history = "First project: Shopify theme customization.\nVery satisfied with the work."
end

client2.emails.find_or_create_by!(address: "sarah@ecommerce.com")
client2.phones.find_or_create_by!(number: "+1 555-987-6543")

client3 = user.clients.find_or_create_by!(name: "Tech Startup Inc") do |c|
  c.fiverr_username = "techstartup"
  c.info = "B2B SaaS company looking for ongoing development support."
end

client3.emails.find_or_create_by!(address: "dev@techstartup.io")
client3.emails.find_or_create_by!(address: "cto@techstartup.io")

puts "Created #{user.clients.count} clients"

# Create sample projects
project1 = client1.projects.find_or_create_by!(name: "WordPress Site Migration") do |p|
  p.domain = "johnsmith.com"
  p.info = "Migrate existing WordPress site from shared hosting to VPS."
  p.date_started = Date.new(2024, 1, 15)
  p.date_finished = Date.new(2024, 1, 28)
  p.price = 450.00
  p.tip = 50.00
  p.review_score = 5
  p.chat_history = "Client requested urgent migration due to hosting issues.\nCompleted 2 days ahead of schedule."
  p.position = 1
end

project2 = client1.projects.find_or_create_by!(name: "React Dashboard") do |p|
  p.domain = "dashboard.johnsmith.com"
  p.info = "Build admin dashboard with React and Chart.js"
  p.date_started = Date.new(2024, 2, 1)
  p.date_finished = Date.new(2024, 3, 15)
  p.price = 1200.00
  p.tip = 100.00
  p.review_score = 5
  p.position = 2
end

project3 = client1.projects.find_or_create_by!(name: "Maintenance Contract") do |p|
  p.info = "Ongoing monthly maintenance and support"
  p.date_started = Date.new(2024, 4, 1)
  p.price = 150.00
  p.position = 3
end

project4 = client2.projects.find_or_create_by!(name: "Shopify Theme Customization") do |p|
  p.domain = "sarahshop.myshopify.com"
  p.info = "Custom theme modifications for better product display"
  p.date_started = Date.new(2024, 2, 10)
  p.date_finished = Date.new(2024, 2, 20)
  p.price = 350.00
  p.review_score = 5
  p.position = 1
end

project5 = client2.projects.find_or_create_by!(name: "Email Marketing Integration") do |p|
  p.domain = "sarahshop.myshopify.com"
  p.info = "Integrate Klaviyo with Shopify for email automation"
  p.date_started = Date.new(2024, 3, 1)
  p.date_finished = Date.new(2024, 3, 5)
  p.price = 200.00
  p.tip = 25.00
  p.review_score = 4
  p.position = 2
end

project6 = client3.projects.find_or_create_by!(name: "Landing Page Development") do |p|
  p.domain = "techstartup.io"
  p.info = "Create modern landing page with animations"
  p.date_started = Date.new(2024, 3, 20)
  p.price = 800.00
  p.position = 1
end

total_projects = Project.joins(:client).where(clients: { user_id: user.id }).count
puts "Created #{total_projects} projects"

puts "\nSeed data created successfully!"
puts "Login credentials:"
puts "  Email: admin@example.com"
puts "  Password: password123"
