source 'https://rubygems.org'

gem 'rails', '~> 5.0'
gem 'pg', '~> 1.2.2'

gem 'active_model_serializers', '~> 0.10.10'
gem 'enumerations', '~> 2.3.3'
gem 'httparty', '~> 0.17.3'
gem 'pry-byebug', '~> 3.9.0'
gem 'pry-rails', '~> 0.3.9'
gem 'puma', '~> 4.3.5'
gem 'rack-cors', '~> 1.1.1'
gem 'resque', '~> 2.0.0'
gem 'resque-scheduler', '~> 4.4'
gem 'will_paginate', '~> 3.2.1'

# Prometheus metrics (SRE-3266). Pinned to lines that still support
# Ruby 2.7.8 / Rails 5.2 — newer yabeda majors require Ruby 3.x. If `bundle`
# fails to resolve these on the bookworm image, drop yabeda-rails and
# yabeda-puma-plugin first (core submission/isolate metrics live in
# yabeda + the custom group and do not depend on them).
gem 'prometheus-client', '~> 4.2'
gem 'yabeda', '~> 0.12.0'
gem 'yabeda-prometheus', '~> 0.9.1'
gem 'yabeda-rails', '~> 0.9.0'
gem 'yabeda-puma-plugin', '~> 0.7.0'

group :development do
  gem 'annotate', '~> 3.0.3'
  gem 'listen', '~> 3.2.1'
end