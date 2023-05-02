class FamigliaFilesController < ApplicationController
    before_action :authenticate_user!
    before_action :require_allowed_email

    def index
        @famiglia_file = FamigliaFile.new
        @famiglia_files = FamigliaFile.all.group_by(&:file_type)
    end

    def create
        files = params[:famiglia_file][:file]
        files.each do |file|
            next if file.blank? || !file.is_a?(ActionDispatch::Http::UploadedFile)
            @famiglia_file = FamigliaFile.new
            @famiglia_file.file = file
            @famiglia_file.save
        end
        redirect_to "/famiglia", notice: "Files uploaded successfully"
    end

    def stream_page
        @famiglia_file = FamigliaFile.find_by(id: params[:id])
        if @famiglia_file.blank?
            redirect_to "/famiglia", notice: "File not found"
        end
    end

    def stream_file
        @famiglia_file = FamigliaFile.find(params[:id])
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
        @songs=FamigliaFile.where(file_type:"song").shuffle
        @playlisturls = @songs.map { |medium| stream_medium_url(medium) }
        @playlistnames = @songs.map { |medium| medium.name_clean }
    end

    def download_medium
        famiglia_file = FamigliaFile.find_by(id: params[:id])
        if famiglia_file.blank?
            redirect_to "/famiglia", notice: "File not found"
        else
            send_file famiglia_file.file.path, disposition: 'attachment'
        end
     end



    private

    def medium_params
        params.require(:famiglia_file).permit(:file)
    end
    
    def require_allowed_email
      unless ["dillonwreek@gmail.com", "emanuela.lai1998@libero.it", "salvatore.cracchiolo@alice.it","martinacracchiolo@gmail.com"].include?(current_user.email)
            redirect_back(fallback_location: '/', alert: "Mi dispiace, non fai parte della famiglia")
        end
    end

end
