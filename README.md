

# README for amuse: Terminal-Based Apple Music Controller

```
 _____   ______  _______  ______    __    __  ______  
|  __ \ |  ____||   _   ||  __  \  |  \  /  ||   ___| 
| |__) || |__   |  |_|  || |  \ |  |   \/   ||  |___  
|  _  / |  __|  |   _   || |  | |  |  |  |  ||   ___| 
| | \ \ | |____ |  | |  || |__/ |  |  |  |  ||  |___  
|_|  \_\|______||__| |__||______/  |__|  |__||______| 
```


## Overview

`amuse` is a lightweight, terminal-based command-line interface (CLI) tool for controlling Apple Music on macOS. It uses AppleScript to interact with the Music app, allowing you to play playlists, albums, artists, radio stations, and songs directly from your terminal. Perfect for tech enthusiasts who want a resource-efficient, keyboard-driven music experience!

## Why `amuse`?

- **Efficiency**: Tired of heavy graphical apps? `amuse` leverages the terminal for fast, low-resource music control.
- **Simplicity**: Easy-to-use commands for playing your favorite Apple Music content.
- **Customizable**: Built with AppleScript and shell scripts, it’s easy to extend or tweak for your needs.

## Installation

### Prerequisites
- macOS (with Apple Music installed and running).
- Bash or Zsh (default on macOS).
- Basic familiarity with the terminal.

### Steps

1. Clone or Download the Repository

    If hosted on GitHub or elsewhere, clone it:

    ```bash
    git clone https://github.com/yourusername/amuse.git
    cd amuse
    ```
2. Set Up the Scripts  
    Ensure you have a directory for scripts (e.g., `~/.amuse/scripts`):

    ```bash
    mkdir -p ~/.amuse/scripts
    ```

  - Copy the AppleScript files (`play_playlist.applescript`, `play_album.applescript`, etc.) into `~/.amuse/scripts`.
3. Install the `amuse` Command  
  - Save the `amuse` shell script (from our previous steps) to `/usr/local/bin/amuse` or `~/bin/amuse`:
    ```bash
    sudo curl -o /usr/local/bin/amuse https://raw.githubusercontent.com/yourusername/amuse/main/amuse
    sudo chmod +x /usr/local/bin/amuse
    ```

 - Alternatively, place it in ~/bin and add ~/bin to your $PATH if it’s not already there:
    ```bash
    echo 'export PATH="$HOME/bin:$PATH"' >> ~/.zshrc
    source ~/.zshrc
    ```

## Usage

Run `amuse` with the following syntax:

    ```bash
    amuse <action> [options] [--background]
    ```
### Actions

- `play`: Play or resume playback (with an optional target like playlist, album, etc.).
- `pause`: Pause playback.
- `next`: Skip to the next track.
- `previous`: Skip to the previous track.
- `stop`: Stop playback.

### Options
- `-pl "Playlist Name"`: Play a specific playlist (e.g., a`muse play -pl "Best of Meany"`).
- `-al "Album Name"`: Play a specific album.
- `-ar "Artist Name"`: Play a specific artist.
- `-rs "Radio Station Name"`: Play a specific radio station.
- `-sg "Song Name"`: Play a specific song.
- `--background`: Run the command silently in the background (no terminal output).

### Examples

- Play a playlist in the background:
    ```bash
    amuse play -pl "Best of Meany" --background

- Play a specific playlist (e.g., amuse play -pl "Best of Meany").

- Play an album:
    ```bash
    amuse play -al "Greatest Hits"

- Pause playback:
    ```bash
    amuse pause

- Skip to the next track:
    ```bash
    amuse next --background

## AppleScripts

`amuse` relies on AppleScript files to interact with Apple Music. These scripts are located in `~/.amuse/scripts` and include:

- next_track_neg.applescript
- next_track.applescript
- play_album.applescript
- play_artist.applescript
- play_playlist.applescript
- play_radiostation.applescript
- play_song.applescript
- playpause.applescript
- stop.applescript

Each script accepts arguments (e.g., playlist name, song name) via the `on run argv` handler. See the scripts for details or modify them to suit your needs.

## Contributing

- Fork the repository.
- Create a new branch for your feature or bug fix.
- Submit a pull request with your changes.
- Suggestions for enhancements (e.g., search functionality, volume control) are welcome!

## License

MIT License (or choose your preferred open-source license).

## Acknowledgements

Inspired by terminal-based music tools like Spotify TUI and the desire for a lightweight Apple Music solution, as discussed on X by [@yacineMTB](https://x.com/yacineMTB).