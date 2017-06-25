Rails.application.routes.draw do
  root to: "general#current_edition"

  devise_for :admins, controllers: {
    sessions: "admins/sessions",
    passwords: "admins/passwords",
    registrations: "admins/registrations"
  }

  get "about", to: "general#information"
  get "blog", to: "general#blog"
  get "partners", to: "general#partners"
  get "previous", to: "general#previous_editions"
  get "schedule", to: "general#events"

  get "admin", to: "general#dashboard"

  resources :articles

  scope "/admin" do
    resources :users
    resources :editions do
      resources :edition_images
      resources :events
      resources :information
      resources :partners

      member do
        post "upload_image"
        delete "upload_image/:img_id", to: "editions#remove_image"

        post "upload_supporter"
        delete "upload_supporter/:img_id", to: "editions#remove_supporter"
      end
    end
  end
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
