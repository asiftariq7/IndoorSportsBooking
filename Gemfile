# frozen_string_literal: true

source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '3.2.2'

# Rails framework
gem 'rails', '~> 7.0.8', '>= 7.0.8.7'

# Asset pipeline
gem 'sprockets-rails'

# Use SQLite3 as the default development/test database
gem 'sqlite3', '~> 1.4'

# Use Puma web server
gem 'puma', '~> 5.0'

# Build JSON APIs
gem 'jbuilder'

# File uploads and processing
gem 'cloudinary'
gem 'image_processing'

# Authentication
gem 'devise'

# Database (MySQL for production or optional)
gem 'mysql2', '>= 0.5.3'

# Pagination
gem 'kaminari'

# AJAX support (Rails UJS)
gem 'jquery-rails'

# Environment variables
gem 'dotenv-rails', groups: %i[development test]

# Windows only: time zone data
gem 'tzinfo-data', platforms: %i[mingw mswin x64_mingw jruby]

# Speeds up boot time
gem 'bootsnap', require: false

# Optional: Sass for CSS (uncomment if needed)
# gem "sassc-rails"

group :development, :test do
  # Debugging
  gem 'debug', platforms: %i[mri mingw x64_mingw]

  # Testing
  gem 'capybara'
  gem 'rspec-rails'
  gem 'selenium-webdriver'
end

group :development do
  # Web console on exceptions pages
  gem 'web-console'

  # Optional speed profiler
  # gem "rack-mini-profiler"

  # Optional spring for faster commands
  # gem "spring"
end
