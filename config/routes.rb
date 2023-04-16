Rails.application.routes.draw do
    devise_for :users
    get '/asset', to: 'assets#index'
    post '/asset', to: 'assets#create'
    get 'asset/stream/:id', to: 'assets#stream', as: 'stream'
    get 'asset/download/:id', to: 'assets#download', as: 'download'
    get '*path', to: 'errors#not_found', via: :all
    get '/', to: 'application#template'
end
