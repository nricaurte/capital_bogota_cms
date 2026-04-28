Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "landing#show"
  get "/landing", to: "landing#show", as: :landing
  get "/pois/:slug", to: "landing#poi", as: :poi_card
  get "/ruta/:slugs", to: "landing#show", as: :shared_route, constraints: { slugs: /[A-Za-z0-9,\-_]+/ }

  namespace :admin do
    root to: "dashboard#index"

    resource :site, only: [ :edit, :update ] do
      collection do
        post :update_tweak
      end
    end
    resources :metrics, except: [ :show ]
    resources :footer_columns, except: [ :show ]
    resources :map_labels, except: [ :show ]
    resources :categories
    resources :pois do
      resources :poi_images, except: [ :show ]
    end
  end
end
