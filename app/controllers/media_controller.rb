class MediaController < ApplicationController
    before_action :authenticate_user!
    before_action :require_allowed_email

    def check_ownership(medium)
        # Perform your ownership check and set the result to a variable, e.g., 'ownership_passed'
        if medium.group == "public"
            ownership_passed = true
        else
            if medium.owners.include?(current_user.email)
                ownership_passed = true
            else
                ownership_passed = false
            end
        end
    end
    #initialize variables to use in the index.html.erb
    def index
        @medium = Medium.new
        public_group=Medium.where(group: "public")
        @mediums = public_group.all.group_by(&:file_type)
    end

    #create a new medium
    def create
        files = params[:medium][:file]
        files.each do |file|
            next if file.blank? || !file.is_a?(ActionDispatch::Http::UploadedFile)
            @medium = Medium.new
            @medium.file = file
            @medium.group="public"
            @medium.owners.append(current_user.email)
            @medium.save
        end
        redirect_to "/media", notice: "Files uploaded successfully"
    end
    #stream a medium
    def stream_page
        @medium = Medium.find_by(id: params[:id])
        if !check_ownership(@medium)
            redirect_to "/media", notice: "Unauthorized" and return
        end

        if @medium.blank?
            redirect_to "/media", notice: "File not found"
        end
    end

    def stream_file
        @medium = Medium.find_by(id: params[:id])
        if !check_ownership(@medium)
            redirect_to "/media", notice: "Unauthorized" and return
        end

        if @medium.blank?
            redirect_to "/media", notice: "File not found"
        end
        range_header = request.headers['Range']
      
        if range_header
          size = File.size(@medium.file.path)
          start, finish = range_header.split('=')[1].split('-').map(&:to_i)
          finish = size - 1 if finish.nil?
          length = finish - start + 1
      
          response.header['Content-Range'] = "bytes #{start}-#{finish}/#{size}"
          response.header['Accept-Ranges'] = 'bytes'
          response.header['Content-Length'] = length.to_s
          send_data IO.binread(@medium.file.path, length, start), type: 'audio/mp3', disposition: 'inline', status: 206
        else
          send_file @medium.file.path, type: 'audio/mp3', disposition: 'inline'
        end
    end
          
    #Shuffle only the songs mediums in the model and streams them
    def playlist
        public_group=Medium.where(group: "public")
        @songs=public_group.where(file_type:"song").shuffle
        if @songs.blank?
            redirect_to "/media", notice: "Playlist can't be empty"
        end
        @playlisturls = @songs.map { |medium| stream_medium_url(medium) }
        @playlistnames = @songs.map { |medium| medium.name_clean }
    end

    #download a medium
    def download_medium
        medium = Medium.find(params[:id])
        debugger

        if !check_ownership(medium)
            redirect_to "/media", notice: "Unauthorized" and return
        end
        if medium.blank?
            redirect_to "/media", notice: "File not found"
        else
        send_file medium.file.path, disposition: 'attachment'
        end
    end

    private

    #required params
    def medium_params
        params.require(:medium).permit(file: [])
    end
    
    #enabled emails
    def require_allowed_email
      unless ["dillonwreek@gmail.com", "dillonbello909@gmail.com", "emanuela.lai1998@libero.it", "siryus@live.it", "paulo.fidalgo.pt@gmail.com", "eleonorabertolibarsotti.98@gmail.com", "miki.deiana@gmail.com","martinacracchiolo@gmail.com", "tklan@tiscali.it", "dillonwreek909@gmail.com"].include?(current_user.email)
            redirect_back(fallback_location: '/', alert: "You are not authorized to access this page")
        end
    end
end
  
