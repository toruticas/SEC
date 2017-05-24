Rails.application.routes.draw do
  devise_for :admins
  root to: "general#current_edition"

  get "about", to: "general#information"
  get "blog", to: "general#blog"
  get "partners", to: "general#partners"
  get "previous", to: "general#previous_editions"
  get "schedule", to: "general#events"

  get "admin", to: "general#dashboard"

  resources :articles

  scope '/admin' do
    resources :editions do
      resources :events
      resources :information
      resources :partners
    end
  end
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
