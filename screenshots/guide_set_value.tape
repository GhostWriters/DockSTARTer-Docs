# callout left "Type a | value" > \S+
# callout left "Or pick | one" Original Value +" ... Mount Folder
# callout bottom "Use this value" Done
# callout bottom "Back to the | saved value" Reset
Output out/guide_set_value.txt
Source settings.tape
Set Columns 84
Set Rows 32
Hide
Type "export PS1='$ ' && ds2 -l >/dev/null 2>&1; clear && ds2 --env-edit DOCKER_VOLUME_STORAGE"
Enter
Wait+Screen /Set Value/
Sleep 1s
Show
Screenshot out/guide_set_value.png
Sleep 200ms
