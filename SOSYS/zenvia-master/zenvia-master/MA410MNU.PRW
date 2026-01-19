
#INCLUDE "TOTVS.CH"
#INCLUDE "protheus.ch"

// #######################################################################################
// ------------------------------------------------------------------------------------ ##
// Fonte: MA410MNU.PRW                                                                  ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada     	                    ##
// ------------------------------------------------------------------------------------ ##
// Autor.....: Guilherme Barrios - Sosys Business Insight								##
// Data......: 12/04/2021                                                               ##
// Objetivo..: Ponto de entrada no menu dos Pedidos de Venda. 							##
//			   Fatura os pedidos de substituição das faturas							##
//                                                                                      ##
// #######################################################################################

User Function MA410MNU()

    aadd(aRotina,{'Substituição Zenvia',"U_Pedido_em_Subs" , 0 , 7,0,NIL})  

Return

User Function Pedido_em_Subs()

    Local cQuery  := ''  // Buscas SQL
    Local lYesNo  := .F. // Valida a resposta do usuário
	Local lValNum := .F. // Valida NFSe digitado pelo usuário
    Local aNumPed := {}  // Recebe o número dos Pedidos de Venda
	Local nI      := 0   // Contador

	ConOut("=== Processo de Substituicao - INICIO ===")
    
	If SC5->C5_ZENCHVU <> 0 .OR. !Empty(SC5->C5_INVOICE) // Se for do CRM busca o par RSP ou SVA 
		IIF( Select('T_PAR')  !=0, T_PAR->(DbCLoseArea()  ), ) // Busca se tem pedido par em aberto
    	cQuery := "SELECT C5_NUM, C5_PREFPED, C5_ZENCHVU FROM " + RetSqlName("SC5") + " WHERE D_E_L_E_T_ = ' ' AND "
    	if SC5->C5_ZENCHVU <> 0
			cQuery += "C5_LIBEROK = ' ' AND C5_ZENCHVU = '" + cValToChar(SC5->C5_ZENCHVU) + "' AND C5_PREFPED <> '" + SC5->C5_PREFPED + "'"
		elseif !Empty(SC5->C5_INVOICE)
		 	cQuery += "C5_LIBEROK = ' ' AND C5_INVOICE = '" + SC5->C5_INVOICE + "' AND C5_PREFPED <> '" + SC5->C5_PREFPED + "'"
		endif 
    	ConOut(cQuery)
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_PAR", .T., .T. )

		If T_PAR->(!EOF())
    	    lYesNo := MSGYESNO( 'Deseja faturar o pedido ' + T_PAR->C5_NUM + ' - ' + T_PAR->C5_PREFPED + ' da fatura ' + AllTrim(Str(T_PAR->C5_ZENCHVU)) + ' junto?', 'Substituição de Notas' )
    	    If lYesNo
    	        aadd(aNumPed,{SC5->C5_NUM})
				aadd(aNumPed,{T_PAR->C5_NUM})
    	    Else 
    	        aadd(aNumPed,{SC5->C5_NUM})
    	    EndIf 
    	Else 
    	    lYesNo := MSGYESNO( 'Não foi encontrado o par deste pedido em aberto. Deseja substituir apenas o pedido ' + SC5->C5_NUM + ' - ' + SC5->C5_PREFPED + '?', 'Substituição de Notas')
			If lYesNo
				aadd(aNumPed,{SC5->C5_NUM})
				If !Empty(SC5->C5_INVOICE)
					MsgAlert('Lembrando que pedido Chargify não gera boleto automático. Gere o PDF no Contas a Receber.')
				EndIf 
			EndIf 
		EndIf 
		
		If Empty(SC5->C5_LIBEROK)
			If (Len(aNumPed) == 2 .OR. SC5->C5_PREFPED == 'RSP') .OR. (Len(aNumPed) == 2 .OR. (!Empty(SC5->C5_INVOICE) .AND. SC5->C5_PREFPED == 'RSP')) // Valida se existe RSP em Chargify e CRM
				Pergunte("PEDEMSUBS",.T.) // Recebe as informações da Substituição

				/*If !Pergunte()
					ConOut('Processo cancelado...')
					MsgAlert('Processo cancelado...')
					Return
				EndIf*/

				ConOut('Processo liberado para prosseguir...')

				For nI := 1 to Len(AllTrim(MV_PAR01)) // Numero da NFSe ?
					lValNum := IsDigit(SubStr(AllTrim(MV_PAR01),nI,1))
					If lValNum == .F. 
						MsgAlert('Número da NFSe digitado contêm letras. Verifique o número digitado.')
						Return
					EndIf 
				Next nI 

				IIF( Select('T_DEL')  !=0, T_DEL->(DbCLoseArea()  ), ) // Busca a nota cancelada para pegar o número do título da SU1
				cQuery := "SELECT E1_NUM FROM " + RetSqlName("SE1") + " WHERE D_E_L_E_T_ = '*' "
				cQuery += "AND E1_PEDIDO = '" + AllTrim(SC5->C5_NUM) + "' AND E1_PREFIXO = '" + AllTrim(SC5->C5_PREFPED) + "'"
				ConOut(cQuery)	   
				dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_DEL", .T., .T. )

				If T_DEL->(EOF())
					MsgAlert('Número do título cancelado não foi encontrado. Avise o suporte Protheus.')
					Return
				Else 
					MV_PAR02 := AllTrim(T_DEL->E1_NUM)
				EndIf 

				DbSelectArea("SFT")
    			DbSetOrder(14)
    			If dbSeek( xFilial("SFT") + PadR(AllTrim(MV_PAR02), TamSX3("FT_NFISCAL")[01] ) + 'SU1' )
					MsgAlert('Nota fiscal já foi faturada. Verifique o número digitado.')
					Return
				EndIf 
			EndIf 
		Else 
			MsgAlert('Pedido não pode estar liberado. Lembre-se de cancelar a nota antes de substituir.')
			Return
		EndIf 
	Else   
		MsgAlert('Pedido não faturado pelo CRM ou Chargify. Avise o suporte Protheus.')
		Return
    EndIf      

 	Fatura_Ped_em_Subs(aNumPed)
Return 

Static Function Fatura_Ped_em_Subs(aNumPed)
            
    Local aPvlNfs    := {}
    Local cNumeroNFS := ''
    Local cSerie     := ''
	Local cQuery     := ''
    Local nI         := 0
	Local nQtdLib    := 0

    For nI := 1 to Len(aNumPed)
		IIF( Select('T_NUM')  !=0, T_NUM->(DbCLoseArea()  ), ) // Busca o valor e link da SVA
		cQuery := "SELECT E1_NUM,E1_PREFIXO FROM " + RetSqlName("SE1") + " WHERE D_E_L_E_T_ = '*' "
		cQuery += "AND E1_PEDIDO = '"+aNumPed[nI][1]+"'"
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_NUM", .T., .T. )

		DBSelectArea("SC6")
	    SC6->(DBSetOrder(1)) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
	    SC6->(DBSeek(xFilial("SC6")+aNumPed[nI][1]))
		
		While (! SC6->(eof())) .and. SC6->C6_NUM == aNumPed[nI][1]
			nQtdLib := SC6->C6_QTDVEN
			nQtdLib := MaLibDoFat(SC6->(RecNo()),nQtdLib,,,.T.,.T.,.F.,.F.)
			SC6->(dbskip())	
		EndDo 
		
	    aPvlNfs := {}
		DBSelectArea("SC9")
	    dbSetOrder(1)  //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO
	    IF dbSeek(xFilial("SC9")+aNumPed[nI][1]) //DOC
	    	While SC9->C9_PEDIDO == aNumPed[nI][1] 
	    		DBSelectArea("SC5")
	    		SC5->(DBSetOrder(1)) //C5_FILIAL+C5_NUM
	    		SC5->(DBSeek(xFilial("SC5")+aNumPed[nI][1]))
				RecLock("SC5", .F. ) 
					SC5->C5_SUBS := '1' // Não permite criar na SZX
					If SC5->C5_PREFPED == 'RSP' .OR. !Empty(SC5->C5_INVOICE) 
						SC5->C5_NFSUBS := AllTrim(MV_PAR01) // NFSe nova
					EndIf
					C5_LIBEROK := 'S'
					C5_NFSUBST := AllTrim(MV_PAR01) // NFSe nova
					C5_SERSUBS := T_NUM->E1_PREFIXO
				MsUnlock()

	    		DBSelectArea("SC6")
	    		SC6->(DBSetOrder(1)) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
	    		SC6->(DBSeek(xFilial("SC6")+SC9->C9_PEDIDO+SC9->C9_ITEM+SC9->C9_PRODUTO))

	    		DBSelectArea("SE4")
	    		SE4->( dbSetOrder(1) ) //E4_FILIAL+E4_CODIGO
	    		SE4->( dbSeek(xFilial("SE4")+SC5->C5_CONDPAG) )

	    		DBSelectArea("SB1")
	    		SB1->( dbSetOrder(1) ) //B1_FILIAL+B1_COD
	    		SB1->( dbSeek(xFilial("SB1")+SC9->C9_PRODUTO) )

	    		DBSelectArea("SB2")
	    		SB2->( dbSetOrder(1) ) //B2_FILIAL+B2_COD+B2_LOCAL
	    		SB2->( dbSeek(xFilial("SB2")+SC9->C9_PRODUTO) )

	    		DBSelectArea("SF4")
	    		SF4->( dbSetOrder(1) ) //F4_FILIAL+F4_CODIGO
	    		SF4->( dbSeek(xFilial("SF4")+SC6->C6_TES) )

	            Aadd(aPvlNfs,{; 
	            SC9->C9_PEDIDO	,;
	            SC9->C9_ITEM 	,;
	            SC9->C9_SEQUEN 	,;
	            SC9->C9_QTDLIB 	,;
	            SC9->C9_PRCVEN 	,;
	            SC9->C9_PRODUTO	,;
	            .f.            	,;
	            SC9->(RecNo()) 	,;
	            SC5->(RecNo()) 	,;
	            SC6->(RecNo()) 	,;
	            SE4->(RecNo()) 	,;
	            SB1->(RecNo()) 	,;
	            SB2->(RecNo()) 	,;
	            SF4->(RecNo()) 	})

	    		dbSelectArea("SC9")
	    		SC9->(DBSkip())
            EndDo
	    ENDIF

        If LEN(aPvlNfs)>0
	    	If AllTrim(aPvlNfs[1][6]) == '001748' .OR. AllTrim(aPvlNfs[1][6]) == '001749'  // Produtos CRM que geram SVA
	    		cNumeroNFS	:= Tabela("01","SVA")
	    		cSerie := 'SVA'
	    	Else // Outros produtos do CRM e Chargify geram RSP
	    		cNumeroNFS	:= AllTrim(MV_PAR01)
	    		cSerie := 'SU1'
	    	EndIf 

	    	MSGRUN(oemtoansi("    Gerando NF de Saída "+cNumeroNFS+" para pedido "+Alltrim(aNumPed[nI][1])+"..."),"",{|| inkey(1)})
			MaPvlNfs( aPvlNfs, cSerie, .F., .F., .F., .F., .F., 3, 3, .T., .F., "",)
	    EndIf
	Next nI 
Return
