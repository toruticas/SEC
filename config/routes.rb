Rails.application.routes.draw do
  devise_for :admins
  root to: "general#current_edition"

  get "about", to: "general#information"
  get "partners", to: "general#partners"
  get "previous", to: "general#previous_editions"
  get "schedule", to: "general#events"

  resources :articles
  resources :editions do
    resources :events
    resources :information
    resources :partners
  end
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
