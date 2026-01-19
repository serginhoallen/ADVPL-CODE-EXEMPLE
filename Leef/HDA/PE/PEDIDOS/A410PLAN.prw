#include 'totvs.ch'

/*/{Protheus.doc} A410PLAN
Acesso à Planilha Financeira (MATA410). Permite ou não a inclusão da opcao em "Outras Ações"
@type function
@author bruno.silva
@since 19/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function A410PLAN()

	Local lRet := .T.
	
	If INCLUI .Or. ALTERA
		//20190129 lRet := .F.
	EndIf

Return lRet