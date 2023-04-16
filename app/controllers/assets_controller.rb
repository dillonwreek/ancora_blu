class AssetsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_allowed_email
    def index
        @asset = Asset.new
      @assets = Asset.all
    end
  
   def create
  @asset = Asset.new(asset_params)
  @asset.filename = params[:asset][:file].original_filename
  @asset.size = params[:asset][:file].size
  @asset.extension = File.extname(params[:asset][:file].original_filename)[1..-1]

  if @asset.save
    # Save the file to Rails.root/app/assets/media
    file_path = Rails.root.join("app", "assets", "media", @asset.id.to_s + "_" + @asset.filename)
    File.open(file_path, "wb") do |file|
      file.write(params[:asset][:file].read)
    end

    redirect_to asset_path, notice: "Asset uploaded successfully."
  else
    puts "Asset save failed"
    puts @asset.errors.full_messages.inspect
    render :index
  end
end
def stream
  @asset = Asset.find_by(id: params[:id])
  if @asset
    file_path = Rails.root.join('app', 'assets', 'media', "#{@asset.id}_#{@asset.filename}")
    send_file file_path, filename: @asset.filename, disposition: 'inline'
  else
  render plain: "not found or coming soon", status: 404
  end

end
def download
  @asset = Asset.find_by(id: params[:id])
  if @asset
  file_path = Rails.root.join('app', 'assets', 'media', "#{@asset.id}_#{@asset.filename}")
  send_file file_path, filename: @asset.filename, disposition: 'attachment'
  else
  render plain: "not found or coming soon", status: 404
  end
end

  
    private
  
    def asset_params
      params.require(:asset).permit(:file_type)
    end
    def require_allowed_email
      unless ["dillonwreek@gmail.com", "emanuela.lai1998@libero.it"].include?(current_user.email)
        redirect_back(fallback_location: '/', alert: "You are not authorized to access this page")
      end
    end      
  end
  