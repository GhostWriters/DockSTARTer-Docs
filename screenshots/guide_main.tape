# callout left "Options | icon" <image>
# callout right "Options icon's | right-click menu" DockSTARTer2.*\[×\] (┃) ... Help +(┃)
# callout top "Computer name" (\S+) +<image>
# callout left "Session | flags" \|\|
# callout top "dockstarter.com" <image>.*?\s(<image>)
# callout right "Update | DockSTARTer2" A:\[[^]]+\]
# callout right "Update the | app templates" T:\[[^]]+\]
# callout right "Help, close" \[\?\] ... \[×\]
# callout left "A menu | item" ❮Configuration❯
# callout right "What the | item does" Open the Options menu.*does\.
# callout bottom "Show the log" \^ Log \^
Output out/guide_main.txt
Source settings.tape
Set Columns 84
Set Rows 44
Hide
Type "export PS1='$ ' && ds2 -l >/dev/null 2>&1; clear && ds2"
Enter
Wait+Screen /Main Menu/
Sleep 1s
Alt+p
Sleep 500ms
F3
Sleep 900ms
Show
Screenshot out/guide_main.png
Sleep 200ms
