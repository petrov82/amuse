on run argv
    tell application "Music"
        try
            next track
        on error errMsg
            display dialog "Error: Could not skip to next track. Error: " & errMsg buttons {"OK"} default button "OK"
        end try
    end tell
end run