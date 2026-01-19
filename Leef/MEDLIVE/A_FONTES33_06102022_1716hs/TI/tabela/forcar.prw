
#include "Protheus.ch"
User function CriaTB
local aTabC := {"V20"}
local ll := 1 
// local aTabC := {"ZZR"}
For ll:=1 to len(aTabC)
    CHKFILE(aTabC[ll])
    DbSelectarea(aTabC[ll])
    DbGotop()
	Alert("Tabela " + aTabC[ll] + ' OK !')
Next ll
Return   
