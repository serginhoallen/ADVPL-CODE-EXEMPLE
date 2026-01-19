#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MBRWBTN   ¦ Autor ¦      ¦ Data ¦ 2021/12/03 	          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Este ponto de entrada tem por finalidade, validar se a      ¦¦¦
¦¦¦rotina selecionada na MBrowse será executada ou não a partir do retorno¦¦¦ 
¦¦¦lógico do ponto de entrada.				                              ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


USER FUNCTION MBRWBTN
	local lRet := .T.
	local aArea := getArea()
	local nRecno := paramixb[2]
	local cOption := paramixb[3]
	local cFunName := paramixb[4]
	//Bloqueio de Impressao
	local lBlqImpr := GetMv("MV_XBLQIMP",,.F.)
	//Para impressao pedido de compras A120IMPRI
	loca cConaAprov:= ""
	local cFilDoc := ""
	local cDocto := ""
	local cTipo := ""

	if lBlqImpr
		if(cFunName == "A120IMPRI")
			MsgInfo("Rotina descontinuada, utilizar nova Capa do Pedido (MBRWBTN")
			restArea(aArea)
			return .F.
		endif
		if cFunName == "MATR110"
			MsgInfo("Rotina descontinuada, utilizar nova Capa do Pedido (MBRWBTN")
			restArea(aArea)
			return .F.
		endif
	endif
restArea(aArea)
return lRet
