#Include 'Protheus.ch'


/*/{Protheus.doc} CNTA300
//TODO  MVC da rotina de contratos - usado para validações
@author marcio.borges
@since 26/11/2018
@version 1.0
@return ${return}, ${return_description}

@type function
/*/
User Function CNTA300()

	//POS. TIPO DESCRIÇÃO 
	// 	1 	O 	Objeto do formulário ou do modelo, conforme o caso 
	//	2 	C 	ID do local de execução do ponto de entrada 
	//	3 	C 	ID do formulário

	Local oForm 	:= PARAMIXB[1]
	Local cIdLocal 	:= PARAMIXB[2]
	Local cIdForm 	:= PARAMIXB[3]
	Local cTipoGCT  
	Local lRet := .T.
	If  Inclui .Or. Altera
		//Alert("Entrou PE CNTA300 - " + cIdLocal)
		If cIdLocal == "FORMPOS"
			cTipoGCT := SuperGetMV("MV_TPGCT",," ")
			If M->CN9_TPCTO $ cTipoGCT
				If Empty(M->CN9_NFCMD)
					Aviso("Preenchimento Obrigatório", "É obrigatório o preenchimento do campo 'Nota Fiscal Comodato' (CN9_NFCMD) para o tipo de contrato infromado!", {"Ok"})
					lRet := .F.
				Endif
			Endif
		Endif
	Endif

Return lRet