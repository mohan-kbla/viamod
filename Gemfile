source "https://rubygems.org"

gem "rails", "8.1.3.1"
gem "propshaft", "1.3.2"

# Local DB is SQLite3 to bypass GCC compiler requirements on Ubuntu Core
gem "sqlite3", "2.9.5"
gem "puma", "8.0.2"

# Hotwire / Frontend
gem "importmap-rails", "2.2.3"
gem "turbo-rails", "2.0.23"
gem "stimulus-rails", "1.3.4"
gem "jbuilder", "2.15.1"

# Auth and Authorization
gem "bcrypt", "3.1.22"
gem "devise", "5.0.4"
gem "pundit", "2.5.2"

# Pagination and Search
gem "kaminari", "1.2.2"
gem "ransack", "4.4.1"
gem "friendly_id", "5.5.1"

# Environment and Jobs
gem "dotenv-rails", "3.2.0"
gem "sidekiq", "8.1.6"

# Active Job & Caching backends (Rails 8 defaults)
gem "solid_cache", "1.0.10"
gem "solid_queue", "1.4.0"

# Boot time caching
gem "bootsnap", "1.24.6", require: false

# Deploy and Server
gem "kamal", "2.12.0", require: false
gem "thruster", "0.1.23", require: false

# Image processing
gem "image_processing", "1.14.0"
gem "roo"

# Build tools & environment requirements
gem "erb", "6.0.4"
gem "rdoc", "8.0.0"
gem "irb", "1.18.0"

# Production Database (skip local compilation)
group :production do
  gem "mysql2", "0.5.7"
end

group :development, :test do
  gem "debug", "1.11.1", require: "debug/prelude"
  gem "bundler-audit", "0.9.3", require: false
  gem "brakeman", "8.0.5", require: false
  gem "rubocop-rails-omakase", "1.1.0", require: false
end

group :development do
  gem "web-console", "4.3.0"
end

group :test do
  gem "capybara", "3.40.0"
  gem "selenium-webdriver", "4.46.0"
end
