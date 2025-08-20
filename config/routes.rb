Rails.application.routes.draw do
  devise_for :users
  resources :users, only: [:show]

  resources :tweets
  
  # health check
  get "up" => "rails/health#show", as: :rails_health_check

  # tweetsリソースのルーティング
  resources :tweets do
    resources :likes, only: [:create, :destroy]
  end

  resources :tags, only: [:create]

  # ルートページを'tweets#index'に設定
  root 'tweets#index'
  # config/routes.rb

post '/tweets/:tweet_id/likes', to: 'likes#create'
delete '/tweets/:tweet_id/likes/:id', to: 'likes#destroy'
end