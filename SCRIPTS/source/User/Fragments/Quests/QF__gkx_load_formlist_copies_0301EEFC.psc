;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname Fragments:Quests:QF__gkx_load_formlist_copies_0301EEFC Extends Quest Hidden Const

;BEGIN FRAGMENT Fragment_Stage_0000_Item_00
Function Fragment_Stage_0000_Item_00()
;BEGIN CODE
int n = 0
while (n < listPairs.length)
     debug.trace(self + ": Preloaded formlist copy value = " + listPairs[n].getSize() + " " + listPairs[n+1].getSize())     
     int count = 0
     while (listPairs[n].getSize() > count)
          listPairs[n+1].AddForm(listPairs[n].getAt(count))
          count += 1
     endWhile
     debug.trace(self +":Loaded formlist copy value = " + listPairs[n+1].getSize())
     n+=2
endwhile
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

FormList[] Property listPairs Auto Const
