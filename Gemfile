source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '~> 3.2.0'

# Rails 8 ships Propshaft and import maps. Stylesheets already compile through
# Sprockets, so this app stays on the last 7.2 release.
gem 'rails', '~> 7.2.4'
gem 'puma', '~> 8.1'
gem 'sass-rails', '~> 6.0'
# Rails 7 no longer depends on Sprockets. Stylesheets and scripts still use it.
gem 'sprockets-rails', '~> 3.5'
gem 'turbolinks', '~> 5'
gem 'jbuilder', '~> 2.7'
gem 'bcrypt', '~> 3.1'

gem 'pg', '~> 1.5'

gem 'aws-sdk-s3', '~> 1.0'

gem 'bootsnap', '>= 1.18.3', require: false

gem 'tzinfo-data', platforms: [:mingw, :mswin, :x64_mingw, :jruby]

gem 'haml', '~> 7.2'

group :development, :test do
  gem 'byebug', platforms: [:mri, :mingw, :x64_mingw]
  gem 'rspec-rails', '~> 8.1'
end

group :development do
  # 4.3 requires Rails 8.
  gem 'web-console', '~> 4.2.1'
  gem 'listen', '~> 3.5'
  gem 'dotenv-rails'
end

group :test do
  gem 'capybara', '~> 3.40'
  gem 'selenium-webdriver', '~> 4.11'
  gem 'cucumber-rails', '~> 4.1', require: false
  gem 'database_cleaner-active_record', '~> 2.2'
  gem 'rails-controller-testing'
  gem 'sqlite3', '~> 2.1'
end
