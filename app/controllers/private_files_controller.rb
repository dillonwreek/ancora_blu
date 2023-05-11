class PrivateFilesController < ApplicationController
    before_action :authenticate_user!

    #check if user is owner of the medium
    def check_ownership(medium)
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

    #show current user's private files
    def index
        @medium=Medium.new
        @mediums = Medium.where(op: current_user.email)
        @mediums = @mediums.group_by(&:file_type)
    end

    #create a medium
    def create
        #grab requested file to be uploaded
        files = params[:medium][:file]
        files.each do |file|
            next if file.blank? || !file.is_a?(ActionDispatch::Http::UploadedFile) #fixes a bug where the file uploaded creates a nill trash file behind the upload
            medium = Medium.new
            medium.file = file
            medium.op=current_user.email
            medium.group="private"
            medium.owners.append(current_user.email)
            medium.save
        end
        redirect_to "/private/media", notice: "Files uploaded successfully"
    end

    #stream a medium
    #view where the file is streamed
    def stream_page
        #grab requested file to be streamed and check for ownership
        @medium = Medium.find_by(id: params[:id])
        if !check_ownership(@medium)
            redirect_to "/private/media", notice: "Unauthorized" and return
        end
        if @medium.blank?
            redirect_to "/private/media", notice: "File not found"
        end
        @streammable_file = @medium
    end

    #stream method to actually stream a file
    def stream_file
        #grab requested file to be streamed and check for ownership
        @streammable_file = Medium.find_by(id: params[:id])
        if !check_ownership(@streammable_file)
            redirect_to "/private/media", notice: "Unauthorized" and return
        end
        #check if file is streamable
        if @streammable_file.blank?
            redirect_to "/private/media", notice: "File not found"
        end

        #grab request for progress bar
        range_header = request.headers['Range']

        if range_header
            #grab the range of bytes to be streamed 
            size=File.size(@streammable_file.file.path)
            #split the range header into start and finish
            start, finish = range_header.split('=')[1].split('-').map(&:to_i)
            finish = size - 1 if finish.nil?
            length = finish - start + 1
            
            #generate response
            response.header['Content-Range'] = "bytes #{start}-#{finish}/#{size}"
            response.header['Accept-Ranges'] = "bytes"
            response.header['Content-Length'] = length.to_s
            #send progressbar data
            send_data IO.binread(@streammable_file.file.path, length, start), type: 'audio/mp3', disposition: 'inline', status: 206
        else
            send_file @streammable_file.file.path, type: 'audio/mp3', disposition: 'inline'
        end
    end

    #download a medium
    def download_medium
        medium = Medium.find_by(id: params[:id])
        if !check_ownership(medium)
            redirect_to "/private/media", notice: "Unauthorized" and return
        end
        if medium.blank?
            redirect_to "/private/media", notice: "File not found"
        else
            send_file medium.file.path, disposition: 'attachment'
        end
    end

    #playlist from private and shared files
    def playlist
        #grab all owned files
        owned_files=Medium.where("owners LIKE ?", "%#{current_user.email}%")
        #check if the user has any owned files at all (private and shared)
        if owned_files.blank?
            redirect_to "/private/media", notice: "Playlist is empty" and return
        else
            #grab all songs from owned files and shuffle them
            @songs = owned_files.where(file_type: "song").shuffle
            #map the urls and names to a variable to pass to a js controller
            @playlisturls = @songs.map { |medium| stream_private_medium_url(medium) }
            @playlistnames = @songs.map { |medium| medium.name_clean }
        end
    end

    #shared folder with all the files shared with the user
    def shared_media
        #grab files in which user is not op
        not_op=Medium.where.not(op: current_user.email)
        #grab files shared to the user
        @mediums=not_op.where("owners LIKE ?", "%#{current_user.email}%")
        @mediums = @mediums.group_by(&:file_type)
    end

    private

    def medium_params
        params.require(:medium).permit(file: [])
    end
end