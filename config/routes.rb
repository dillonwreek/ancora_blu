Rails.application.routes.draw do
    devise_for :users
    resources :media, only: [:new, :create, :index]
    get 'upload', to: 'media#index'
    post 'media/create', to: 'media#create'
    get '/media/:id/stream', to: 'media#stream', as: 'stream_medium'
    get '/media/:id/download', to: 'media#download', as: 'download_medium'
    get '/media/:id/playmusic', to: 'media#playmusic', as: 'playmusic_medium'
    get '/media/:id/playmovie', to: 'media#playmovie', as: 'playmovie_medium'
    get '/playlist', to: 'media#playlist'
    get '/playall', to: 'media#playall', as: 'playall_medium'
    get '*path', to: 'errors#not_found', via: :all
    get '/', to: 'application#template'
end
