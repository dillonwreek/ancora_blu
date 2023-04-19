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
        @medium = Medium.new(medium_params)
        if @medium.save
            redirect_to "/media", notice: "File uploaded successfully"
        else
            render :new
        end
    end

    #stream a medium
    def stream
        @medium = Medium.find(params[:id])
        @extension=@medium.extension
        render 'stream'
    end

    def playmusic
        @medium=Medium.find(params[:id])
        send_file @medium.file.path, type: "audio/mp3", disposition: 'inline', x_sendfile: true
    end
    
    def playmovie
        @medium=Medium.find(params[:id])
        send_file @medium.file.path, type: "video/mp4", disposition: 'inline', x_sendfile: true
    end

    def playlist
        render 'playlist'
    end
    
    def playall
        @media = Medium.where(file_type: 'song').shuffle
        response.headers['Content-Type']= 'audio/mp3'
        self.response_body = Enumerator.new do |yielder|
            @media.each do |medium|
                yielder << File.read(medium.file.path)
            end
        end
    end
    
    #download a medium
    def download
        medium = Medium.find(params[:id])
        send_file medium.file.path, disposition: 'attachment'
    end

    private

    #required params
    def medium_params
        params.require(:medium).permit(:file)
    end
    
    #enabled emails
    def require_allowed_email
        unless ["dillonwreek@gmail.com", "emanuela.lai1998@libero.it", "siryus@live.it"].include?(current_user.email)
            redirect_back(fallback_location: '/', alert: "You are not authorized to access this page")
        end
    end
end
  