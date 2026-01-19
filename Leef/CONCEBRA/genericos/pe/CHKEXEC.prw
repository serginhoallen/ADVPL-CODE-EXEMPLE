#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ CHKEXEC  ¦ Autor ¦      ¦ Data ¦ 2021/12/03 	          	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦O ponto de entrada CHKEXEC é disparado ao executar uma 	  ¦¦¦
¦¦¦rotina no menu. Caso seu retorno seja F  a rotina não é executada. 	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


USER FUNCTION CHKEXEC 
	local lRet := .T.
	local aArea := getArea()
	local cFunName := paramixb
	//Bloqueio de Impressao
	local lBlqImpr := GetMv("MV_XBLQIMP",,.F.)
	//Para impressao pedido de compras A120IMPRI
	loca cConaAprov:= ""
	local cFilDoc := ""
	local cDocto := ""
	local cTipo := ""

	if lBlqImpr
		if "MATR110" $ cFunName
			MsgInfo("Rotina descontinuada, utilizar nova Capa do Pedido (MBRWBTN)")
			restArea(aArea)
			return .F.
		endif
	endif
restArea(aArea)
return lRet
