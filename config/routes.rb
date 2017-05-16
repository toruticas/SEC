Rails.application.routes.draw do
  devise_for :admins
  root to: "editions#last"

  get "about", to: "information#last"
  get "partners", to: "partners#last"
  get "previous", to: "editions#previous"
  get "schedule", to: "events#last"

  resources :articles
  resources :editions do
    resources :events
    resources :information
    resources :partners
  end
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
