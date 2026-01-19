#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"                          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³SO_FATURA ºAutor  ³Pietro Lopes - Zenvia  º Data ³  12/11/2019     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Insere NF saida automatico                                        º±±
±±º          ³                                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                                  º±±
±±³Descrição ³Inclusao de Nota fiscal de Saida atraves do PV liberado           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Parametros																	³±±
±±³	 ExpA1: Array com os itens a serem gerados                         		 	³±±
±±³  ExpC2: Serie da Nota Fiscal                                       		 	³±±
±±³  ExpL3: Mostra Lct.Contabil                                        		 	³±±
±±³  ExpL4: Aglutina Lct.Contabil                                      		 	³±±
±±³  ExpL5: Contabiliza On-Line                                        		 	³±±
±±³  ExpL6: Contabiliza Custo On-Line                                  		 	³±±
±±³  ExpL7: Reajuste de preco na nota fiscal                           		 	³±±
±±³  ExpN8: Tipo de Acrescimo Financeiro                               		 	³±±
±±³  ExpN9: Tipo de Arredondamento                                     		 	³±±
±±³  ExpLA: Atualiza Amarracao Cliente x Produto                       		 	³±±
±±³  ExplB: Cupom Fiscal                                               		 	³±±
±±³  ExpCC: Numero do Embarque de Exportacao                           		 	³±±
±±³  ExpBD: Code block para complemento de atualizacao dos titulos financeiros. ³±±
±±³  ExpBE: Code block para complemento de atualizacao dos dados                ³±±
±±³         apos a geracao da nota fiscal.                                      ³±±
±±³  ExpBF: Code Block de atualizacao do pedido de venda antes                  ³±±
±±³         da geracao da nota fiscal                                           ³±± 
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FATCRM()

	Local aPvlNfs	 := {}
	Local cSerie	 := ""
	Local cNumPed 	 := ''
	Local cNumeroNFS := ''
	Local lReturn	 := .T.
	Local nI         := 0

	Local cCorpoEmail := ""
	Local cPara       := ""
    Local cAssunto    := ""
    Local cAnexos     := ""
    Local lErro       := .F.
    Local lUsaTLS     := .T.

	RPCSetType(3)
	RpcSetEnv('01', '0101  ', 'Admin')

	For nI := 1 to 2
		/*Do Case // Utilizar quando for feito o faturamento da TV
			Case nI == 1
				RPCSetType(3)
				RpcSetEnv('01', '0101  ', 'Admin')
			Case nI == 2 
				RPCSetType(3)
				RpcSetEnv('01', '0601  ', 'Admin')
		EndCase*/
		IIF( Select('T_FAT')  !=0, T_FAT->(DbCLoseArea()  ), ) 
		cQuery := "SELECT C5.C5_NUM FROM " + RetSQLName("SC5") + " C5 "
		
		If nI == 1
			cQuery += "INNER JOIN " + RetSQLName("SC9") + " C9 ON C5.C5_NUM = C9.C9_PEDIDO AND C5.C5_FILIAL=C9.C9_FILIAL "
		Else 
			cQuery += "INNER JOIN " + RetSQLName("SZ1") + " Z1 on C5.C5_ZENCTRO = Z1.Z1_CODIGO and C5.C5_CLIENTE = Z1.Z1_CLIENTE "
			cQuery += "INNER JOIN " + RetSQLName("SC9") + " C9 ON C5.C5_NUM = C9.C9_PEDIDO AND C5.C5_FILIAL=C9.C9_FILIAL "
		EndIf 

		cQuery += "WHERE C5.C5_LIBEROK='S' "
		cQuery += "AND C5.D_E_L_E_T_<>'*' "
		cQuery += "AND C9.D_E_L_E_T_<>'*' "
		cQuery += "AND C5.C5_NOTA = '' "
		cQuery += "AND C5.C5_NFSUBST = '' "
		cQuery += "AND C5.C5_FILIAL = '"+xFilial("SC5")+"' "
		
		If nI == 1
			cQuery += "AND C5.C5_EMISSAO >= '"+DTOS(date()-3)+"' "
		Else 
			cQuery += "AND C5.C5_EMISSAO >= '20210101' AND Z1.Z1_MODALID = '2' " // Fatura pedidos Pré
		EndIf 

		cQuery += "AND C5.C5_INVOICE = '' "
		cQuery += "GROUP BY C5.C5_NUM "
		ConOut(cQuery)
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_FAT", .T., .T. )

        // Bloqueia o cabeçalho e ítens dos pedidos de venda envolvidos no faturamento
        T_FAT->( DbGoTop() )

		While !T_FAT->( EOF() )

		   cNumPed	:= T_FAT->C5_NUM  		   
		   
		   DBSelectArea("SC9")
		   dbSetOrder(1)  //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO
		   IF dbSeek(xFilial("SC9")+cNumPed) //DOC
		      While SC9->C9_PEDIDO == cNumPed 
					
		  	     // Posiciona tabela de cabeçalho do pedido de venda e bloqueia o registro para faturamento
			     DBSelectArea("SC5")
			     SC5->(DBSetOrder(1)) //C5_FILIAL+C5_NUM
			     SC5->(DBSeek(xFilial("SC5") + cNumPed))
                 Reclock("SC5", .F.)

                 // Posiciona no item do pedido de venda e bloqueia o mesmo para o faturamento
				 DBSelectArea("SC6")
				 SC6->(DBSetOrder(1)) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
				 SC6->(DBSeek(xFilial("SC6")+SC9->C9_PEDIDO+SC9->C9_ITEM+SC9->C9_PRODUTO))
                 Reclock("SC6", .F.)

				 dbSelectArea("SC9")
				 SC9->(DBSkip())

		      Enddo
		   Endif	  

           T_FAT->( DbSkip() )

		Enddo   

        T_FAT->( DbGoTop() )

        // Fatura os pedidos
		While T_FAT->(!EOF())
			aPvlNfs		:= {}
			cNumPed		:= T_FAT->C5_NUM
			DBSelectArea("SC9")
			dbSetOrder(1)  //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO
			IF dbSeek(xFilial("SC9")+cNumPed) //DOC
				While SC9->C9_PEDIDO == cNumPed 
					
					// Posiciona tabela de cabeçalho do pedido de venda e bloqueia o registro para faturamento
					DBSelectArea("SC5")
					SC5->(DBSetOrder(1)) //C5_FILIAL+C5_NUM
					SC5->(DBSeek(xFilial("SC5") + cNumPed))
                    Reclock("SC5", .F.)

                    // Posiciona no item do pedido de venda e bloqueia o mesmo para o faturamento
					DBSelectArea("SC6")
					SC6->(DBSetOrder(1)) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
					SC6->(DBSeek(xFilial("SC6")+SC9->C9_PEDIDO+SC9->C9_ITEM+SC9->C9_PRODUTO))
                    Reclock("SC6", .F.)

					DBSelectArea("SE4")
					SE4->( dbSetOrder(1) ) //E4_FILIAL+E4_CODIGO
					SE4->( dbSeek(xFilial("SE4") + SC5->C5_CONDPAG) )

					DBSelectArea("SB1")
					SB1->( dbSetOrder(1) ) //B1_FILIAL+B1_COD
					SB1->( dbSeek(xFilial("SB1")+SC9->C9_PRODUTO) )

					DBSelectArea("SB2")
					SB2->( dbSetOrder(1) ) //B2_FILIAL+B2_COD+B2_LOCAL
					SB2->( dbSeek(xFilial("SB2")+SC9->C9_PRODUTO) )

					DBSelectArea("SF4")
					SF4->( dbSetOrder(1) ) //F4_FILIAL+F4_CODIGO
					SF4->( dbSeek(xFilial("SF4")+SC6->C6_TES) )

					Aadd(aPvlNfs,{SC9->C9_PEDIDO ,;
						          SC9->C9_ITEM 	 ,;
						          SC9->C9_SEQUEN ,;
						          SC9->C9_QTDLIB ,;
						          SC9->C9_PRCVEN ,;
						          SC9->C9_PRODUTO,;
						          .f.            ,;
						          SC9->(RecNo()) ,;
						          SC5->(RecNo()) ,;
						          SC6->(RecNo()) ,;
						          SE4->(RecNo()) ,;
						          SB1->(RecNo()) ,;
						          SB2->(RecNo()) ,;
						          SF4->(RecNo()) })

					dbSelectArea("SC9")
					SC9->(DBSkip())
				EndDo
			ENDIF

			If LEN(aPvlNfs) > 0
				If AllTrim(aPvlNfs[1][6]) == '001748' .OR. AllTrim(aPvlNfs[1][6]) == '001749'  // Produtos CRM que geram SVA

                   // Verifica se o contrato tem o campo Z1_SVA = 0.
				   // Se for = a zero, envia email e despreza o faturamento desse
		           IIF( Select('T_SZ1')  !=0, T_SZ1->(DbCLoseArea()  ), )                    
				   cSql := ""
				   cSql := "SELECT Z1_FILIAL,"
                   cSql += "       Z1_CODIGO,"
                   cSql += "       Z1_SVA    "
                   cSql += "  FROM " + RetSqlName("SZ1")
                   cSql += " WHERE Z1_FILIAL = '" + Alltrim(SC5->C5_FILIAL)  + "'"
                   cSql += "   AND Z1_CODIGO = '" + aLLTRIM(SC5->C5_ZENCTRO) + "'"
                   cSql += "   AND D_E_L_E_T_ = ''"

		           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SZ1", .T., .T. )

                   // Se Z1_SVZ == 0, envia email de notificação e lê próximo pedido
				   If T_SZ1->Z1_SVA == 0
					  cCorpoEmail := ""
					  cCorpoEmail := "Atenção!" + chr(13) + chr(10)
					  cCorpoEmail += "Contrato " + Alltrim(SC5->C5_ZENCTRO) + " localizado com valor de SVA zerado." + chr(13) + chr(10) 
					  cCorpoEmail += "Pedido não será faturado." + chr(13) + chr(10)
					  cCorpoEmail += "Avisar o administrador do sistema para remissão do pedido."
				      cPara       := SuperGetMV("ZEN_NSVA", .F., '')
                      cAssunto    := "Faturamento de Contrato sem valor de SVA"
                      cAnexos     := ""
                      lErro       := .F.
                      lUsaTLS     := .T.

                      U_zzEnvMail(cPara, cAssunto, cCorpoEmail, cAnexos, lErro, lUsaTLS)
			          
					  T_FAT->( dbSkip() )
                      Loop

                    Endif

					cNumeroNFS	:= Tabela("01","SVA")
					cSerie := 'SVA'
				Else // Outros produtos do CRM e Chargify geram RSP
					cNumeroNFS	:= Tabela("01","RSP")
					cSerie := 'RSP'
				EndIf 

				MSGRUN(oemtoansi("    Gerando NF de Saída "+cNumeroNFS+" para pedido "+Alltrim(cNumPed)+"..."),"",{|| inkey(1)})
				MaPvlNfs( aPvlNfs, cSerie , .F.     , .F.     , .F.      , .F.     , .F.    , 3      , 3          , .T.   , .F., ""    ,       )

			EndIf
			T_FAT->( dbSkip() )
		EndDo	
		T_FAT->( dbCloseArea() )
	Next nI
	RpcClearEnv()
Return(lReturn)
