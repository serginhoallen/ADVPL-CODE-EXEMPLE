#INCLUDE "TOTVS.CH"

User Function FA740BRW()
	Local aSLmenu740 	:= {}
	Local aSpeedLeef	:= {}
	if FINDFUNCTION("U_SL740Mnu")	
		aSLmenu740  := U_SL740Mnu(aSpeedLeef)
		aSpeedLeef	:= aSLmenu740
	endif	
	aSpeedLeef:=U_SntdMnu(aSpeedLeef)
Return (aSpeedLeef)



