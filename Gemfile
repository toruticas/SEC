source "https://rubygems.org"


# Bundle edge Rails instead: gem "rails", github: "rails/rails"
gem "rails", "~> 5.0.0"
# Use sqlite3 as the database for Active Record
gem "sqlite3"
gem "mysql2"
# Use Puma as the app server
gem "puma", "~> 3.0"
# See https://github.com/rails/execjs#readme for more supported runtimes
gem "therubyracer", platforms: :ruby

# Performance libraries
gem "turbolinks", "~> 5"
gem "jbuilder", "~> 2.5"

# Javascript libraries
gem "coffee-rails", "~> 4.2"
gem "uglifier", ">= 1.3.0"
gem "jquery-rails"

# Design libraries
gem "sass-rails", "~> 5.0"
gem "font-awesome-rails"
gem "less-rails"
gem "twitter-bootstrap-rails"
gem 'photoswipe-rails', '~> 4.1', '>= 4.1.1'

# Others libraries
gem "carrierwave", "~> 1.0" # File upload
gem "figaro"                # Manage secrets configs
gem 'devise'
gem "wysiwyg-rails"
gem "toastr-rails"
gem 'rails-assets-sweetalert2', '~> 5.1.1', source: 'https://rails-assets.org'
gem 'sweet-alert2-rails'

# Tracking
gem 'ahoy_matey'
gem 'groupdate'
gem "chartkick"


# Use Redis adapter to run Action Cable in production
# gem "redis", "~> 3.0"
# Use ActiveModel has_secure_password
# gem "bcrypt", "~> 3.1.7"

# Use Capistrano for deployment
# gem "capistrano-rails", group: :development

group :development, :test do
  # Call "byebug" anywhere in the code to stop execution and get a debugger console
  gem "byebug", platform: :mri
end

group :development do
  # Access an IRB console on exception pages or by using <%= console %> anywhere in the code.
  gem "web-console"
  gem "listen", "~> 3.0.5"
  # Spring speeds up development by keeping your application running in the background. Read more: https://github.com/rails/spring
  # gem "spring"
  # gem "spring-watcher-listen", "~> 2.0.0"
end

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: [:mingw, :mswin, :x64_mingw, :jruby]
