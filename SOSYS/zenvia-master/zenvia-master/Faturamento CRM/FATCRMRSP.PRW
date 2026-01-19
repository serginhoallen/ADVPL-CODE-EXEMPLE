#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"                          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณSO_FATURA บAutor  ณPietro Lopes - Zenvia  บ Data ณ  12/11/2019     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInsere NF saida automatico                                        บฑฑ
ฑฑบ          ณ                                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                                  บฑฑ
ฑฑณDescri็ใo ณInclusao de Nota fiscal de Saida atraves do PV liberado           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  Parametros																	ณฑฑ
ฑฑณ	 ExpA1: Array com os itens a serem gerados                         		 	ณฑฑ
ฑฑณ  ExpC2: Serie da Nota Fiscal                                       		 	ณฑฑ
ฑฑณ  ExpL3: Mostra Lct.Contabil                                        		 	ณฑฑ
ฑฑณ  ExpL4: Aglutina Lct.Contabil                                      		 	ณฑฑ
ฑฑณ  ExpL5: Contabiliza On-Line                                        		 	ณฑฑ
ฑฑณ  ExpL6: Contabiliza Custo On-Line                                  		 	ณฑฑ
ฑฑณ  ExpL7: Reajuste de preco na nota fiscal                           		 	ณฑฑ
ฑฑณ  ExpN8: Tipo de Acrescimo Financeiro                               		 	ณฑฑ
ฑฑณ  ExpN9: Tipo de Arredondamento                                     		 	ณฑฑ
ฑฑณ  ExpLA: Atualiza Amarracao Cliente x Produto                       		 	ณฑฑ
ฑฑณ  ExplB: Cupom Fiscal                                               		 	ณฑฑ
ฑฑณ  ExpCC: Numero do Embarque de Exportacao                           		 	ณฑฑ
ฑฑณ  ExpBD: Code block para complemento de atualizacao dos titulos financeiros. ณฑฑ
ฑฑณ  ExpBE: Code block para complemento de atualizacao dos dados                ณฑฑ
ฑฑณ         apos a geracao da nota fiscal.                                      ณฑฑ
ฑฑณ  ExpBF: Code Block de atualizacao do pedido de venda antes                  ณฑฑ
ฑฑณ         da geracao da nota fiscal                                           ณฑฑ 
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function FATCRMRSP()

	Local aPvlNfs		:= {}
	Local cSerie		:= ""
	Local cNumPed 		:= ''
	Local cAliasT		:= GetNextAlias()
	Local cNumeroNFS	:= ''
	Local lReturn		:= .T.
	Local nI            := 0

	For nI := 1 to 2
		Do Case 
			Case nI == 1
				RPCSetType(3)
				RpcSetEnv('01', '0101  ', 'Admin')
			Case nI == 2 
				RPCSetType(3)
				RpcSetEnv('01', '0601  ', 'Admin')
		EndCase

		cQuery := "SELECT C5.C5_NUM FROM " + RetSQLName("SC5") + " C5 "
		cQuery += "INNER JOIN " + RetSQLName("SC9") + " C9 ON C5.C5_NUM = C9.C9_PEDIDO AND C5.C5_FILIAL=C9.C9_FILIAL "
		cQuery += "WHERE C5.C5_LIBEROK='S' "
		cQuery += "AND C5.D_E_L_E_T_<>'*' "
		cQuery += "AND C9.D_E_L_E_T_<>'*' "
		cQuery += "AND C5.C5_NOTA = '' "
		cQuery += "AND C5.C5_NFSUBST = '' "
		cQuery += "AND C5.C5_FILIAL = '"+xFilial("SC5")+"' "
		cQuery += "AND C5.C5_EMISSAO >= '"+DTOS(date()-3)+"' "
		cQuery += "AND C5.C5_INVOICE = '' "
		cQuery += "AND C5.C5_PREFPED = 'RSP' "
		cQuery += "GROUP BY C5.C5_NUM "
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
		ConOut(cQuery)

		While ( cAliasT )->(!EOF())
			aPvlNfs		:= {}
			cNumPed		:= (cAliasT)->C5_NUM
			DBSelectArea("SC9")
			dbSetOrder(1)  //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO
			IF dbSeek(xFilial("SC9")+cNumPed) //DOC
				While SC9->C9_PEDIDO == cNumPed 
					DBSelectArea("SC5")
					SC5->(DBSetOrder(1)) //C5_FILIAL+C5_NUM
					SC5->(DBSeek(xFilial("SC5")+cNumPed))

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
					cNumeroNFS	:= Tabela("01","RSP")
					cSerie := 'RSP'
				EndIf 

				MSGRUN(oemtoansi("    Gerando NF de Saํda "+cNumeroNFS+" para pedido "+Alltrim(cNumPed)+"..."),"",{|| inkey(1)})
				MaPvlNfs( aPvlNfs, cSerie , .F.     , .F.     , .F.      , .F.     , .F.    , 3      , 3          , .T.   , .F., ""    ,       )
			EndIf
			( cAliasT )->( dbSkip() )
		EndDo	
		
		( cAliasT )->( dbCloseArea() )
		RpcClearEnv()
	Next nI
Return(lReturn)
