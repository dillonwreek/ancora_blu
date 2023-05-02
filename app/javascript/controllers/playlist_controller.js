import { Controller } from "@hotwired/stimulus";
import Plyr from "plyr";

export default class extends Controller {
    //reference target
    static targets = ["playlistContainer"];

    //parse variables to use in the controller
    playlist = JSON.parse(this.element.dataset.playlisturls);
    songTitle = JSON.parse(this.element.dataset.playlistnames);
    currentIndex = 0;
    
    //initalize buttons
    prevButton = document.getElementById('prev-button');
    nextButton = document.getElementById('next-button');

    connect(){
        document.title = this.songTitle[0];
        const player = new Plyr('#playlist_player');
        this.element.querySelectorAll('tr').forEach((row) => {
        const rowIndex = parseInt(row.dataset.songIndex);
        
            row.addEventListener('click', () => {
              // Pause the current song
              player.pause();
        
              // Set the current index to the clicked row's index
              this.currentIndex = rowIndex;
        
              // Load the song at the clicked row's index
              player.source = {
                type: 'audio',
                sources: [
                  {
                    src: this.playlist[this.currentIndex],
                    type: 'audio/mp3'
                  }
                ]
              };
        
              // Update the song title
              document.getElementById("songTitle").innerHTML = this.songTitle[this.currentIndex];
              document.title = this.songTitle[this.currentIndex];
        
              // Play the song
              player.play();
            });
          });

        //load next song if button is pressed
        this.nextButton.addEventListener('click', () => {
            player.pause();

            //if there is a next song play it, otherwise play the first song
            if (this.currentIndex < this.playlist.length - 1)
            {
                this.currentIndex++;
            }
            else 
            {
                this.currentIndex = 0;
            }

            //load the indicized song
            player.source = 
            {
                type: 'audio',
                sources: [
                    {
                        src: this.playlist[this.currentIndex],
                        type: 'audio/mp3'
                    }
                ]
            };
            //update the song title
            document.getElementById("songTitle").innerHTML = this.songTitle[this.currentIndex];
            document.title = this.songTitle[this.currentIndex];
            //play the song
            player.play();
        })

        //load previous song if button is pressed
        this.prevButton.addEventListener('click', () => {
            player.pause();

            //if there is a previous song play it, otherwise play the last song
            if(this.currentIndex>0)
            {
                this.currentIndex--;
            }
            else 
            {
                this.currentIndex=this.playlist.length-1;
            }

            //load the indicized song
            player.source=
            {
                type: 'audio',
                sources: [
                    {
                        src: this.playlist[this.currentIndex],
                        type: 'audio/mp3'
                    }
                ]
            }
            //update the song title
            document.getElementById("songTitle").innerHTML = this.songTitle[this.currentIndex];
            document.title = this.songTitle[this.currentIndex];
            //play the song
            player.play();
        })

        //when the song ends naturally
        player.on('ended', () => {
            console.log(this.currentIndex);
            //if there is a next song play it, otherwise play the first song
            if(this.currentIndex<this.playlist.length-1)
            {
                this.currentIndex++;
            }
            else
            {
                this.currentIndex=0;
            }

            //load the indicized song
            player.source=
            {
                type: 'audio',
                sources: [
                    {
                        src: this.playlist[this.currentIndex],
                        type: 'audio/mp3'
                    }
                ]
            }
            //update the song title
            document.getElementById("songTitle").innerHTML = this.songTitle[this.currentIndex];
            document.title = this.songTitle[this.currentIndex];
            //play the song
            player.play();
        })
        
    }
}