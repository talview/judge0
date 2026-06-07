Rails.application.routes.draw do
  root 'home#index'

  # NOTE: the Prometheus /metrics endpoint is served by Rack MIDDLEWARE
  # (Yabeda::Prometheus::Exporter, wired in config/application.rb), NOT a mounted
  # route. In yabeda-prometheus 0.9.1 the Exporter is a subclass of
  # Prometheus::Middleware::Exporter (initialize(app, opts)) — `mount …new` passed
  # 0 args and crashed the API at boot (SRE-3266 incident). Running it as
  # middleware also keeps /metrics OUTSIDE the controller auth chain (auth is a
  # SessionsController before_action), so in-cluster Prometheus scrapes without
  # the public X-Auth-Token. Not exposed via ingress.

  resources :submissions, only: [:index, :show, :create, :destroy], param: :token do
    post 'batch', to: 'submissions#batch_create', on: :collection
    get 'batch', to: 'submissions#batch_show', on: :collection
  end

  resources :languages, only: [:index, :show] do
    get 'all', to: 'languages#all', on: :collection
  end

  resources :statuses, only: [:index]

  get 'system_info', to: 'info#system_info'
  get 'config_info', to: 'info#config_info'
  get 'isolate', to: 'info#isolate'
  get 'about', to: 'info#about'
  get 'version', to: 'info#version'
  get 'license', to: 'info#license'
  get 'statistics', to: 'info#statistics'

  post 'authenticate', to: 'sessions#authenticate'
  post 'authorize', to: 'sessions#authorize'

  get 'workers', to: 'health#workers'
end
