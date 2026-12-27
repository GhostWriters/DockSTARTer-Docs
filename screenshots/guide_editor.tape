# callout left "A tab | per file" ▸\.env◂ ... \.env\.app\.dozzle
# callout left "Marks | a change" (~) *❮
# callout right "Refresh, | help, close" \[↺\] ... \[×\]
# callout right "Layout, | maximize" \[▤\] ... \[□\]
# callout right "Close | this file" \[×\].*(\[×\])
# callout left "Insert or | overwrite" INS
# callout bottom "Save the | changes" Save
# callout bottom "Tidy up | the files" Refresh
Output out/guide_editor.txt
Source settings.tape
Set Columns 100
Set Rows 32
Hide
Type "export PS1='$ ' && ds2 -l >/dev/null 2>&1; clear && ds2 --edit-app dozzle"
Enter
Wait+Screen /Configure Dozzle/
Sleep 1s
Down@100ms 4
End
Left
Backspace
Type "1"
Sleep 700ms
Show
Screenshot out/guide_editor.png
Sleep 200ms
