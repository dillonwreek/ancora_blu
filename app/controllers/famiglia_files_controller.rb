class FamigliaFilesController < ApplicationController
    before_action :authenticate_user!
    before_action :require_allowed_member

    def index
        @famiglia_file = Medium.new
        famiglia_group=Medium.where(group: 'famiglia')
        @famiglia_files = famiglia_group.group_by(&:file_type)
    end

    def create
        files = params[:medium][:file]
        files.each do |file|
            next if file.blank? || !file.is_a?(ActionDispatch::Http::UploadedFile)
            @medium = Medium.new
            @medium.file = file
            @medium.group="famiglia"
            @medium.owners.append(current_user.email)
            @medium.save
        end
        redirect_to "/famiglia", notice: "Files uploaded successfully"
    end

    def stream_page
        famiglia_group=Medium.where(group: 'famiglia')
        @famiglia_file = famiglia_group.find_by(id: params[:id])
        if @famiglia_file.blank?
            redirect_to "/famiglia", notice: "File not found"
        end
    end

    def stream_file
        famiglia_group=Medium.where(group: 'famiglia')
        @famiglia_file = famiglia_group.find(params[:id])
        if @famiglia_file.blank?
            redirect_to "/famiglia", notice: "File not found"
        end
        range_header = request.headers['Range']

        if range_header
          size = File.size(@famiglia_file.file.path)
          start, finish = range_header.split('=')[1].split('-').map(&:to_i)
          finish = size - 1 if finish.nil?
          length = finish - start + 1

          response.header['Content-Range'] = "bytes #{start}-#{finish}/#{size}"
          response.header['Accept-Ranges'] = 'bytes'
          response.header['Content-Length'] = length.to_s
          send_data IO.binread(@famiglia_file.file.path, length, start), type: 'audio/mp3', disposition: 'inline', status: 206
        else
          send_file @famiglia_file.file.path, type: 'audio/mp3', disposition: 'inline'
        end
    end

    def playlist
        famiglia_group=Medium.where(group: 'famiglia')
        @songs=famiglia_group.where(file_type:"song").shuffle
        if @songs.blank?
            redirect_to "/famiglia", notice: "Playlist can't be empty"
        end
        @playlisturls = @songs.map { |medium| stream_medium_url(medium) }
        @playlistnames = @songs.map { |medium| medium.name_clean }
    end

    def download_medium
        famiglia_group=Medium.where(group: 'famiglia')
        famiglia_file = famiglia_group.find_by(id: params[:id])
        if famiglia_file.blank?
            redirect_to "/famiglia", notice: "File not found"
        else
            send_file famiglia_file.file.path, disposition: 'attachment'
        end
     end



    private

    def medium_params
        params.require(:medium).permit(:file)
    end
    
    def require_allowed_member
        unless current_user.famiglia
            redirect_back(fallback_location: '/', alert: "Non fai parte della famiglia")
        end
    end

end
