class BiscaFilesController < ApplicationController
    before_action :authenticate_user!
    before_action :require_allowed_member

    #initialize variables to use in the index.html.erb
    def index
        @bisca_file=BiscaFile.new
        @bisca_files=BiscaFile.all.group_by(&:file_type)
        if current_user.famiglia
            @famiglia = true
        else
            @famiglia = false
        end

    end

    def create
        files = params[:bisca_file][:file]
        files.each do |file|
            next if file.blank? || !file.is_a?(ActionDispatch::Http::UploadedFile)
            @bisca_file = BiscaFile.new
            @bisca_file.file = file
            @bisca_file.save
        end
        redirect_to "/bisca", notice: "Files uploaded successfully"
    end


    def stream_page
        @bisca_file = BiscaFile.find_by(id: params[:id])
        if @bisca_file.blank?
            redirect_to "/bisca", notice: "File not found"
        end
    end


    def stream_file
        @bisca_file = BiscaFile.find_by(id: params[:id])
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
        @songs=BiscaFile.where(file_type:"song").shuffle
        @playlisturls = @songs.map { |medium| stream_medium_url(medium) }
        @playlistnames = @songs.map { |medium| medium.name_clean }
    end


    def download_medium
        bisca_file = BiscaFile.find_by(id: params[:id])
        if bisca_file.blank?
            redirect_to "/bisca", notice: "File not found"
        else
            send_file bisca_file.file.path, disposition: 'attachment'
        end
    end


    private

    def medium_params
        params.require(:bisca_file).permit(:file)
    end

    def require_allowed_member
        unless current_user.bisca
            redirect_back(fallback_location: '/', alert: "You are not part of the Bisca bitch")
        end
    end

end
