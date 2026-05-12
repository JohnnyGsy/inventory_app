Rails.application.routes.draw do
  devise_for :users, skip: [:registrations, :passwords]

  devise_scope :user do
    get '/users/sign_out' => 'devise/sessions#destroy'
  end
  
  resources :items
  root "items#index"
end
