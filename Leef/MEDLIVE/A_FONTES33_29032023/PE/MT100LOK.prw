#Include 'Protheus.ch'
#Include "RwMake.ch"

// -- autor: Alisson R. Teles data: 28/07/15
User Function MT100LOK()
	Local aTRB   := GetaRea()
	Local lValid := .T.


	
	If ISINCALLSTACK("MATA103")
		lValid := u_validDE()
	EndIf
	
    //ALERT("na linhaok lLoop é "+if(lLoop,"V","F"))

	RestArea(aTRB)
Return lValid


User Function validDE(nLin,lVisual)
	Local lValid := .T.
	Local cMSG   := 'Produto com controle de Lote e Tes com controle de Estoque:' + chr(13)+chr(10)+'Preencher campo Lote do item!'

	Local cProd   := ''
	Local cLocal  := ''
	Local cTes    := ''
	Local cLoteCTl:= ''

	Default lVisual := .T.
	Default nLin    := n
	
	cProd   := GdFieldGet('D1_COD',nLin)
	cLocal  := GdFieldGet('D1_LOCAL',nLin)
	cTes    := GdFieldGet('D1_TES',nLin)
	cLoteCTl:= GdFieldGet('D1_LOTECTL',nLin)	
	
	// -- posiciona na tes especifica
	SF4->(msSeek( xFilial('SF4') + cTes))
	
	// -- posiciona no produto
	if SB1->(msSeek( xFilial('SB1') + cProd + cLocal))
		
		// -- SE ITEM CONTROLA RASTRO
		If SB1->B1_RASTRO $ 'SL' 	.and. SF4->F4_ESTOQUE == 'S' .and. empty(cLoteCTl)	
			
			if lVisual
				msgInfo(cMsg)
			else
				//conout(cMsg)
			endif
			
			lValid := .F.
		endif
	endif	

Return lValid
