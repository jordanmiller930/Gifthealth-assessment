# Gemfile
source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby "3.2.0"

gem "rails", "~> 7.0.0"
gem "rake"

group :test do
  gem "rspec", "~> 3.12"
  gem "rspec-rails", "~> 6.0"
  gem "factory_bot", "~> 6.2"
  gem "factory_bot_rails", "~> 6.2"
end

group :development, :test do
  gem "pry", "~> 0.14"
end
