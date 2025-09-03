on run argv
    tell application "Music"
        try
            previous track
        on error errMsg
            display dialog "Error: Could not skip to previous track. Error: " & errMsg buttons {"OK"} default button "OK"
        end try
    end tell
end run