#include "protheus.ch"

User Function STFILTM()

Local aGrps := {}
Local cSetor := ''
Local _x

aGrps := UsrRetGrp(, __cUserID)

for _x:= 1 to len(aGrps)
	cGrupo := alltrim(GrpRetName(aGrps[_x]))
	
	Do Case
		Case cGrupo == 'TM ALMOXARIFADO'
			cSetor += '1|'
		Case cGrupo == 'TM PCP'
			cSetor += '2|'
	EndCase
	
next
if !empty(cSetor)
	cSetor += '3'
endif

Return( cSetor )