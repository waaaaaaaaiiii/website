Rails.application.routes.draw do
  # ユーザー認証関連のルーティング
  devise_for :users
  resources :users, only: [:show]

  # TweetsとLikes、Tagsのルーティングをまとめて管理
  resources :tweets do
    resource :likes, only: [:create, :destroy]
  end
  resources :tags, only: [:create]

  # ルートページを'tweets#index'に設定
  root 'tweets#index'
  
  # health check
  get "up" => "rails/health#show", as: :rails_health_check
end