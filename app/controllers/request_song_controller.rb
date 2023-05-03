class RequestSongController < ApplicationController
    before_action :authenticate_user!
    before_action :require_allowed_email

    def index
    end

    def script
        @url = params[:url]
        @user=current_user
        @token=@user.api_tokens.first.token
        SongRequestJob.perform_later(@user, @url, @token)
    end


end
