Rails.application.routes.draw do
    devise_for :users
    resources :media, only: [:new, :create, :index]
    get '/uploads/*path', to: 'errors#direct_access', via: :all
    get '/upload', to: 'media#index'
    post '/media/create', to: 'media#create'
    get '/stream/:id', to: 'media#stream_page'
    get '/media/:id/stream', to: 'media#stream_file', as: 'stream_medium'
    get '/media/:id/download', to: 'media#download_medium', as: 'download_medium'
    get '/private/media', to: 'private_files#index'
    post 'private/media/create', to: 'private_files#create'
    get '/private/encrypted/stream/:id', to: 'private_files#stream_page'
    get 'playlist', to: 'media#playlist'
    get '/', to: 'application#template'
    
    namespace :api do
        namespace :v1 do
            defaults format: :json do
                get "/home/index", to: "home#index"
                post "/home/create", to: "home#create"
            end
        end
        get '*path', to: 'errors#not_found', via: :all
    end
    get '*path', to: 'errors#not_found', via: :all
    
end


