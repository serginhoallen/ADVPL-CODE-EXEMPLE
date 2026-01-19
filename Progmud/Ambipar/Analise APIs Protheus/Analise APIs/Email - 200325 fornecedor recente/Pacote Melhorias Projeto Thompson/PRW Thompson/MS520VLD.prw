#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"


/*/{Protheus.doc} MS520VLD
Ponto de Entrada na exclusao apos nota fiscal

@type		function
@author		Anderson Fernandes
@since 		2021.11.23
/*/

User Function MS520VLD()
	Local _aAreas   := GetArea()
	Local lRet      := .T.
	Local cUser     := GetMv("MV_XCNCNFS")
	Local cMVSerie  := GetMv("MV_AMF2SER")

//Somente para notas fiscais de serviço
//  If AllTrim(SF2->F2_ESPECIE) == "RPS" 
	If AllTrim(SF2->F2_SERIE) $ cMVSerie //- Ajuste TOTVS - Sérgio 21/08/25
		If !(__cUserId $ cUser)
			If Month(SF2->F2_EMISSAO) < Month(Date()) .and. day(Date()) > 2
				MsgStop("Não é possível excluir nota de serviço de meses anteriores ao mes vigente.","ATENCAO")
				lRet := .F.
			EndIf
		EndIf
	EndiF
	RestArea(_aAreas)
return lRet
