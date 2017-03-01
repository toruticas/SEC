Rails.application.routes.draw do
  root to: "editions#last"
  get "partners", to: "partners#last"
  get "about", to: "information#last"

  resources :editions do
    resources :partners
    resources :information
  end
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
