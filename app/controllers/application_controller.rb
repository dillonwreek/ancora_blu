class ApplicationController < ActionController::Base
    before_action :configure_permitted_parameters, if: :devise_controller?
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

    def configure_permitted_parameters
        devise_parameter_sanitizer.permit(:sign_up, keys: [:name])
        devise_parameter_sanitizer.permit(:account_update, keys: [:name])
    end

    private
  
    def log_request_host
        puts "ao"
        Rails.logger.info("Request host: #{request.host}")
    end
    
end
