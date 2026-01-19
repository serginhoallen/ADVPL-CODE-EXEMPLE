#include "protheus.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ vZZ9APV  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/12/18	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para validar o campo Aprovador do cadastro ZZ9	 	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function vZZ9APV()
	local lRet := .T.
	local aArea := getArea()
	local gwUsrApv := M->ZZ9_USRAPV
	
	if DtoS(Date()) <= '20190201'
		return .T.
	endif
		
	if Empty(gwUsrApv)
		restArea(aArea)
		return .F.
	endif
	
	M->ZZ9_NOMAPV := UsrFullName(gwUsrApv)
	
	restArea(aArea)
return lRet