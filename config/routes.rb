Rails.application.routes.draw do
    devise_for :users, controllers: { sessions: 'users/sessions' }
    resources :media, only: [:new, :create, :index]
      

    #bot routes
    post '/', to: 'errors#fuck_you'
    post '/HNAP1', to: 'errors#fuck_you', via: :all
    get 'dispatch.asp', to: 'errors#fuck_you', via: :all
    get '/boaform/admin/formLogin', to: 'errors#fuck_you', via: :all
    post '/boaform/admin/formLogin', to: 'errors#fuck_you', via: :all



    #Main routes
    get '/', to: 'application#template'
    get '/uploads/*path', to: 'errors#direct_access', via: :all
    get '/upload', to: 'media#index'
    post '/media/create', to: 'media#create'
    get '/stream/:id', to: 'media#stream_page'
    get '/media/:id/stream', to: 'media#stream_file', as: 'stream_medium'
    get '/media/:id/download', to: 'media#download_medium', as: 'download_medium'
    get '/playlist', to: 'media#playlist'
    get '/shared/media', to: 'private_files#shared_media', as: 'shared_media'

    #Private routes
    get '/private/media', to: 'private_files#index'
    post '/private/media/create', to: 'private_files#create'
    get '/private/encrypted/stream/:id', to: 'private_files#stream_page'
    get '/private/encrypted/media/:id/stream', to: 'private_files#stream_file', as: 'stream_private_medium'
    get '/private/media/:id/download', to: 'private_files#download_medium', as: 'download_private_medium'
    get '/private/playlist', to: 'private_files#playlist', as: 'private_playlist'

    #Famiglia routes
    get '/famiglia', to: 'famiglia_files#index'
    post '/famiglia/create', to: 'famiglia_files#create'
    get '/famiglia/stream/:id', to: 'famiglia_files#stream_page'
    get '/famiglia/:id/stream', to: 'famiglia_files#stream_file', as: 'stream_famiglia_medium'
    get '/famiglia/:id/download', to: 'famiglia_files#download_medium', as: 'download_famiglia_medium'
    get '/famiglia/playlist', to: 'famiglia_files#playlist'

    #Bisca routes
    get '/bisca', to: 'bisca_files#index'
    post '/bisca/create', to: 'bisca_files#create'
    get 'bisca/stream/:id', to: 'bisca_files#stream_page'
    get 'bisca/:id/stream', to: 'bisca_files#stream_file', as: 'stream_bisca_medium'
    get 'bisca/:id/download', to: 'bisca_files#download_medium', as: 'download_bisca_medium'
    get '/bisca/playlist', to: 'bisca_files#playlist'

    #playlist routes
    get 'my/playlist', to: 'playlists#index'
    get 'my/playlist/:id', to: 'playlists#show', as: 'playlist_show'
    post 'my/playlist/create', to: 'playlists#create', as: 'playlist_create'
    get 'my/playlist/:id/add_media', to: 'playlists#choose_media', as: 'add_media'
    patch 'my/playlist/:id', to: 'playlists#update', as: 'playlist_update'
    get 'my/playlist/:id/choose_users', to: 'playlists#choose_users', as: 'choose_users'
    patch 'my/playlist/choose_users/:id', to: 'playlists#update_users', as: 'update_users'

    #shared_links routes
    get 'shared_links', to: 'shared_links#index', as: 'shared_links'
    post 'shared_links', to: 'shared_links#create', as: 'shared_links_create'
    get 'shared_link/:id', to: 'shared_links#show', as: 'shared_link'
    get 'shared_link/:id/download/:medium_id', to: 'shared_links#download', as: 'shared_link_download'
    
    namespace :api do
        namespace :v1 do
            defaults format: :json do
                get "/home/index", to: "home#index"
                post "/home/create", to: "home#create"
            end
        end
    end
    get '*path', to: 'errors#not_found', via: :all
    post '*path', to: 'errors#not_found', via: :all

    
end


