source "https://rubygems.org"

gem "rails", "~> 8.1.3"

# Asset pipeline
gem "propshaft"

# Database
gem "pg", "~> 1.1"

# Server
gem "puma", ">= 5.0"

# JavaScript / Hotwire
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"

# JSON builder
gem "jbuilder"

# Assets / images
gem "image_processing", "~> 1.2"

# Cache / jobs / cable (Rails 8 default stack)
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Boot speed
gem "bootsnap", require: false

# Deploy tools (optionnel mais Rails default)
gem "kamal", require: false
gem "thruster", require: false

# Authentification
gem "devise"

# Front-end styling
gem "bootstrap", "~> 5.3"
gem "sassc-rails"

# Environment variables
gem "dotenv-rails"

# Debugging (dev/test only)
group :development, :test do
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"
  gem "faker"
  gem "bundler-audit", require: false
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
end

# Development tools
group :development do
  gem "web-console"
  gem "letter_opener"
end

# Testing tools
group :test do
  gem "capybara"
  gem "selenium-webdriver"
end

# Windows timezone support
gem "tzinfo-data", platforms: %i[windows jruby]