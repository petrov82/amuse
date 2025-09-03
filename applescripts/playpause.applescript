on run argv
    tell application "Music"
        try
            playpause
        on error errMsg
            display dialog "Error: Could not play/pause. Error: " & errMsg buttons {"OK"} default button "OK"
        end try
    end tell
end run