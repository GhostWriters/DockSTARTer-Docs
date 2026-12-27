# callout left "Options | menu" <image>
# callout top "Computer name" <image> +(\S+)
# callout left "Session | flags" \|\|
# callout top "dockstarter.com" <image>.*?\s(<image>)
# callout right "Update | DockSTARTer2" A:\[[^]]+\]
# callout right "Update the | app templates" T:\[[^]]+\]
# callout right "Help, close" \[\?\] ... \[×\]
# callout left "A menu | item" ❮Configuration❯
# callout right "What the | item does" Configure applications and services
# callout bottom "Show the log" \^ Log \^
Output out/guide_main.txt
Source settings.tape
Set Columns 84
Set Rows 26
Hide
Type "export PS1='$ ' && ds2 -l >/dev/null 2>&1; clear && ds2"
Enter
Wait+Screen /Main Menu/
Sleep 1s
Show
Screenshot out/guide_main.png
Sleep 200ms
