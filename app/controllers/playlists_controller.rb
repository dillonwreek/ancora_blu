class PlaylistsController < ApplicationController
    #Checks if the user is allowed to see the playlist
	def check_ownership(medium)
        if medium.owners.include?(current_user.email)
            ownership_passed = true
        else
            ownership_passed = false
        end
    end

    #lists owned playlists
    def index
        @playlist = Playlist.new
        @all_playlists = Playlist.all
        @playlists=Playlist.where("owners LIKE ?", "%#{current_user.email}%")
    end

    #creates a new playlist
    def create
        @playlist = current_user.playlists.new(playlist_params)
        if @playlist.name.blank?
            redirect_to '/my/playlist', notice: "Playlist name cannot be blank" + @playlist.errors.full_messages.to_sentence and return
        end
        #registers who the original poster is, shortened as op for convenience
        @playlist.op=current_user.email
        @playlist.owners.append(current_user.email)
        if @playlist.save
            redirect_to '/my/playlist', notice: "Playlist created successfully." and return
        else
            redirect_to '/my/playlist', notice: "Playlist could not be created. "+@playlist.errors.full_messages.to_sentence and return
        end
    end

    #shows a playlist and stream it's songs
    def show
        #gather requested playlist and check ownership
        @playlist = Playlist.find(params[:id])
        if !check_ownership(@playlist)
            redirect_to "/private/media", notice: "Unauthorized" and return
        end

        @songs = @playlist.media.shuffle
        #assign songs urls and names to pass to the javascript controller
        @playlisturls = @songs.map { |medium| stream_medium_url(medium) }
        @playlistnames = @songs.map { |medium| medium.name_clean }
    end

    #choose a media from public or owned songs
    def choose_media
        #gather requested playlist and check ownership
        @playlist = Playlist.find(params[:id])
        if !check_ownership(@playlist)
            redirect_to "/private/media", notice: "Unauthorized" and return
        end

        #gathers media that can be added to the playlist
        @media = Medium.where(file_type: 'song').where('"group" = ? OR owners LIKE ?', 'public', "%#{current_user.email}%")
        #check which media are already in the playlist and assign to @selected_media_ids
        @selected_media_ids = @playlist.media.pluck(:id) || []
    end

    #updates a playlist with the selected media
    def update
        #gather requested playlist and check ownership
        @playlist = Playlist.find(params[:id])
        if !check_ownership(@playlist)
            redirect_to "/private/media", notice: "Unauthorized" and return
        end

        #gathers media ids to be added to the playlist
        media_ids = params[:selected_media]&.map(&:to_i) || []
        @playlist.media = Medium.where(id: media_ids)
        @playlist.save

        #redirects to the playlist
        redirect_to '/my/playlist/' + @playlist.id.to_s
    end

    #share ownership of the playlist with an other user
    
    #choose a user to share the playlist with
    def choose_users
        #gather requested playlist and check ownership
        @playlist = Playlist.find(params[:id])
        if !check_ownership(@playlist)
            redirect_to "/private/media", notice: "Unauthorized" and return
        end

        #gathers user ids to be added to the playlist        
        #@users is a list of users which takes from all_users and discards original_poster
        @users=User.where("email NOT LIKE ?", "%#{@playlist.op}%")
        #check which users are already owners of the playlist and assign to @selected_users_ids
        @selected_users_ids = []
        @playlist.owners.each do |user|
            id=User.find_by(email: user).id
            @selected_users_ids.append(id)
        end
    end

    #updates the owners of the playlist with the selected users
    def update_users
        #gather requested playlist and check ownership
        @playlist = Playlist.find(params[:id])
        if !check_ownership(@playlist)
            redirect_to "/private/media", notice: "Unauthorized" and return
        end

        #gathers user ids to be added to the playlist
        users_ids = params[:selected_users]&.map(&:to_i) || []

		#if users_ids is empty, make op the sole owner and redirect
		if users_ids.empty?
			@playlist.owners=[@playlist.op]
			@playlist.save
			redirect_to '/my/playlist/' + @playlist.id.to_s, notice: "Playlist not shared with any users." and return
		end

        #gathers users from the selected users ids
        users=User.where(id: users_ids)

        #updates the owners of the playlist
        @playlist.owners = [@playlist.op]
        #add each user to the owners
        users.each do |user|
            @playlist.owners.append(user.email)
            @playlist.save
        end

        #add each selected users as owners to each medium in the playlist
        @playlist.media.each do |medium|
            users.each do |user|
                #if the user isnt in the owners list in the medium, add him
                if !medium.owners.include?(user.email)
                    medium.owners.append(user.email)
                    medium.save
                end
            end
        end

		#redirects to the playlist
		redirect_to '/my/playlist/' + @playlist.id.to_s and return
    end
    
	
    private
    def playlist_params
        params.require(:playlist).permit(:name)
    end

end