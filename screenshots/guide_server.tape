# callout left "Port 0 turns | it off" ❮ SSH Port ... Web Port
# callout left "Who can | connect" Auth Mode ... Authorized Keys File
# callout left "Who is | connected" Server  +\S ... Sessions
# callout left "Save the | changes" Apply
Output out/guide_server.txt
Source settings.tape
Set Columns 84
Set Rows 28
Hide
Type "export PS1='$ ' && ds2 -l >/dev/null 2>&1; clear && ds2 -M server"
Enter
Wait+Screen /Server/
Sleep 1s
Show
Screenshot out/guide_server.png
Sleep 200ms
