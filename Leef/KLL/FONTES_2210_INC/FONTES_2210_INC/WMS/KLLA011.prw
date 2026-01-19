#Include 'Totvs.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KLLA011  ³ Autor ³ Joao Mattos           ³ Data ³19/11/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ MarkBrowse Solicitacao para Gerar Pedido de Compra         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_KLLA010                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA01 - Array com dados da solicitacao de compra          ³±±
±±³          ³        - Elemento 01 - Codigo do fornecedor                ³±±
±±³          ³        - Elemento 02 - loja do fornecedor                  ³±±
±±³          ³        - Elemento 03 - Numero do registro (RECNO)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                             		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KLLA010                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function KLLA011( aSolCompra )

	Local aArea		:= GetArea()
	Local aAreaSC1	:= SC1->( GetArea() )
	Local aAreaSB1	:= SB1->( GetArea() )
	Local aFornece	:= {}
	Local nJ			:= 0
	Local nScan		:= 0
	Local cFornLoja	:= ""
	Local aItens		:= {}
	Local cNumPedCom	:= ""
	Local cItem		:= '0000'
	Local aPreco		:= {}
	Local aLinha		:= {}
	Local nValor		:= 0
	Local nFrete		:= 0
	Local cTipoFrete	:= ""
	
	Private nPedidos	:= 0
	
	aSort( aSolCompra,,,{|x,y| x[1]+x[2] < y[1]+y[2] })	// Classifica as solicitacoes por codigo e loja do fornecedor                     
	
    If Len(aSolCompra) > 0
	
		SB1->( DbSetOrder(1) ) // B1_FILIAL + B1_COD

		cFornLoja	:= AllTrim(aSolCompra[1][1] + aSolCompra[1][2]) 
		
		cNumPedCom := GetNumSC7() // proximo numero do pedido de compra
		ConfirmSx8() // atualiza o proximo numero do pedido de compra

		// Separar as solicitacoes por Fornecedor
        For nJ	:= 1 to Len(aSolCompra)
		
			cForNow	:= AllTrim(aSolCompra[nJ][1] + aSolCompra[nJ][2])
			
            If cFornLoja != cForNow
			
				u_A011GERAPC( aSolCompra, nJ-1, aItens, cNumPedCom, nFrete )

				cNumPedCom	:= GetNumSC7()
   				ConfirmSx8()
   				cItem		:= '0000'
   				cFornLoja	:= cForNow
				aItens		:= {}
				nFrete		:= 0
            EndIf

			DbSelectArea("SC1")
			DbGoTo( aSolCompra[nJ][3] )

			cItem	:= Soma1( cItem )
			aPreco	:= A011PRECO( SC1->C1_KLLFORN, SC1->C1_KLLLOJA, SC1->C1_PRODUTO )
			aLinha	:= {}
			nValor	:= SC1->C1_QUANT * aPreco[1]
			nFrete	+= aPreco[2]
			cTipoFrete	:= Iif( aPreco[2] > 0,'C',' ')
			aAdd( aLinha, {	"C7_ITEM"		,	cItem				,Nil } )
			aAdd( aLinha, {	"C7_PRODUTO"	,	SC1->C1_PRODUTO	,Nil } )
			aAdd( aLinha, {	"C7_QUANT"		,	SC1->C1_QUANT		,Nil } )
			aAdd( aLinha, {	"C7_PRECO"		,	aPreco[1]			,Nil } )
			aAdd( aLinha, {	"C7_TOTAL"		,	nValor				,Nil } )
			aAdd( aLinha, {	"C7_NUMSC"		,	SC1->C1_NUM		,Nil } )
			aAdd( aLinha, {	"C7_ITEMSC"	,	SC1->C1_ITEM		,Nil } )
			aAdd( aLinha, {	"C7_DATPRF"	,	SC1->C1_DATPRF	,Nil } )
			aAdd( aLinha, {	"C7_FILENT"	,	xFilial("SC7")	,Nil } )
			aAdd( aLinha, {	"C7_NUM"		,	cNumPedCom			,Nil } )
			aAdd( aLinha, {	"C7_TPFRETE"	,	cTipoFrete			,Nil } )
			aAdd( aLinha, {	"C7_FRETE"		,	aPreco[2]			,Nil } )
			aAdd( aItens, aLinha )
        Next nJ
		u_A011GERAPC( aSolCompra, nJ-1, aItens, cNumPedCom, nFrete )
    EndIf
	 
    If nPedidos > 0
	
		MsgInfo("Foi(ram) gerado(s) " + AllTrim(Str(nPedidos)) + "  Pedido(s) de Compra(s) com sucesso")
    EndIf

	RestArea( aAreaSB1 )
	RestArea( aAreaSC1 )
	RestArea( aArea )
Return ( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³A011GERAPC³ Autor ³ Joao Mattos           ³ Data ³19/11/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao para gerar pedido de compra                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A011GERAPC                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA01 - Array com dados das solicitacoes de compra        ³±±
±±³          ³ ExpN02 - Numero da linha do array de solicitacoes de compra³±±
±±³          ³ ExpA03 - Array com dados dos itens do pedido de compra     ³±±
±±³          ³ ExpC04 - Numero do Pedido de Compra                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL01 - Verdadeiro ou Falso                       		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KLLA011                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function A011GERAPC( aSolCompra, nLinSol, aItens, cNumPedCom, nFrete)

	Local aArea		:= GetArea()
	Local aAreaSA2	:= SA2->( GetArea() )
	Local lOk			:= .t.
	Local nMoeda		:= 1
	Local aCabec		:= {}
	Local cTipoFrete	:= ''

	Private lMsHelpAuto := .T. // se .t. direciona as mensagens de help para o arq. de log
	Private lMsErroAuto := .F. // necessario a criacao, pois sera atualizado quando houver alguma incosistencia nos parametros
	
	cTipoFrete	:= Iif( nFrete>0,'C',' ')

	// Posiciona no fornecedor
	SA2->( DbSetOrder(1) ) // A2_FILIAL + A2_COD + A2_LOJA
	SA2->( DbSeek( xFilial("SA2") + SC1->C1_KLLFORN + SC1->C1_KLLLOJA )) 

	// Posiciona na solicitacao de compra
	DbSelectArea("SC1")
	DbGoTo( aSolCompra[nLinSol][3] )

	aAdd(	aCabec, {"C7_NUM"     ,cNumPedCom})
	aAdd(	aCabec, {"C7_EMISSAO" ,dDataBase})
	aAdd(	aCabec, {"C7_FORNECE" ,SC1->C1_KLLFORN})
	aAdd(	aCabec, {"C7_LOJA"    ,SC1->C1_KLLLOJA})
	aAdd(	aCabec, {"C7_COND"    ,SA2->A2_COND})
	aAdd(	aCabec, {"C7_CONTATO" ,SA2->A2_CONTATO})
	aAdd(	aCabec, {"C7_FILENT"  ,cFilAnt})
	aAdd(	aCabec, {"C7_MOEDA"   ,nMoeda}) 
	aAdd(	aCabec, {"C7_TXMOEDA" ,1})
	aAdd(	aCabec, {"C7_TPFRETE" ,cTipoFrete})
	aAdd(	aCabec, {"C7_FRETE"   ,nFrete})
	aAdd(	aCabec, {"C7_DESPESA" ,0})
	aAdd(	aCabec, {"C7_SEGURO"  ,0})
	aAdd(	aCabec, {"C7_DESC1"   ,0})
	aAdd(	aCabec, {"C7_DESC2"   ,0})
	aAdd(	aCabec, {"C7_DESC3"   ,0})
	aAdd(	aCabec, {"C7_MSG"     ,""})
	aAdd(	aCabec, {"C7_REAJUST" ,""})

    BEGIN TRANSACTION
	
		MATA120(1,aCabec,aItens)
        If lMSErroAuto
	
			lOk	:= .f.	
			Mostraerro()
			DisarmTransaction()
        Else
		
			nPedidos += 1
        EndIf

    END TRANSACTION

	RestArea( aAreaSA2 )
	RestArea( aArea )
Return ( lOk )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³A011PRECO ³ Autor ³ Joao Mattos           ³ Data ³19/11/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao para buscar preco e frete da tabela de precos dos   ³±±
±±³          ³ fornecedores.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A011PRECO                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01 - codigo do fornecedor                              ³±±
±±³          ³ ExpC02 - codigo da loja do fornecedor                      ³±±
±±³          ³ ExpC03 - codigo do produto                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA01 - Array com informacao de preco e frete     		    ³±±
±±³          ³        - Elemento 01 - preco do produto            		    ³±±
±±³          ³        - Elemento 02 - valor do frete do produto   		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KLLA011                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function A011PRECO( cCodFor, cCodLoj, cCodPro )

	Local aArea		:= GetArea()
	Local aReturn		:= { 0, 0 } // retorno do preco e frete
	Local cQuery		:= ""
	Local cAliasAIB	:= GetNextAlias()

	cQuery := " SELECT TOP 1 AIB_PRCCOM PRECO, AIB_FRETE FRETE " 
	cQuery += " FROM " + RetSqlName("AIB") + " AIB "
	cQuery += " WHERE AIB_FILIAL = '" + xFilial("AIB") + "' " 
	cQuery += " AND AIB_CODFOR = '" + cCodFor + "' " // codigo do fornecedor 
	cQuery += " AND AIB_LOJFOR = '" + cCodLoj + "' " // codigo da loja do fornecedor
	cQuery += " AND AIB_CODPRO = '" + cCodPro + "' " // codigo do produto
	cQuery += " AND AIB.D_E_L_E_T_ = ' ' " 
	cQuery += " ORDER BY AIB_DATVIG DESC "
	cQuery := ChangeQuery(cQuery)                           
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), cAliasAIB, .F., .T.)
    If !Eof()

		aReturn[1] := (cAliasAIB)->PRECO	// preco do produto
		aReturn[2] := (cAliasAIB)->FRETE	// frete do produto
    EndIf
	DbCloseArea()

	RestArea( aArea )
Return ( aReturn )

