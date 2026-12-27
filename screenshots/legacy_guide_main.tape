# callout left "Computer | name" dockstarter
# callout top "Version of | DockSTARTer" A:\[[^\]]+\]
# callout top "Version of the | app templates" T:\[[^\]]+\]
# callout left "A menu | item" Configuration
# callout bottom "Open the item" <Select>
# callout bottom "Leave" < Exit >
Output out/legacy_guide_main.txt
Source settings.tape
Set Columns 88
Set Rows 28
Hide
Type "export PS1='$ ' && clear && ds"
Enter
Wait+Screen /Main Menu/
Sleep 1s
Show
Screenshot out/legacy_guide_main.png
Sleep 200ms
