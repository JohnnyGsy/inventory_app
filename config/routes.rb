Rails.application.routes.draw do
  devise_for :users
  
  resources :items
  
  # Сделаем список предметов главной страницей
  root "items#index"
end
