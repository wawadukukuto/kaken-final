Rails.application.routes.draw do
  devise_for :users
  get "menu/index"
  get "home/top"=>"home#top"
  get "/"=>"home#top"

  get "menu/committee"=>"menu#committee"
  resources :books, only: [:index, :new, :create, :destroy]
  
  

end
