#!/bin/bash

# please refer to the README.md file for more information
# This script is used to control Apple Music from the command line
# It uses AppleScript to control Apple Music
# It is intended to be used with the amuse.zsh script

# ----- amuse.zsh -----

# Function to run AppleScript silently (background) or with output
run_applescript() {
    local script=$1
    if [ "$BACKGROUND" = true ]; then
        osascript "$script" > /dev/null 2>&1 &
    else
        osascript "$script"
    fi
}

# Default action
ACTION=""
PLAYLIST=""
ALBUM=""
ARTIST=""
RADIO=""
SONG=""
BACKGROUND=false

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        play)
            ACTION="play"
            shift
            ;;
        pause)
            ACTION="pause"
            shift
            ;;
        next)
            ACTION="next"
            shift
            ;;
        previous)
            ACTION="previous"
            shift
            ;;
        stop)
            ACTION="stop"
            shift
            ;;
        -pl)
            PLAYLIST="$2"
            shift 2
            ;;
        -al)
            ALBUM="$2"
            shift 2
            ;;
        -ar)
            ARTIST="$2"
            shift 2
            ;;
        -rs)
            RADIO="$2"
            shift 2
            ;;
        -sg)
            SONG="$2"
            shift 2
            ;;
        --background)
            BACKGROUND=true
            shift
            ;;
        *)
            echo "Unknown argument: $1"
            echo "Usage: amuse <action> [-pl \"Playlist Name\"] [-al \"Album Name\"] [-ar \"Artist Name\"] [-rs \"Radio Station Name\"] [-sg \"Song Name\"] [--background]"
            exit 1
            ;;
    esac
done

# Directory for AppleScripts (adjust path as needed)
SCRIPT_DIR="$HOME/.amuse/applescripts"

# Ensure script directory exists
mkdir -p "$SCRIPT_DIR"

# Generate and run the appropriate AppleScript
case "$ACTION" in
    play)
        if [ -n "$PLAYLIST" ]; then
            cat > "$SCRIPT_DIR/play_playlist.applescript" << EOL
tell application "Music"
    play playlist named "$PLAYLIST"
end tell
EOL
            run_applescript "$SCRIPT_DIR/play_playlist.applescript"
        elif [ -n "$ALBUM" ]; then
            cat > "$SCRIPT_DIR/play_album.applescript" << EOL
tell application "Music"
    play (first track of album "$ALBUM")
end tell
EOL
            run_applescript "$SCRIPT_DIR/play_album.applescript"
        elif [ -n "$ARTIST" ]; then
            cat > "$SCRIPT_DIR/play_artist.applescript" << EOL
tell application "Music"
    play (first track of artist "$ARTIST")
end tell
EOL
            run_applescript "$SCRIPT_DIR/play_artist.applescript"
        elif [ -n "$RADIO" ]; then
            cat > "$SCRIPT_DIR/play_radiostation.applescript" << EOL
tell application "Music"
    play radio station named "$RADIO"
end tell
EOL
            run_applescript "$SCRIPT_DIR/play_radiostation.applescript"
        elif [ -n "$SONG" ]; then
            cat > "$SCRIPT_DIR/play_song.applescript" << EOL
tell application "Music"
    play (first track of name "$SONG")
end tell
EOL
            run_applescript "$SCRIPT_DIR/play_song.applescript"
        else
            cat > "$SCRIPT_DIR/play.applescript" << EOL
tell application "Music"
    playpause
end tell
EOL
            run_applescript "$SCRIPT_DIR/play.applescript"
        fi
        ;;
    pause)
        cat > "$SCRIPT_DIR/playneg.applescript" << EOL # playneg is the pause action
tell application "Music"
    pause
end tell
EOL
        run_applescript "$SCRIPT_DIR/playneg.applescript" # playneg is the pause action
        ;;
    next)
        cat > "$SCRIPT_DIR/next.applescript" << EOL
tell application "Music"
    next track
end tell
EOL
        run_applescript "$SCRIPT_DIR/next.applescript"
        ;;
    previous)
        cat > "$SCRIPT_DIR/nextneg.applescript" << EOL # nextneg is the previous action
tell application "Music"
    previous track
end tell
EOL
        run_applescript "$SCRIPT_DIR/nextneg.applescript" # nextneg is the previous action
        ;;
    stop)
        cat > "$SCRIPT_DIR/stop.applescript" << EOL
tell application "Music"
    stop
end tell
EOL
        run_applescript "$SCRIPT_DIR/stop.applescript"
        ;;
    *)
        echo "Unknown action: $ACTION"
        echo "Usage: amuse <action> [-pl \"Playlist Name\"] [-al \"Album Name\"] [-ar \"Artist Name\"] [-rs \"Radio Station Name\"] [-sg \"Song Name\"] [--background]"
        exit 1
        ;;
esac