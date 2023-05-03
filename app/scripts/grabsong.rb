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

