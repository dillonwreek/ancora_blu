class MediaController < ApplicationController
    before_action :authenticate_user!
    before_action :require_allowed_email

    #initialize variables to use in the index.html.erb
    def index
        @medium = Medium.new
        @mediums = Medium.all.group_by(&:file_type)
    end

    #create a new medium
    def create
        files = params[:medium][:file]
        files.each do |file|
            next if file.blank? || !file.is_a?(ActionDispatch::Http::UploadedFile)
          @medium = Medium.new
          @medium.file = file
          @medium.save
        end
        redirect_to "/media", notice: "Files uploaded successfully"
    end
    #stream a medium
    def stream
        @medium = Medium.find(params[:id])
    end
    
    #Shuffle only the songs mediums in the model and streams them
    def playlist
        @songs=Medium.where(file_type:"song").shuffle
        @playlisturls = @songs.map { |medium| medium.file.url }
        @playlistnames = @songs.map { |medium| medium.name }
    end

    #download a medium
    def download
        medium = Medium.find(params[:id])
        send_file medium.file.path, disposition: 'attachment'
    end

    private

    #required params
    def medium_params
        params.require(:medium).permit(file: [])
    end
    
    #enabled emails
    def require_allowed_email
      unless ["dillonwreek@gmail.com", "emanuela.lai1998@libero.it", "siryus@live.it", "paulo.fidalgo.pt@gmail.com", "eleonorabertolibarsotti.98@gmail.com", "miki.deiana@gmail.com"].include?(current_user.email)
            redirect_back(fallback_location: '/', alert: "You are not authorized to access this page")
        end
    end
end
  
