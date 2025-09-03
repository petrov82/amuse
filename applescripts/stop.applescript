on run argv
    tell application "Music"
        try
            stop
        on error errMsg
            display dialog "Error: Could not stop. Error: " & errMsg buttons {"OK"} default button "OK"
        end try
    end tell
end run