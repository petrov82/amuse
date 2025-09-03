-- The scripts above include basic error handling with 
-- `try/on error` blocks to display dialog boxes if 
-- something goes wrong. For a CLI tool, you might want to 
-- suppress dialogs and output errors to the terminal instead:

on run argv
    if (count of argv) < 1 then
        display dialog "Please provide at least a song name." buttons {"OK"} default button "OK"
        return
    end if
    
    set songName to item 1 of argv
    set artistName to ""
    if (count of argv) > 1 then
        set artistName to item 2 of argv
    end if
    
    tell application "Music"
        try
            if artistName is not "" then
                play (first track of name songName of artist artistName)
            else
                play (first track of name songName)
            end if
        on error errMsg
            display dialog "Error: Could not find or play song '" & songName & "' by '" & artistName & "'. Error: " & errMsg buttons {"OK"} default button "OK"
        end try
    end tell
end run