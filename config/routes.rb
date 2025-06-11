Rails.application.routes.draw do
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"

  get 'hello/index' => 'hello#index'
  get 'hello/link' => 'hello#link'
  get 'hello/link2' => 'hello#link2'
  get 'hello/link3' => 'hello#link3'
  get 'hello/link4' => 'hello#link4'
  get 'hello/link5' => 'hello#link5'
  get 'hello/link6' => 'hello#link6'
  get 'hello/link7' => 'hello#link7'
  get 'hello/link8' => 'hello#link8'
  get 'hello/link9' => 'hello#link9'
  get 'hello/link10' => 'hello#link10'
  get 'hello/link11' => 'hello#link11'
  get 'hello/link12' => 'hello#link12'
  get 'hello/link13' => 'hello#link13'
  get 'hello/link14' => 'hello#link14'
  get 'hello/link15' => 'hello#link15'
  get 'hello/link16' => 'hello#link16'
  get 'hello/link17' => 'hello#link17'
  get 'hello/link18' => 'hello#link18'
  get 'hello/link19' => 'hello#link19'
  get 'hello/link20' => 'hello#link20'
  get 'hello/link21' => 'hello#link21'
  get 'hello/link22' => 'hello#link22'
  get 'hello/link23' => 'hello#link23'
  get 'hello/link24' => 'hello#link24'
  root 'hello#index'
  get 'tweets/:tweet_id/likes' => 'likes#create'
  get 'tweets/:tweet_id/likes/:id' => 'likes#destroy'
  resources :tweets do
    resources :likes, only: [:create, :destroy]
    resources :comments, only: [:create]
end
end