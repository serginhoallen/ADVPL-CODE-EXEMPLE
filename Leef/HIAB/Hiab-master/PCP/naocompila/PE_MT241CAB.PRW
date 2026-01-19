#INCLUDE "PROTHEUS.CH"
User Function MT241CAB()  
Local oNewDialog  := PARAMIXB[1]      
Local aCp:=Array(2,2)  
aCp[1][1]="D3_OPPICKL"  
IF PARAMIXB[2]==3   
	aCp[1][2]=SPAC(10)   
	@ 1.6,44.5 SAY "OPPICKL" OF oNewDialog   
	@ 1.5,46.5 MSGET aCp[1][2] SIZE 40,08 OF oNewDialog   
EndIf
return(aCp)  


