class Api::V1::HomeController < Api::V1::AuthenticatedController
    def index
        render json: {message: "Hello World"}
    end

    def create
        file = params[:medium][:file]
        @medium = Medium.new
        @medium.file = file
        @medium.save
    end

       #required params
    def medium_params
        params.require(:medium).permit(file: [])
    end
end

