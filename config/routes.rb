Rails.application.routes.draw do
  devise_for :users

  root "polls#index"

  resources :polls, only: [:index, :show] do
    resources :votes, only: [:create]
  end

  namespace :admin do
    get "users/index"
    get "dashboard/index"
    get "dashboard", to: "dashboard#index"
    resources :users, only: [:index, :update]
    resources :polls do
      resources :candidates, shallow: true
    end
  end

  namespace :api do
    namespace :v1 do
      get "polls/index"
      get "polls/show"
      get "polls/results"
      resources :polls, only: [:index, :show] do
        get :results, on: :member
      end
    end
  end
end
