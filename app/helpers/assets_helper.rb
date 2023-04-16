module AssetsHelper
    def file_type_options
      Asset.file_types.keys.map { |type| [type.humanize, type] }
    end
  
    def file_icon_class(file_type)
      case file_type
      when 'pdf'
        'far fa-file-pdf'
      when 'doc', 'docx'
        'far fa-file-word'
      when 'xls', 'xlsx'
        'far fa-file-excel'
      when 'ppt', 'pptx'
        'far fa-file-powerpoint'
      when 'zip', 'rar'
        'far fa-file-archive'
      else
        'far fa-file'
      end
    end
  end
  