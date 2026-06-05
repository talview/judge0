require "yabeda/prometheus/exporter"

Rails.application.routes.draw do
  root 'home#index'

  # Prometheus scrape endpoint (SRE-3266). Mounted as a Rack app, which is
  # intentionally OUTSIDE the controller auth chain — authentication is a
  # SessionsController `before_action`, so a mounted endpoint bypasses it and
  # in-cluster Prometheus can scrape without the public X-Auth-Token. This is
  # NOT exposed via ingress; it is reachable only inside the cluster.
  mount Yabeda::Prometheus::Exporter.new, at: "/metrics"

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
