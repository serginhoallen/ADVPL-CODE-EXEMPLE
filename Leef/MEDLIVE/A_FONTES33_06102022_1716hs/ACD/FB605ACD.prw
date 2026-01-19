#Include 'Protheus.ch'

/*
Rotina de Geração de Novas etiquetas de Produto
*/

User Function FB605ACD()
	Local aRet := {}
	Local aParamBox := {}
	Local bOk := {|| .T. }
	Local aButtons := {}
	Local lCentered := .T.
	Local nPosX := 0
	Local nPosY := 0
	Local oDlg := nil
	Local cLoad := ""
	Local lCanSave := .F.
	Local lUserSave := .F.
	Local lRet := .F.
	
	Local cProd		:= Space(Len(CB0->CB0_CODPRO))
	Local cDoc		:= Space(Len(CB0->CB0_NFENT))
	Local cLocaliz	:= Space(Len(CB0->CB0_LOCALI))
	Local cLocal	:= Space(Len(CB0->CB0_LOCAL))
	Local cLote		:= Space(Len(CB0->CB0_LOTE))
	Local dDtValid	:= CtoD("")
	Local nQtde	   := 0
	Local nTotal   := 0


	AADD( aParamBox, { 1, "Local de Impressão"		, cCodCB5	, "@!", "Vazio() .or. EXISTCPO('CB5')", "CB5", "", 50, .T. } )
	AADD( aParamBox, { 1, "Produto"					, cProd		, "@!", "", "SB1", "", 50, .T. } )
	AADD( aParamBox, { 1, "Pedido"					, cDoc		, "@!", "", "SC5", "", 40, .T. } )
	AADD( aParamBox, { 1, "Local"					, cLocal	, "@!", "", "NNR", "", 20, .T. } )
	AADD( aParamBox, { 1, "Endereço"				, cLocaliz	, "@!", "", "SBE", "", 40, .T. } )
	AADD( aParamBox, { 1, "Validade"				, dDtValid	, "@!", "", "", "", 50, .T. } )
	AADD( aParamBox, { 1, "Quantidade"				, nQtde		, "@e 999,999", "", "", "", 30, .T. } )
	AADD( aParamBox, { 1, "Numero de Etiquetas"		, nTotal	, "@e 999,999", "", "", "", 30, .T. } )
	
	While .T.
	
		If ParamBox( aParamBox, "Geração de Novas Etiquetas - FB605ACD", @aRet, bOK, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )
			
			cProd		:= aRet[01]
			cDoc		:= aRet[02]
			cLocal		:= aRet[03]
			cLocaliz	:= aRet[04]
			cLote		:= aRet[05]
			dDtValid	:= aRet[06]
			nQtde	   	:= aRet[07]
			nTotal   	:= aRet[08]
			
			GeraEtq(cCodCB5, cProd, cDoc, cLocal,cLocaliz,cLote,dDtValid,nQtde,nTotal)
				
		Else
		
			Exit
	
		Endif
	
	End
Return



Static Function GeraEtq(cCodCB5, cProd, cDoc, cLocal,cLocaliz,cLote,dDtValid,nQtde,nTotal)
	Local nTotEtq := 0
	Local aEtq 	  := {}
	Local aEtiquetas := {}
	Local cCodEti	 := ""
	Local cCodEtiDe	 := ""
	Local cCodEtiAte := ""

	Default nQtde := 0
	Default nTotal:= 0

	For _x := 1 to nTotal
		aADD(aEtq,Array(25))
	
		aEtq[_x,01]	:= cProd
		aEtq[_x,02]	:= nQtde
		aEtq[_x,03]	:= __cUserID
		aEtq[_x,04]	:= cDoc
		aEtq[_x,05]	:= ""
		aEtq[_x,06]	:= ""
		aEtq[_x,07]	:= ""
		aEtq[_x,08]	:= ""
		aEtq[_x,09]	:= cLocaliz
		aEtq[_x,10]	:= cLocal
		aEtq[_x,11]	:= ""
		aEtq[_x,12]	:= ""
		aEtq[_x,13]	:= ""
		aEtq[_x,14]	:= ""
		aEtq[_x,15]	:= ""
		aEtq[_x,16]	:= cLote
		aEtq[_x,17]	:= ""
		aEtq[_x,18]	:= dDtValid
		aEtq[_x,19]	:= ""
		aEtq[_x,20]	:= ""
		aEtq[_x,21]	:= ""
		aEtq[_x,22]	:= ""
		aEtq[_x,23]	:= ""
		aEtq[_x,24]	:= ""
		aEtq[_x,25]	:= ""
	next


	For _xi := 1 to Len(aEtq)

		cCodEti := CBGrvEti("01",aEtq[_xi],nil)
		aADD(aEtiquetas,cCodEti)
					
		IF Empty(cCodEtiDe)
			cCodEtiDe := cCodEti
			cCodEtiAte:= cCodEti
		else
			cCodEtiAte := cCodEti
		endif
					
	next

// Dispara a impressao da Etiqueta
	IF Len(aEtiquetas) > 0
		U_FB601ACD(cCodCB5,cCodEtiDe,cCodEtiAte,aEtiquetas)
		cCodEtiDe := ""
		cCodEtiAte:= ""
		aRet := {}
		aEtiquetas := {}
	endif


Return


