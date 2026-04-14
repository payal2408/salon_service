Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :salons do
        resources :services,      only: [:index, :show, :create, :update, :destroy]
        resources :staff_members, only: [:index, :show, :create, :update, :destroy]

        member do
          get :summary   # returns salon + services + staff snapshot
        end
      end

      # Category listing for service catalogue
      get 'categories', to: 'categories#index'
    end
  end

  get '/health', to: proc { [200, {}, [{ status: 'ok', service: 'salon_service' }.to_json]] }
end
