#INCLUDE "TOTVS.CH"
#include "protheus.ch"

/*/{Protheus.doc} ValidCC
Ponto de Entrada na LinOk da GetDados do MATA103

@type		function
@author		Eurai Rapelli
@since 		2020.02.03

@obs		Atualização 2020.02.03. Eurai Rapelli -  #51282 - PRE NOTAS NAO RECONHECENDO RATEIO DE CENTRO DE CUSTO
/*/ 
User Function MT140LOK()
	Local aArea	    := GetArea()
	Local lRet 	    := ParamIxb[1]

	If AllTrim(FunName()) = 'MATA140'  // Pre Nota
		If Empty(cESPECIE)
			MsgInfo("MT140LOK - O campo espécie é obrigatório, favor informar.")
			lRet := .F.
		EndIf

		nDias := DateDiffDay(dDatabase, dDemissao)

		If nDias > 365
			Alert("Verifique se a Data de Emissão está correta [MT140LOK]")
		EndIf

	EndIf

	RestArea(aArea)
Return(lRet)
