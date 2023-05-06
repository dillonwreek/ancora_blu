class BiscaFilesController < ApplicationController
    before_action :authenticate_user!
    before_action :require_allowed_member

    #initialize variables to use in the index.html.erb
    def index
        @bisca_file=Medium.new
        bisca_group=Medium.where(group: "bisca")
        @bisca_files=bisca_group.all.group_by(&:file_type)
        if current_user.famiglia
            @famiglia = true
        else
            @famiglia = false
        end

    end

    def create
        files = params[:medium][:file]
        files.each do |file|
            next if file.blank? || !file.is_a?(ActionDispatch::Http::UploadedFile)
            @medium = Medium.new
            @medium.file = file
            @medium.group="bisca"
            @medium.owner.append(current_user.email)
            @medium.save
        end
        redirect_to "/bisca", notice: "Files uploaded successfully"
    end


    def stream_page
        bisca_group=Medium.where(group: "bisca")
        @bisca_file = bisca_group.find_by(id: params[:id])
        if @bisca_file.blank?
            redirect_to "/bisca", notice: "File not found"
        end
    end


    def stream_file
        bisca_group=Medium.where(group: "bisca")
        @bisca_file = bisca_group.find_by(id: params[:id])
        if @bisca_file.blank?
            redirect_to "/bisca", notice: "File not found"
        end
        range_header = request.headers['Range']
        if range_header
            size = File.size(@bisca_file.file.path)
            start, finish = range_header.split('=')[1].split('-').map(&:to_i)
            finish = size - 1 if finish.nil?
            length = finish - start + 1

            response.header['Content-Range'] = "bytes #{start}-#{finish}/#{size}"
            response.header['Accept-Ranges'] = 'bytes'
            response.header['Content-Length'] = length.to_s
            send_data IO.binread(@bisca_file.file.path, length, start), type: 'audio/mp3', disposition: 'inline', status: 206
        else
            send_file @bisca_file.file.path, type: 'audio/mp3', disposition: 'inline'
        end
    end


    def playlist
        bisca_group=Medium.where(group: "bisca")
        @songs=bisca_group.where(file_type:"song").shuffle
        if @songs.blank?
            redirect_to "/bisca", notice: "Playlist can't be empty"
        end
        @playlisturls = @songs.map { |medium| stream_medium_url(medium) }
        @playlistnames = @songs.map { |medium| medium.name_clean }
    end


    def download_medium
        bisca_group=Medium.where(group: "bisca")
        bisca_file = bisca_group.find_by(id: params[:id])
        if bisca_file.blank?
            redirect_to "/bisca", notice: "File not found"
        else
            send_file bisca_file.file.path, disposition: 'attachment'
        end
    end


    private

    def medium_params
        params.require(:medium).permit(:file)
    end

    def require_allowed_member
        unless current_user.bisca
            redirect_back(fallback_location: '/', alert: "You are not part of the Bisca bitch")
        end
    end

end
