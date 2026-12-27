# callout right "What a click | does" ❮Add Adguard❯
# callout right "More for | this app" Rename Instance ... Copy Link
# callout right "Copy and | paste" Clipboard +▸
# callout right "Help on | this app" Help
Output out/guide_right_click.txt
Source settings.tape
Set Columns 92
Set Rows 30
Hide
Type "export PS1='$ ' && ds2 -l >/dev/null 2>&1; clear && ds2 -S"
Enter
Wait+Screen /Adminer/
Sleep 1s
Down
F3
Sleep 900ms
Show
Screenshot out/guide_right_click.png
Sleep 200ms
