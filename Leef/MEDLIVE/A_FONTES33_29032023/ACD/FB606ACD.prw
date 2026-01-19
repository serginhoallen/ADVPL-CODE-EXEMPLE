#Include 'Protheus.ch'

User Function FB606ACD()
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

	AADD( aParamBox, { 1, "Local de Impressão"		, cCodCB5	, "@!", "Vazio() .or. EXISTCPO('CB5')", "CB5", "", 50, .T. } )

	If ParamBox( aParamBox, "Regeração de Etiquetas - FB606ACD", @aRet, bOK, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )
		cCodCB5 := aRet[1]
		GeraEtq(cCodCB5 )
	Endif

Return


Static Function GeraEtq(cCodCB5)
	Local cCodEtiDe		:= ""
	Local cCodEtiAte	:= ""
	Local nQtdDiv		:= 0
	Local nQtdSom		:= 0
	
	aEtiquetas 	:= {}
	nQtdTot	:= SDB->DB_QUANT
	nQuant 	:= 0
	nQtdSom	:= 0
						
	SB8->(DbSetOrder(5))
		
	SB1->(DbSetOrder(1))
	SB1->(DBSeek(xFilial("SB1") + SDB->DB_PRODUTO ))
		
	SB5->(DbSetOrder(1))
	SB5->(DBSeek(xFilial("SB5") + SDB->DB_PRODUTO ))
		
	DbSelectArea("DC8")
	DC8->(DbSetOrder(1))
	if DC8->(DBSeek(xFilial("DC8") + SDB->DB_ESTFIS ))
		IF DC8->DC8_TPESTR == "2"
			nQtdDiv	:= SB1->B1_QE
		ELSEIF DC8->DC8_TPESTR == "1"
			nQtdDiv	:= SB5->B5_QEL
		EndIf
		
		IF DC8->DC8_TPESTR == "5"
			IF	DC8->(DBSeek(xFilial("DC8") + SDB->DB_ESTDES ))
				IF DC8->DC8_TPESTR == "2"
					nQtdDiv	:= SB1->B1_QE
				ELSEIF 	DC8->DC8_TPESTR == "1"
					nQtdDiv	:= SB5->B5_QEL	
			 	EndIf
			EndIf	 
		ENDIF
							
		IF nQtdDiv <= 0
			MsgStop("Parametros de Impressao de Etiquetas estao em branco. Etiquetas nao serao impressas.","Aviso",.T.)
			nQtdSom := nQtdTot
		endif
		
		nQuant	:= nQtdTot / nQtdDiv
		While nQtdSom < nQtdTot
					
			nQtdSom 	+= nQtdDiv
			aRet 		:= {}
						
			IF nQtdSom > nQtdTot
				nQtdSom -= nQtdDiv
				nQtdDiv := SB1->B1_QE
				nQtdSom += nQtdDiv
			endif
								
			SB8->(DBSeek(xFilial("SB9") + SDB->DB_PRODUTO + SDB->DB_LOTECTL ))
						
			aadd(aRet,SDB->DB_PRODUTO)  	//1-codigo do produto
			aadd(aRet,nQtdDiv)      		//2-quantidade
			aadd(aRet,__cUserID)   			//3-codigo do usuario
			aadd(aRet,SDB->DB_DOC)     		//4-nota fiscal de entrada
			aadd(aRet,SDB->DB_SERIE)   		//5-serie da NF de entrada
			aadd(aRet,SDB->DB_CLIFOR)   	//6-codigo do fornecedor
			aadd(aRet,SDB->DB_LOJA)    		//7-Loja do fornecedor
			aadd(aRet,"")    				//8-Pedido de compra
			aadd(aRet,SDB->DB_LOCALIZ) 		//9-Localizacao
			aadd(aRet,SDB->DB_LOCAL)   		//10-Almoxarifado
				
			aadd(aRet,"")        			//11-OP
			aadd(aRet,"")   				//12-Numero de Sequencia
			aadd(aRet,"")     				//13-nota fiscal de SAIDA
			aadd(aRet,"")    				//14-serie da NF de SAIDA
			aadd(aRet,"")   				//15-codigo da etiqueta do cliente
			aadd(aRet,SDB->DB_LOTECTL)  	//16-Lote
			aadd(aRet,"")     				//17-Sub-Lote
			aadd(aRet,SB8->B8_DTVALID) 	 	//18-data de validade
			aadd(aRet,"")        			//19-centro de custo
			aadd(aRet,"")    				//20-Armazem Original
			aadd(aRet,"")   				//21-Codigo do Pallet
			aadd(aRet,"")     				//22-OP para qual o produto foi requisitado
			aadd(aRet,"")   				//23-Numero de Serie
			aadd(aRet,"")    				//24-Origem
			aadd(aRet,"")    				//25-CB0_ITNFE
		
								// Grava a Etiqueta na CB0
			cCodEti := CBGrvEti("01",aRet,nil)
			aADD(aEtiquetas,cCodEti)
								//ConOut(cCodEti)
			IF Empty(cCodEtiDe)
				cCodEtiDe := cCodEti
				cCodEtiAte:= cCodEti
			else
				cCodEtiAte := cCodEti
			endif
		
		End

		// Dispara a impressao da Etiqueta
		IF Len(aEtiquetas) > 0
			U_FB601ACD(cCodCB5,cCodEtiDe,cCodEtiAte,aEtiquetas)
			cCodEtiDe := ""
			cCodEtiAte:= ""
			aRet := {}
			aEtiquetas := {}
		endif

	endif


REturn

