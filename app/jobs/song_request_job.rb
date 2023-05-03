class SongRequestJob < ApplicationJob
    def perform(user, url, token)
        folder_path = './tmp/'
        path = '/scripts/grabsong.rb'
        api_url = 'http://rails.ddns.net/api/v1/home/create'
  
        # Initialize status variable
        status = 0
  
        if File.exist?(path)
            system("ruby #{path} #{url} #{token}")
        end
  
        # First progress update loop
        while status < 50
            status += 10
            Turbo::StreamsChannel.broadcast_replace_to "request_song_progress",
            target: "progress",
            partial: "request_songs/progress",
            locals: { progress: status }
            sleep 1
        end
  
        Dir.foreach(folder_path) do |file_name|
        next if file_name == '.' || file_name == '..'
  
        file_path = File.join(folder_path, file_name)
  
        response = RestClient.post(
            api_url,
            { medium: { file: File.new(file_path, 'rb') } },
            { 'Authorization' => "Token token=#{token}" }
        )
  
        puts "Uploaded #{file_name}: #{response.body}"
        end
  
      # Second progress update loop
        while status < 100
            status += 10
            Turbo::StreamsChannel.broadcast_replace_to "request_song_progress",
            target: "progress",
            partial: "request_songs/progress",
            locals: { progress: status }
            sleep 1
        end
  
      # Dir.glob('./tmp/*').each { |file| File.delete(file) }
    end
end
  