class PrivateFileUploader < CarrierWave::Uploader::Base
  # Include RMagick or MiniMagick support:
  # include CarrierWave::RMagick
  # include CarrierWave::MiniMagick

  before :cache, :set_file_attributes
  before :cache, :set_file_type
  before :cache, :set_file_name

  def set_file_attributes(file)
    model.size = file.size
    model.extension = file.extension.downcase
  end

  def set_file_type(file)
    case model.extension
    when "mp3"
      model.file_type = "song"
    when "mp4"
      model.file_type = "movie"
    when "jpg", "jpeg", "png"
      model.file_type = "image"
    else
      model.file_type = "various"
    end
  end

  def set_file_name(file)
    model.filename = file.original_filename
    if model.file_type == "various"
      model.name = file.original_filename
    else
      model.name = file.basename
    end
    cleaned_name = model.name.gsub(/_/, ' ')
    cleaned_name = cleaned_name.gsub(/(music video|official video|videoclip|lyrics|video ufficiale|Official Audio|Official Video|Official HD Video|Official 4K Video|Official music video|Official video with subtitles|Lyrics|YT2mp3.info|320kbps)/i, '')
    cleaned_name= cleaned_name.gsub(/\s+/, ' ')
    model.name_clean = cleaned_name
  end


  # Choose what kind of storage to use for this uploader:
  storage :file
  # storage :fog

  # Override the directory where uploaded files will be stored.
  # This is a sensible default for uploaders that are meant to be mounted:
  def store_dir
    "uploads/#{model.class.to_s.underscore}/#{mounted_as}/#{model.id}"
  end

  # Provide a default URL as a default if there hasn't been a file uploaded:
  # def default_url(*args)
  #   # For Rails 3.1+ asset pipeline compatibility:
  #   # ActionController::Base.helpers.asset_path("fallback/" + [version_name, "default.png"].compact.join('_'))
  #
  #   "/images/fallback/" + [version_name, "default.png"].compact.join('_')
  # end

  # Process files as they are uploaded:
  # process scale: [200, 300]
  #
  # def scale(width, height)
  #   # do something
  # end

  # Create different versions of your uploaded files:
  # version :thumb do
  #   process resize_to_fit: [50, 50]
  # end

  # Add an allowlist of extensions which are allowed to be uploaded.
  # For images you might use something like this:
  # def extension_allowlist
  #   %w(jpg jpeg gif png)
  # end

  # Override the filename of the uploaded files:
  # Avoid using model.id or version_name here, see uploader/store.rb for details.
  # def filename
  #   "something.jpg" if original_filename
  # end
end
