class PlaylistsController < ApplicationController
	def check_ownership(medium)
        # Perform your ownership check and set the result to a variable, e.g., 'ownership_passed'
        if medium.owners.include?(current_user.email)
            ownership_passed = true
        else
            ownership_passed = false
        end
    end

	def index
    	@playlist = Playlist.new
    	@all_playlists = Playlist.all
		@playlists=Playlist.where("owners LIKE ?", "%#{current_user.email}%")
  	end
  

	def create
		@playlist = current_user.playlists.new(playlist_params)
		@playlist.original_poster=current_user.email
		@playlist.owners.append(current_user.email)
		if @playlist.save
			@playlists = current_user.playlists
		  	redirect_to '/my/playlist', notice: "Playlist created successfully." and return
		else
			redirect_to '/my/playlist', notice: "Playlist could not be created. " + @playlist.errors.full_messages.to_sentence and return 
		end
	end

	def show
		@playlist = Playlist.find(params[:id])
		if !check_ownership(@playlist)
			redirect_to "/private/media", notice: "Unauthorized" and return
		end

		@songs = @playlist.media.shuffle
		@playlisturls = @songs.map { |medium| stream_medium_url(medium) }
		@playlistnames = @songs.map { |medium| medium.name_clean }
	end	  

	def choose_media
		@playlist = Playlist.find(params[:id])
		if !check_ownership(@playlist)
			redirect_to "/private/media", notice: "Unauthorized" and return
		end

		@selected_media_ids = @playlist.media.pluck(:id) || []
		@media = Medium.where(file_type: 'song').where('"group" = ? OR owners LIKE ?', 'public', "%#{current_user.email}%")
		
	end

	def update
		@playlist = Playlist.find(params[:id])
		if !check_ownership(@playlist)
			redirect_to "/private/media", notice: "Unauthorized" and return
		end


		media_ids = params[:selected_media]&.map(&:to_i) || []
		@playlist.media = Medium.where(id: media_ids)
		@playlist.save
	  
		redirect_to '/my/playlist/' + @playlist.id.to_s
	end
	  
    def choose_users 
		@playlist = Playlist.find(params[:id])
		if !check_ownership(@playlist)
			redirect_to "/private/media", notice: "Unauthorized" and return
		end

		all_users=User.all
		@original_poster = User.where("email = ?", @playlist.original_poster).first
		@users = all_users.reject { |user| user.id == @original_poster.id }
		@selected_users_ids = []
		@playlist.owners.each do |user|
			
			id=User.find_by(email: user).id
			@selected_users_ids.append(id)
		end
	end

	def update_users
		@playlist = Playlist.find(params[:id])
		if !check_ownership(@playlist)
			redirect_to "/private/media", notice: "Unauthorized" and return
		end


		users_ids = params[:selected_users]&.map(&:to_i) || []
		users=User.where(id: users_ids)

		@playlist.owners=[]

		users.each do |user|
			@playlist.owners.append(user.email)
			@playlist.save
		end

		@playlist.media.each do |medium|
			users.each do |user|
				if !medium.owners.include?(user.email)
					medium.owners.append(user.email)
					medium.save
				end
			end
		end			
		redirect_to '/my/playlist/' + @playlist.id.to_s
	end
	private

	def playlist_params
	  params.require(:playlist).permit(:name)
	end

end
