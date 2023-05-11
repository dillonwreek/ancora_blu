class SharedFilesController < ApplicationController
  before_action :authenticate_user!, except: [:show, :download]
  def index
    @media = Medium.where(op: current_user.email)
    @shared_files = SharedFile.new
  end
    
  def create
    token = SecureRandom.hex(16)
    shared_media = SharedFile.new(token: token, file_ids: params[:media_ids])
    if shared_media.save
      render json: { status: "success", url: shared_file_path(shared_media) }, status: 200
    else
      render json: { status: "error" }, status: 422
    end
    
  end
  
    
  def show
    #grab the list of shared files
    @shared_file = SharedFile.find_by_id(params[:id])
    #check if the list of shared files exists
    if(@shared_file.blank?)
      redirect_to '/', alert: "Link expired, ask for a new one", status: 404 and return
    end
    #get the file ids and grab the media with such id
    shared_ids = @shared_file.file_ids
    @media = shared_ids.map { |id| Medium.find(id) }
    #define total size of the files in MB
    @media_size = 0
    @media.each do |medium|
      @media_size = @media_size + medium.size
    end       
  end
  
  def update_ids(shared_file, medium)
    shared_ids = shared_file.file_ids
    new_ids=shared_ids.reject { |id| id == medium.id.to_s }
    shared_file.file_ids = new_ids
    shared_file.save
    debugger
  end

  def is_included(medium, media)
    media.include?(medium.id.to_s)
    debugger
  end
  #download one of the files
  def download
    #grab the list of shared files
    shared_file = SharedFile.find_by_id(params[:id])
    #check if the list of shared files exists
    if shared_file.blank?
      redirect_to '/', alert: "Link expired, ask for a new one", status: 404 and return
    end

    #get the file ids that were shared and map them to a media array
    shared_ids = shared_file.file_ids
    media = shared_ids.map { |id| Medium.find(id) }
    #check if the requested medium is in the list
    medium = Medium.find(params[:medium_id])
    included=is_included(medium, media)
    if !included
      puts "not included"
      redirect_to "/", alert: "File not found", status: 404 and return
    else
      send_file medium.file.path, filename: "#{medium.name_clean}.#{medium.extension}", disposition: 'attachment'
      update_ids(shared_file, medium)
    end
  end
end
