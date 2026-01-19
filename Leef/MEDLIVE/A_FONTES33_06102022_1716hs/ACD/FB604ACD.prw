#Include 'Protheus.ch'

/*
Rotina de Geração de Novas etiquetas de Produto
*/

User Function FB604ACD()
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
	
	Local cCodCB5  := Space(06)
	Local cCodCB0  := Space(10)
	Local nQtde	   := 0
	Local nTotal   := 0

	AADD( aParamBox, { 1, "Local de Impressão"		, cCodCB5	, "@!", "Vazio() .or. EXISTCPO('CB5')", "CB5", "", 50, .T. } )
	AADD( aParamBox, { 1, "Etiqueta Base"			, cCodCB0	, "@!", "Vazio() .or. ExistCPO('CB0')", "CB0", "", 50, .T. } )
	AADD( aParamBox, { 1, "Quantidade na Etiqueta"	, nQtde		, "@e 999,999", "", "", "", 50, .F. } )
	AADD( aParamBox, { 1, "Numero de Etiquetas"		, nTotal	, "@e 999,999", "", "", "", 50, .T. } )
	
	While .T.
	
		If ParamBox( aParamBox, "Regeração de Novas Etiquetas - FB604ACD", @aRet, bOK, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )
			
			cCodCB5 := aRet[1]
			cCodCB0 := aRet[2]
			nQtde 	:= aRet[3]
			nTotal 	:= aRet[4]
			
			GeraEtq(cCodCB5, cCodCB0, nQtde, nTotal)
				
		Else
			Exit
		Endif
	
	End
Return



Static Function GeraEtq(cCodCB5, cCodCB0,nQtde,nTotal)
	Local nTotEtq := 0
	Local aEtq 	  := {}
	Local aEtiquetas := {}
	Local cCodEti	 := ""
	Local cCodEtiDe	 := ""
	Local cCodEtiAte := ""

	Default nQtde := 0
	Default nTotal:= 0


	DbSelectArea("CB0")
	DbSetOrder(1)
	IF CB0->(MsSeek(xFilial("CB0") + cCodCB0 ))
		IF Empty(nQtde)
			nQtde := CB0->CB0_QTDE
		endif

		For _x := 1 to nTotal
			aADD(aEtq,Array(25))
		
			aEtq[_x,01]	:= CB0->CB0_CODPRO
			aEtq[_x,02]	:= nQtde
			aEtq[_x,03]	:= __cUserID
			aEtq[_x,04]	:= CB0->CB0_NFENT
			aEtq[_x,05]	:= CB0->CB0_SERIEE
			aEtq[_x,06]	:= CB0->CB0_FORNEC
			aEtq[_x,07]	:= CB0->CB0_LOJAFO
			aEtq[_x,08]	:= ""
			aEtq[_x,09]	:= CB0->CB0_LOCALI
			aEtq[_x,10]	:= CB0->CB0_LOCAL
			aEtq[_x,11]	:= ""
			aEtq[_x,12]	:= ""
			aEtq[_x,13]	:= ""
			aEtq[_x,14]	:= ""
			aEtq[_x,15]	:= ""
			aEtq[_x,16]	:= CB0->CB0_LOTE
			aEtq[_x,17]	:= ""
			aEtq[_x,18]	:= CB0->CB0_DTVLD
			aEtq[_x,19]	:= ""
			aEtq[_x,20]	:= ""
			aEtq[_x,21]	:= ""
			aEtq[_x,22]	:= ""
			aEtq[_x,23]	:= ""
			aEtq[_x,24]	:= ""
			aEtq[_x,25]	:= ""
		next
	Endif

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

