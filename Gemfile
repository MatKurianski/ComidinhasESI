source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '~> 4.0.0'

# Ruby 4 needs Rails 8. Sprockets stays; Propshaft is only the default for new apps.
gem 'rails', '~> 8.1.4'
gem 'puma', '~> 8.1'
gem 'sass-rails', '~> 6.0'
# Rails no longer depends on Sprockets. Stylesheets and scripts still use it.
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
  # 4.2.1 still loads on Rails 8.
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
