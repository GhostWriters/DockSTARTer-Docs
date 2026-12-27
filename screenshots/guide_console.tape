# callout right "Open, close" v Console v
# callout right "Resize" \[▲\]─?━?\[▼\]
# callout right "What it | answered" (Dozzle is \w+)
# callout bottom "Type a command" --list-enabled
Output out/guide_console.txt
Source settings.tape
Set Columns 100
Set Rows 30
Hide
Type "export PS1='$ ' && ds2 -l >/dev/null 2>&1; clear && ds2 -y --config-panel console >/dev/null 2>&1; clear; ds2"
Enter
Wait+Screen /Main Menu/
Sleep 1s
F10
Sleep 700ms
Alt+n
Sleep 300ms
Type "--status dozzle"
Enter
Sleep 2s
Type "--list-enabled"
Sleep 500ms
Show
Screenshot out/guide_console.png
Sleep 200ms
Hide
Ctrl+\
Sleep 1s
Type "clear; ds2 -y --config-panel log"
Enter
Wait+Screen /set to: log/
