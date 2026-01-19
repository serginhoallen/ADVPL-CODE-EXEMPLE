#Include "Protheus.ch"
#Include "RwMake.ch"
#Include "TbiConn.ch"
#Include "totvs.ch"

User Function MT120APV()

	Local cGrp := "" //Grupo de aprovação
	Local cUser := A120ChUEAI()

	If Type("_lAltPed") == "U"
		_lAltPed := .F.
	EndIf

	If !_lAltPed // Se sofrer alteração de Quantidade e valor //

		dbSelectArea("SY1")
		dbSetOrder(3)
		If MsSeek(xFilial()+cUser)
			cGrp := If(!Empty(Y1_GRAPROV),SY1->Y1_GRAPROV,cGrp)
		EndIf

		cGrp:= If(Empty(SC7->C7_APROV),cGrp,SC7->C7_APROV)

		ALTERA := .F.
		lRelib := .F.
		lAlcPedCTB := .F.
	
	EndIf

Return cGrp

/*/{Protheus.doc} A120ChUEAI
	Em integrações EAI com TOP RM a tag <UserInternalId> substitui 
	a variável pública cUserName para validações de Comprador 
	e em cache mantem-se o usuário do Job.
@type function
@author leonardo.magalhaes
@since 11/18/2020
@version 1.0
@return cRet, character, ID do Usuário (USR_ID).
/*/
Static Function A120ChUEAI()

	Local cRet 		 :=  ""
	Local lRestInc   := Iif(SuperGetMv("MV_RESTINC",,"N")=="S",.T.,.F.)
	Local lSlmUsr    := Iif(SuperGetMv("MV_SLMPUSR",,"N")=="S",.T.,.F.)
	Local nPUser     := 0
    Static cCacheUsr  := RetCodUsr()

	If l120auto .And. (IsIntegTop() .And. (lRestInc .Or. lSlmUsr))
		If INCLUI .Or. ALTERA
			nPUser:= aScan(aAutoItens[1], {|x| AllTrim(x[1]) == "C7_USER"})
			If nPUser > 0
				cRet:= aAutoItens[1,nPUser,2]
			EndIf
		Else
			cRet := SC7->C7_USER
		EndIf
		cA120User := Iif(INCLUI .Or. ALTERA, cRet, SC7->C7_USER)
	Else
		cRet := cCacheUsr
	EndIf

Return cRet
