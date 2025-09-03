on run argv
    if (count of argv) < 1 then
        display dialog "Please provide a playlist name." buttons {"OK"} default button "OK"
        return
    end if
    
    tell application "Music"
        try
            play playlist named (item 1 of argv)
        on error errMsg
            display dialog "Error: Could not find or play playlist '" & (item 1 of argv) & "'. Error: " & errMsg buttons {"OK"} default button "OK"
        end try
    end tell
end run