Rails.application.routes.draw do
    get '/asset', to: 'assets#index'
    post '/asset', to: 'assets#create'
    get 'stream/:filename', to: 'assets#stream', as: 'stream'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"
end
