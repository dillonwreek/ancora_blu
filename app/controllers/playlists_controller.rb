class PlaylistsController < ApplicationController
	def index
    	@playlist = Playlist.new
    	@playlists = current_user.playlists
  	end
  

	def create
		@playlist = current_user.playlists.new(playlist_params)
		if @playlist.save
		  redirect_to '/my/playlist', notice: "Playlist created successfully."
		else
		  render :index
		end
	end

	def show
		@playlist = current_user.playlists.find(params[:id])
		@songs = @playlist.media.shuffle
		@playlisturls = @songs.map { |medium| stream_medium_url(medium) }
		@playlistnames = @songs.map { |medium| medium.name_clean }
	end	  

	def choose_media
		@playlist = Playlist.find(params[:id])
		@selected_media_ids = @playlist.media.pluck(:id) || []
		@media = Medium.where(file_type: 'song').where('"group" = ? OR owners LIKE ?', 'public', "%#{current_user.email}%")
		
	end

	def update
		@playlist = Playlist.find(params[:id])
		media_ids = params[:selected_media]&.map(&:to_i) || []
		@playlist.media = Medium.where(id: media_ids)
		@playlist.save
	  
		redirect_to '/my/playlist/' + @playlist.id.to_s
	end
	  
    

	private

	def playlist_params
	  params.require(:playlist).permit(:name)
	end

end
