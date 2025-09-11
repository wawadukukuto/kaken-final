Rails.application.routes.draw do
  get "menu/index"
  get "home/top"=>"home#top"
  get "/"=>"home#top"
  devise_for :users
  get "menu/committee"=>"menu#committee"
  resources :books, only: [:index, :new, :create, :destroy]
  
  

end
