#!/usr/bin/env ruby
require 'bundler/setup'
require 'open3'
require 'net/http'
require 'uri'
require 'rest-client'

url = ARGV[0]

if url.nil? || url.empty?
  puts "url is empty"
  exit 1
end

command = "youtube-dl -x --audio-format mp3 -o '%(title)s.%(ext)s' #{url}"
Dir.chdir('./tmp/') do
  system(command)
end


url = 'http://rails.ddns.net/api/v1/home/create'
folder_path = './tmp/'
token = 'd1039ead05a678df3ee984ad96c60b20'

Dir.foreach(folder_path) do |file_name|
  next if file_name == '.' || file_name == '..'

  file_path = File.join(folder_path, file_name)

  response = RestClient.post(
    url,
    { medium: { file: File.new(file_path, 'rb') } },
    { 'Authorization' => "Token token=#{token}" }
  )

  puts "Uploaded #{file_name}: #{response.body}"
end

Dir.glob('./tmp/*').each { |file| File.delete(file) }

exit 0
