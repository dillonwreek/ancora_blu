class Api::V1::AuthenticatedController < ActionController::Base
    skip_before_action :verify_authenticity_token
    before_action :authenticate

    attr_reader :current_user

    def authenticate
        authenticate_user_with_token || handle_bad_authentication
    end

    private
    def authenticate_user_with_token
        authenticate_with_http_token do |token, options| 
            token
            @current_api_token = ApiToken.where(active: true).find_by(token: token)
            @current_user = @current_api_token&.user
        end
    end

    def handle_bad_authentication
        render json: :error, status: :unauthorized
    end
end