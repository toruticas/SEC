Rails.application.routes.draw do
  root to: "editions#last"

  get "about", to: "information#last"
  get "schedule", to: "events#last"
  get "partners", to: "partners#last"
  get "previous", to: "editions#previous"

  resources :editions do
    resources :events
    resources :partners
    resources :information
  end
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
