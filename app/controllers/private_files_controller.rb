class PrivateFilesController < ApplicationController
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

    def get_file_list
        @user_email=current_user.email
        private_group=Medium.where(group: "private")
        @owned_files = private_group.where("owners LIKE ?", "%#{@user_email}%")
    end
    #show current user's private files
    def index
        @medium=Medium.new
        @mediums = get_file_list
        @mediums = @mediums.group_by(&:file_type)
    end

    #create a medium
    def create
        files = params[:medium][:file]
        files.each do |file|
            next if file.blank? || !file.is_a?(ActionDispatch::Http::UploadedFile)
            @medium = Medium.new
            @medium.file = file
            @medium.group="private"
            @medium.original_poster=current_user.email
            @medium.owners.append(current_user.email)
            @medium.save
        end
        redirect_to "/private/media", notice: "Files uploaded successfully"
    end

    #stream a medium
    def stream_page
        @medium = Medium.find_by(id: params[:id])
        if !check_ownership(@medium)
            redirect_to "/private/media", notice: "Unauthorized" and return
        end
        if @medium.blank?
            redirect_to "/private/media", notice: "File not found"
        end
        @streammable_file = @medium
    end
    
    def stream_file
        @streammable_file = Medium.find_by(id: params[:id])
        if !check_ownership(@streammable_file)
            redirect_to "/private/media", notice: "Unauthorized" and return
        end
        if @streammable_file.blank?
            redirect_to "/private/media", notice: "File not found"
        end

        range_header = request.headers['Range']

        if range_header
            size = File.size(@streammable_file.file.path)
            start, finish = range_header.split('=')[1].split('-').map(&:to_i)
            finish = size - 1 if finish.nil?
            length = finish - start + 1

            response.header['Content-Range'] = "bytes #{start}-#{finish}/#{size}"
            response.header['Accept-Ranges'] = 'bytes'
            response.header['Content-Length'] = length.to_s
            send_data IO.binread(@streammable_file.file.path, length, start), type: 'audio/mp3', disposition: 'inline', status: 206
        else
            send_file @streammable_file.file.path, type: 'audio/mp3', disposition: 'inline'
        end
    end
    
    def download_medium
        medium = Media.find_by(id: params[:id])
        if !check_ownership(medium)
            redirect_to "/private/media", notice: "Unauthorized" and return
        end
        if medium.blank?
            redirect_to "/private/media", notice: "File not found"
        else
            send_file medium.file.path, disposition: 'attachment'
        end
    end

    def playlist
        owned_files=get_file_list
        if owned_files.blank?
            redirect_to "/private/media", notice: "Playlist doesn't have any songs"
        else
            @songs=owned_files.where(file_type:"song").shuffle
            @playlisturls = @songs.map { |medium| stream_private_medium_url(medium) }
            @playlistnames = @songs.map { |medium| medium.name_clean }
        end
    end

    def shared_media
        private_media=Medium.where(group: "private")
        not_owned_media=private_media.where("original_poster NOT LIKE ?", current_user.email)
        @shared_media=not_owned_media.where("owners LIKE ?", "%#{current_user.email}%")
        @mediums = @shared_media.group_by(&:file_type)
        debugger
    end


    
    private

    def medium_params
        params.require(:medium).permit(file: [])
    end

    def require_allowed_email
      unless ["dillonwreek@gmail.com", "dillonbello909@gmail.com", "emanuela.lai1998@libero.it", "siryus@live.it", "paulo.fidalgo.pt@gmail.com", "eleonorabertolibarsotti.98@gmail.com", "miki.deiana@gmail.com","martinacracchiolo@gmail.com", "tklan@tiscali.it", "dillonwreek909@gmail.com"].include?(current_user.email)
              redirect_back(fallback_location: '/', alert: "You are not authorized to access this page")
        end
    end

end
