# frozen_string_literal: true

source "https://rubygems.org"

gem "hanami", github: "hanami/hanami", branch: "extend-in-app-view-contexts-only"
gem "hanami-cli", github: "hanami/hanami-cli", branch: "main"

gem "hanami-action", github: "hanami/hanami-action", branch: "main"
gem "hanami-assets", github: "hanami/hanami-assets", branch: "main"
gem "hanami-db", github: "hanami/hanami-db", branch: "main"
gem "hanami-router", github: "hanami/hanami-router", branch: "main"
gem "hanami-view", github: "hanami/hanami-view", branch: "main"

gem "cogger"
gem "dry-types", "~> 1.7"
gem "dry-operation", ">= 1.0.1"
gem "dry-validation"
gem "puma"
gem "rake"
gem "sqlite3"

group :development do
  gem "hanami-webconsole", github: "hanami/hanami-webconsole", branch: "main"
end

group :development, :test do
  gem "dotenv"
  gem "rouge" # For syntax highlighting SQL logs with default (Dry Logger) logger
end

group :cli, :development do
  gem "hanami-reloader", github: "hanami/hanami-reloader", branch: "main"
end

group :cli, :development, :test do
  gem "hanami-rspec", github: "hanami/hanami-rspec", branch: "main"
end

group :test do
  # Database
  gem "database_cleaner-sequel"

  # Web integration
  gem "capybara"
  gem "rack-test"
end
