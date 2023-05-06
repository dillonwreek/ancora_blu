class ApplicationController < ActionController::Base
    protect_from_forgery with: :exception
    before_action :authenticate_user!
    before_action :log_request_host

    def template
        render template: 'layouts/home'
    end



    protected

    def handle_unverified_request
        super
            rescue ActionController::InvalidAuthenticityToken
            render json: { error: 'THE GAME' }, status: :unauthorized
    end


    private
  
    def log_request_host
      puts "Request host: #{request.host}"
    end
    
end
