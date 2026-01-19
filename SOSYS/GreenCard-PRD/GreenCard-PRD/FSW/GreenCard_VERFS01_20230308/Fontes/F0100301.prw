#Include "Protheus.ch"
#Include 'FWMVCDEF.CH'
#Define  _CDFILENT    "01"
#Define  _CDEMPENT    "01"

/*/{Protheus.doc} User Function F0100301

Gravação do pedido de vendas

@type  Function
@author Gianluca Moreira
@since 08/12/2020
@History 12/11/2021 - AJUSTES - Tiago Dantas da Cruz
/*/
User Function F0100301(oDados)
    Local aAreaSC5  := {}
    Local aAreaSC6  := {}
    Local aAreas    := {}
    Local aCab      := {}
    Local aItem     := {}
    Local aItensWS  := {}
    Local cInteg    := ''
    Local cFilInt   := ''
    Local cEmpBkp   := ''
    Local cRet      := ''
    Local nOpc      := 0
    Local nItem     := 0
    Local lSucesso  := .F. 
	Local bBlock 
	Local cTabela := "SC5"
	Local cId     
	Local nRecLog 
	Local nfor 		
    Local nOrdKey := 0
	Local cIndKey := "'"
	Local cChave := ""
	Local cPedido := ""

	Local cCampo		:= ""
	Local lRecLock		:= .F.
	Local aRecLock		:= {}
	Local nY			:= 0
	Local cMemo			:= ""
	Local cXPR 			:= ""
	Local cXGuia 		:= ""
	
    Private aRotina        := {}
	Private lMsErroAuto	   := .F.
	Private lMsHelpAuto    := .T.
	Private lAutoErrNoFile := .T.
	Private cErrorL 	:= ""
	
	bBlock  		:= ErrorBlock({|e|ChkErr(e)})
	Begin Sequence
		cEmpBkp := oDados:Empresa
		If Empty(cEmpBkp)
			cEmpBkp := _CDEMPENT
		EndIf

		cFilInt := oDados:Cabecalho:C5_FILIAL
		If Empty(cFilInt)
			cFilInt := _CDFILENT
		EndIf

		If !RpcSetEnv(cEmpBkp, cFilInt,,,'FAT', 'MATA410')
			cId     := U_GetIntegID()
			nRecLog := U_F07Log19(cId, {oDados} )
			cRet := 'ERRO|Não foi possível conectar à empresa solicitada para fazer a importação. '
			cRet += 'Empresa: '+cEmpBkp+' Filial: '+cFilInt
			//u_F07Alt19(nRecLog, cRet, .F., cTabela,nOrdKey, cIndKey)
			U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
			Return cRet        
		EndIf
		cId     := U_GetIntegID()
		nRecLog := U_F07Log19(cId, {oDados} )

		If !FWFilExist(cEmpBkp, cFilInt)
			cRet := 'ERRO|Filial informada não existe. '
			cRet += 'Empresa: '+cEmpBkp+' Filial: '+cFilInt
			//u_F07Alt19(nRecLog, cRet, .F., cTabela,nOrdKey, cIndKey)
			U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
			Return cRet   
		EndIf    
		cEmpAnt := cEmpBkp
		cFilAnt	:= cFilInt

		aAreaSC5  := SC5->(GetArea())
		aAreaSC6  := SC6->(GetArea())
		aAreas    := {aAreaSC5, aAreaSC6, GetArea()}

/*		
		If oDados:Opcao == 'I'
			cPedido := GetSx8Num("SC5","C5_NUM")
			ConOut("Atribuiu" + cPedido)
		Else 
			cPedido := PADR(oDados:Cabecalho:C5_NUM, GetSx3Cache("C5_NUM", "X3_TAMANHO"))
		Endif
		cChave := FWXFilial('SC5')		
		cChave += cPedido 
*/
		If oDados:Opcao == 'A'
			cPedido := PADR(oDados:Cabecalho:C5_NUM, GetSx3Cache("C5_NUM", "X3_TAMANHO"))
			cChave := FWXFilial('SC5')		
			cChave += cPedido 
		Endif

		SE1->(DbSetOrder(1)) //C5_FILIAL+C5_NUM

		//Preencher as Variáveis cXPR e cXGuia
		If valtype(oDados:Cabecalho:CAMPOS) == "A"
			For nfor := 1 to Len(oDados:Cabecalho:CAMPOS)
				cCampo := AllTrim(oDados:Cabecalho:CAMPOS[nfor]:CAMPO)
				If Upper( AllTrim( cCampo ) ) == "C5_XPR"
					cXPR := PadR( Alltrim(oDados:Cabecalho:CAMPOS[nfor]:VALOR), TamSX3( "C5_XPR")[1] )
				Endif
				If Upper( AllTrim( cCampo ) ) == "C5_XGUIA"
					cXGuia := PadR( Alltrim(oDados:Cabecalho:CAMPOS[nfor]:VALOR), TamSX3( "C5_XGUIA")[1] )
				Endif
			Next nfor
		EndIf

		// Operação
		If oDados:Opcao == 'I'
			nOpc := MODEL_OPERATION_INSERT
		ElseIf oDados:Opcao == 'A'
			nOpc := MODEL_OPERATION_UPDATE
		ElseIf oDados:Opcao == 'E'
			nOpc := MODEL_OPERATION_DELETE
		Else
			cRet := 'ERRO|Opção inválida. Somente são aceitas opções I, A e E para '
			cRet += 'inclusão, alteração e exclusão, respectivamente'
			AEval(aAreas, {|x| RestArea(x)})
			//u_F07Alt19(nRecLog, cRet, .F., cTabela,nOrdKey, cIndKey)
			U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
			Return cRet
		EndIf

		If nOpc == MODEL_OPERATION_INSERT
			SC5->(DbSetOrder(1)) //C5_FILIAL+C5_NUM
			/*
			If SC5->(DbSeek(cChave))
				cRet := 'ERRO|Pedido '+cPedido+' já incluso. '
				cRet += 'Não será possível incluir novamente.'
				AEval(aAreas, {|x| RestArea(x)})
				//u_F07Alt19(nRecLog, cRet, .F., cTabela,nOrdKey, cIndKey)
				U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
				Return cRet			
			EndIF
			*/

			If ! Empty( cXPR )
				SC5->( DBOrderNickname( "PEDREAL" ) )
				If SC5->(DbSeek( FWXFilial('SC5') + cXPR ) )
					cRet := 'ERRO|Pedido Real'+ cXPR + ' já incluso. '
					cRet += 'Não será possível incluir novamente.'
					AEval(aAreas, {|x| RestArea(x)})
					//u_F07Alt19(nRecLog, cRet, .F., cTabela,nOrdKey, cIndKey)
					U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
					Return cRet			
				EndIF
			Endif

			If ! Empty( cXGuia )
				SC5->( DBOrderNickname( "GUIASIAG" ) )
				If SC5->(DbSeek( FWXFilial('SC5') + cXGuia ) )
					cRet := 'ERRO|Guia '+ cXGuia + ' já incluso. '
					cRet += 'Não será possível incluir novamente.'
					AEval(aAreas, {|x| RestArea(x)})
					//u_F07Alt19(nRecLog, cRet, .F., cTabela,nOrdKey, cIndKey)
					U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
					Return cRet			
				EndIF
			Endif

		EndIf

		If nOpc == MODEL_OPERATION_UPDATE .Or. nOpc == MODEL_OPERATION_DELETE
		
			SC5->(DbSetOrder(1)) //C5_FILIAL+C5_NUM
			If !SC5->(DbSeek(cChave))
				cRet := 'ERRO|Pedido '+cPedido+' não encontrado. '
				cRet += 'Não será possível '+IIf(nOpc == MODEL_OPERATION_UPDATE, 'alterar', 'excluir')+' o registro.'
				AEval(aAreas, {|x| RestArea(x)})
				//u_F07Alt19(nRecLog, cRet, .F., cTabela,nOrdKey, cIndKey)
				U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
				Return cRet
		
			ElseIf ! Empty( cXPR )
				SC5->( DBOrderNickname( "PEDREAL" ) )
				If ! SC5->(DbSeek( FWXFilial('SC5') + cXPR ) )
					cRet := 'ERRO|Pedido Real'+ cXPR + ' não encontrado. '
					cRet += 'Não será possível '+IIf(nOpc == MODEL_OPERATION_UPDATE, 'alterar', 'excluir')+' o registro.'
					AEval(aAreas, {|x| RestArea(x)})
					//u_F07Alt19(nRecLog, cRet, .F., cTabela,nOrdKey, cIndKey)
					U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
					Return cRet			
				EndIF
			
		
			ElseIf ! Empty( cXGuia )
				SC5->( DBOrderNickname( "GUIASIAG" ) )
				If ! SC5->(DbSeek( FWXFilial('SC5') + cXGuia ) )
					cRet := 'ERRO|Guia '+ cXGuia + ' não encontrado. '
					cRet += 'Não será possível '+IIf(nOpc == MODEL_OPERATION_UPDATE, 'alterar', 'excluir')+' o registro.'
					AEval(aAreas, {|x| RestArea(x)})
					//u_F07Alt19(nRecLog, cRet, .F., cTabela,nOrdKey, cIndKey)
					U_F07Log02(nRecLog, cRet, .F., cTabela, nOrdKey, cIndKey)
					Return cRet			
				EndIF
		
			Else 
				DbSelectarea("SC5")
				nOrdKey := GetArea()[2]
				cIndKey := &(IndexKey(nOrdKey))								
			EndIf
		
		EndIf

		If nOpc == MODEL_OPERATION_INSERT
			cInteg := DToC(Date())+' '+Time()+' via WebService'
		EndIf

		AAdd(aCab, {'C5_FILIAL'	, 	FWXFilial('SC5'),            Nil})

		If oDados:Opcao == 'A'
			AAdd(aCab, {'C5_NUM'	,	cPedido,     Nil})
		Endif

		AAdd(aCab, {'C5_TIPO'	,	oDados:Cabecalho:C5_TIPO,    Nil}) 
		AAdd(aCab, {'C5_CLIENTE',	oDados:Cabecalho:C5_CLIENTE, Nil}) 
		AAdd(aCab, {'C5_LOJACLI',	oDados:Cabecalho:C5_LOJACLI, Nil}) 
		AAdd(aCab, {'C5_TIPOCLI',	oDados:Cabecalho:C5_TIPOCLI, Nil}) 
		AAdd(aCab, {'C5_CONDPAG',	oDados:Cabecalho:C5_CONDPAG, Nil})
		AAdd(aCab, {'C5_NATUREZ',	oDados:Cabecalho:C5_NATUREZ, Nil})
		AAdd(aCab, {'C5_MENNOTA',	oDados:Cabecalho:C5_MENNOTA, Nil})
		AAdd(aCab, {'C5_DESC1'	,  	oDados:Cabecalho:C5_DESC1,   Nil})
		AAdd(aCab, {'C5_DESCONT',	oDados:Cabecalho:C5_DESCONT, Nil})		
		AAdd(aCab, {'C5_XINTEG'	,	cInteg,                      Nil})
		
		If valtype(oDados:Cabecalho:CAMPOS) == "A"
			For nfor := 1 to Len(oDados:Cabecalho:CAMPOS)
				cCampo 		:= AllTrim(oDados:Cabecalho:CAMPOS[nfor]:CAMPO)
				If Left(cCampo,3) == "RL_" // campos que não devem entrar no execauto e devem ser atualizados via reclock
					cCampo 		:= Alltrim(SubStr(cCampo, 4, Len(cCampo)))
					lRecLock 	:= .T.
				Else
					lRecLock 	:= .F.
				EndIf
			
				If !lRecLock
					If GetSX3Cache(cCampo, 'X3_TIPO') == 'C'
						AAdd(aCab, { cCampo, Alltrim(oDados:Cabecalho:CAMPOS[nfor]:VALOR),    Nil})
					ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'N'
						AAdd(aCab, { cCampo, VAL(oDados:Cabecalho:CAMPOS[nfor]:VALOR),    Nil})
					ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'D'
						AAdd(aCab, { cCampo, SToD(oDados:Cabecalho:CAMPOS[nfor]:VALOR),    Nil})					
					EndIf
				Else
					If GetSX3Cache(cCampo, 'X3_TIPO') == 'C'
						AAdd(aRecLock, { cCampo, Alltrim(oDados:Cabecalho:CAMPOS[nfor]:VALOR), "C"})
					ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'N'
						AAdd(aRecLock, { cCampo, VAL(oDados:Cabecalho:CAMPOS[nfor]:VALOR), "N"})
					ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'D'
						AAdd(aRecLock, { cCampo, SToD(oDados:Cabecalho:CAMPOS[nfor]:VALOR), "D"})					
					ElseIf GetSX3Cache(cCampo, 'X3_TIPO') == 'M'
						AAdd(aRecLock, { cCampo, Alltrim(oDados:Cabecalho:CAMPOS[nfor]:VALOR), "M"})
					EndIf
				Endif
			Next nfor
		EndIf
		aCab := FWVetByDic(aCab, "SC5", .F. , )

		For nItem := 1 To Len(oDados:Itens)
			aItem := {}
			AAdd(aItem, {'C6_ITEM'	,	oDados:Itens[nItem]:C6_ITEM,    Nil})
			AAdd(aItem, {'C6_PRODUTO',	oDados:Itens[nItem]:C6_PRODUTO, Nil})
			AAdd(aItem, {'C6_QTDVEN',	oDados:Itens[nItem]:C6_QTDVEN,  Nil})
			AAdd(aItem, {'C6_PRCVEN',	oDados:Itens[nItem]:C6_PRCVEN,  Nil})
			AAdd(aItem, {'C6_TES',		oDados:Itens[nItem]:C6_TES,     Nil})
			//C6_VALDESC tem prioridade no cálculo do desconto. A ordem dos campos não deve ser alterada
			If !Empty(oDados:Itens[nItem]:C6_VALDESC)
				AAdd(aItem, {'C6_DESCONT', 0, Nil})
				AAdd(aItem, {'C6_VALDESC', oDados:Itens[nItem]:C6_VALDESC, Nil})
			ElseIf !Empty(oDados:Itens[nItem]:C6_DESCONT)
				AAdd(aItem, {'C6_VALDESC', 0, Nil})
				AAdd(aItem, {'C6_DESCONT', oDados:Itens[nItem]:C6_DESCONT, Nil})
			Else 
				AAdd(aItem, {'C6_VALDESC', 0, Nil})
				AAdd(aItem, {'C6_DESCONT', 0, Nil})
			EndIf			

			If valtype(oDados:Itens[nItem]:CAMPO) == "A"
				For nfor := 1 to Len(oDados:Itens[nItem]:CAMPO)
					If GetSX3Cache(AllTrim(oDados:Itens[nItem]:CAMPO[nfor]:CAMPO), 'X3_TIPO') == 'C'
						AAdd(aItem, { Alltrim(oDados:Itens[nItem]:CAMPO[nfor]:CAMPO),    Alltrim(oDados:Itens[nItem]:CAMPO[nfor]:VALOR),    Nil})
					ElseIf GetSX3Cache(AllTrim(oDados:Itens[nItem]:CAMPO[nfor]:CAMPO), 'X3_TIPO') == 'N'
						AAdd(aItem, { Alltrim(oDados:Itens[nItem]:CAMPO[nfor]:CAMPO),    VAL(oDados:Itens[nItem]:CAMPO[nfor]:VALOR),    Nil})
					ElseIf GetSX3Cache(AllTrim(oDados:Itens[nItem]:CAMPO[nfor]:CAMPO), 'X3_TIPO') == 'D'
						AAdd(aItem, { Alltrim(oDados:Itens[nItem]:CAMPO[nfor]:CAMPO),    SToD(oDados:Itens[nItem]:CAMPO[nfor]:VALOR),    Nil})					
					EndIf
				Next nfor
			EndIf

			AAdd(aItensWS, aClone(aItem))
		Next nItem
		
		aItensWS := FWVetByDic(aItensWS, "SC6", .T. , )

		MSExecAuto({|x,y,z| Mata410(x, y, z)}, aCab, aItensWS, nOpc)

		conout("Execauto numero do pedido --->" + SC5->C5_NUM)

		If oDados:Opcao == 'I'
			cChave := FWXFilial('SC5')		
			cChave += SC5->C5_NUM 
		EndIf

		If lMsErroAuto        
			cRet := 'ERRO|Falha na operação:'
			cRet += CRLF + cMontaErr(GetAutoGRLog())
			//u_F07Alt19(nRecLog, cRet, lSucesso, cTabela, nOrdKey, cIndKey)
			U_F07Log02(nRecLog, cRet, lSucesso, cTabela, nOrdKey, cIndKey)
			RollbackSX8()
		Else
			ConfirmSx8()
			
			DbSelectarea("SC5")
			nOrdKey := GetArea()[2]
			cIndKey := &(IndexKey(nOrdKey))											
			cRet := 'OK|Operação Executada com Sucesso - Pedido: ' + SC5->C5_NUM
			lSucesso := .T.
			//u_F07Alt19(nRecLog, cRet, lSucesso, cTabela, nOrdKey, cIndKey)
			U_F07Log02(nRecLog, cRet, lSucesso, cTabela, nOrdKey, cIndKey)
			// Gravação dos campos que não entraram no ExecAuto
			If nOpc == MODEL_OPERATION_INSERT .Or. MODEL_OPERATION_UPDATE
				If Len(aRecLock) > 0
					SC5->(DbSetOrder(1)) //C5_FILIAL+C5_NUM
					If SC5->(DbSeek(cChave))
						SC5->( RecLock( "SC5", .F. ) )
							For nY := 1 To Len( aRecLock )
								If aRecLock[nY][3] == "M"
									cMemo := aRecLock[nY][2]
									SC5->&(aRecLock[nY][1]) := cMemo
								Else
									SC5->&(aRecLock[nY][1]) := aRecLock[nY][2]
								Endif
							Next nY
						SC5->( MsUnlock() )
					Endif
				Endif
			Endif
		EndIf
	End Sequence
	ErrorBlock(bBlock)
	If !Empty(cErrorL) .and. !lSucesso
		//u_F07Alt19(nRecLog, "ERRO|"+cErrorL+" "+cRet, .F., cTabela,nOrdKey, cIndKey)
		U_F07Log02(nRecLog, "ERRO|"+cErrorL+" "+cRet, .F., cTabela,nOrdKey, cIndKey)
		Return "ERRO|"+cErrorL+" "+cRet
	EndIf
	AEval(aAreas, {|x| RestArea(x)})
Return cRet

Static Function cMontaErr(aErro)
	Local cErro := ''
	Local nI    := 0

	If !Empty(aErro)
		For nI := 1 To Len(aErro)
			cErro += aErro[nI] + CRLF
		Next nI
	EndIf
    
Return cErro

//Função para tratamento de erros criticos (Error.log) 
Static Function ChkErr(oErroArq)

	Local nI:= 0
	 
	If oErroArq:GenCode > 0
		cErrorL := '(' + Alltrim(Str(oErroArq:GenCode)) + ') : ' + AllTrim(oErroArq:Description)
	EndIf  
	 
	nI := 2
	While (!Empty(ProcName(ni)))
		cErrorL += Trim(ProcName(ni)) + "(" + Alltrim(Str(ProcLine(ni))) + ") "
		ni ++
	End                
	If Intransact()
		cErrorL += "Transação Aberta Desarmada"
		DisarmTransaction()		
	EndIf
	Break
Return nil

// Validar C5_XPR e C5_XGUIA
