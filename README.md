# dotfiles

## Purpose

Make it easier to switch laptops and bring my config with me

## Usage

On a new laptop (the configs refer to this path, so keep the repo there):

    git clone https://github.com/compwron/dotfiles.git ~/repositories/dotfiles
    ~/repositories/dotfiles/setup.sh

`~/.gitconfig` and `~/.zshrc` load the versions in this repo. Put shared
settings here and machine-specific ones in the home folder files.

Getting ready to move laptops:

    ./ready_for_move.sh
    git diff
    git commit -am "ready for move"
    git push

To create phone ringtone/notification noises:

- brew install yt-dlp
- yt-dlp <link>
- In VLC, File > Convert/Stream > to mp3
- upload to google drive
- on phone, open google drive, download file
- on phone, move file to Ringtones folder
- Settings > Sound > etc
