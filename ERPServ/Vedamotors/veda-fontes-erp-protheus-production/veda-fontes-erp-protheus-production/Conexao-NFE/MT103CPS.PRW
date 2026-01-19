/*/{Protheus.doc} MT103CPS
	(Ponto de entrada utilizado para informar a consulta padrão no campo F1_SERIE localizado no cabeçalho do Documento de Entrada.)
	@type  Function
	@author Willian Wamser
	@since 22/07/2024
	@version 1.0.0
	@localization (Function NfeCabDoc - Rotina de tratamento do cabeçalho do documento de entrada)
	@see (https://tdn.totvs.com/pages/releaseview.action?pageId=6085805)
	/*/

USER FUNCTION MT103CPS()

// Ponto de chamada ConexãoNF-e sempre como primeira instrução.
	U_GTPE022()

	//If
	//	Regra existente
	//	[...]
	//EndIf

Return
