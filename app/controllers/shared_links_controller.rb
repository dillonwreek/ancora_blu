class SharedLinksController < ApplicationController
  before_action :authenticate_user!, except: [:show, :download]

  #show owned media you want to share
  def index
    @shared_link = SharedLink.new
    @media = Medium.where(op: current_user.email)
  end
  

  def create
    #initialize new SharedLink object
    @shared_link = SharedLink.new
    #assign attributes to @shared_link
    @shared_link.file_ids = params[:file_ids]
    @shared_link.op = current_user.email
    respond_to do |format|
      if @shared_link.save
        format.html { redirect_to shared_links_url(@shared_link), notice: "Post was successfully created." }
        format.json { render :show, status: :created, location: @shared_link }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @shared_link.errors, status: :unprocessable_entity }
      end
    end
  end



  def download
    shared_link = SharedLink.find_by_id(params[:id])
    medium = Medium.find_by_id(params[:medium_id])
    media = Medium.where(id: shared_link.file_ids)
    if media.include?(medium)
      send_file medium.file.path, disposition: 'attachment'
    else
      redirect_to shared_link, notice: "Link expired for this medium" and return
    end
  end
    
end
