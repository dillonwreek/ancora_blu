Rails.application.routes.draw do
    get '/asset', to: 'assets#index'
    post '/asset', to: 'assets#create'
    get 'stream/:id', to: 'assets#stream', as: 'stream'
    get 'download/:id', to: 'assets#download', as: 'download'
    get '*path', to: 'errors#not_found', via: :all
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
end
