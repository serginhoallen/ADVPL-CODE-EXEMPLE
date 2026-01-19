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
ฑฑบUso       ณ AP                                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function SO_FATCHAR()

	Local aPvlNfs		:= {}
	Local cSerie		:= ""
	Local cNumPed 		:= ''
	Local cAliasT		:= GetNextAlias()
	Local cNumeroNFS	:= Space(06)
	Local lReturn		:= .T.
	Local nI            := 0

	RPCSetType(3)
	RpcSetEnv('01', '0101  ', 'Admin')

	For nI := 1 to 2
		/*Do Case 
			Case nI == 1
				RPCSetType(3)
				RpcSetEnv('01', '0101  ', 'Admin')
			Case nI == 2 
				RPCSetType(3)
				RpcSetEnv('01', '0601  ', 'Admin')
		EndCase*/

		cQuery := "SELECT C5.C5_NUM "
		cQuery += "FROM " + RetSQLName("SC5") + " C5 "
		cQuery += "INNER JOIN " + RetSQLName("SC9") + " C9 ON C5.C5_NUM     = C9.C9_PEDIDO "
		cQuery += "                                       AND C5.C5_FILIAL  = C9.C9_FILIAL "
        
		If nI == 2 
			cQuery += "INNER JOIN " + RetSqlName("SZ1") + " Z1 ON C5.C5_FILIAL  = Z1.Z1_FILIAL "
        	cQuery += "                                       AND C5.C5_ZENCTRO = Z1.Z1_CODIGO "
        	cQuery += "                                       AND C5.C5_CLIENTE = Z1.Z1_CLIENTE"
        	cQuery += "                                       AND C5.C5_LOJACLI = Z1.Z1_LOJA   "
        	cQuery += "                                       AND Z1.Z1_MOEDA  <> 1            "
        	cQuery += "                                       AND Z1.D_E_L_E_T_ = ''           "
		EndIf 

		cQuery += "WHERE C5.C5_LIBEROK  = 'S' "
		cQuery += "  AND C5.D_E_L_E_T_ <>'*' "
		cQuery += "  AND C9.D_E_L_E_T_ <>'*' "
		cQuery += "  AND C5.C5_NOTA     = '' "
		cQuery += "  AND C5.C5_NFSUBST  = '' "
		cQuery += "  AND C5.C5_FILIAL   = '" + xFilial("SC5") + "'"
		cQuery += "  AND C5.C5_EMISSAO >= '" + DTOS(date()-3) + "'"
		cQuery += "  AND C5.C5_INVOICE <> '' "
		cQuery += " GROUP BY C5.C5_NUM "
		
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
						SC6->C6_VALOR  	,;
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

				If nI == 2
			    	// Envia para o cแlculo da m้dia da moeda do contrato do pedido de venda
                	If Select("T_SZ1") > 0
                	   T_SZ1->( dbCloseArea() )
                	EndIf

                	cSql := ""
                	cSql := "SELECT SC5.C5_FILIAL ,"
                	cSql += "       SC5.C5_NUM    ,"
                	cSql += "       SC5.C5_CLIENTE,"
                	cSql += "       SC5.C5_LOJACLI,"
                	cSql += "       SC5.C5_ZENCTRO,"
                	cSql += "       SZ1.Z1_MOEDA   "
                	cSql += "  FROM " + RetSqlName("SC5") + " SC5, "
                	cSql += "       " + RetSqlName("SZ1") + " SZ1  "
                	cSql += " WHERE SC5.C5_FILIAL   = '" + Alltrim(xFilial("SC5")) + "'"
                	cSql += "   AND  SC5.C5_NUM     = '" + Alltrim(cNumPed)        + "'"
                	cSql += "   AND  SC5.D_E_L_E_T_ = ''"
                	cSql += "   AND SZ1.Z1_FILIAL   = SC5.C5_FILIAL " 
                	cSql += "   AND SZ1.Z1_CODIGO   = SC5.C5_ZENCTRO"
                	cSql += "   AND SZ1.Z1_CLIENTE  = SC5.C5_CLIENTE"
                	cSql += "   AND SZ1.Z1_LOJA     = SC5.C5_LOJACLI"
                	cSql += "   AND SZ1.D_E_L_E_T_  = ''			"   

                	cSql := ChangeQuery(cSql)
                	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SZ1",.T.,.T.)   

                	If !T_SZ1->( EOF() )
                	   __TaxaMediaMoeda := U_CALMEDIAUSD(T_SZ1->Z1_MOEDA)
					Endif   

                	// Atualiza a tabela SM2 com date() + 1 e grava na moeda correspondente para gera็ใo do documento
                	If Select("T_SM2") > 0
                	   T_SM2->( dbCloseArea() )
                	EndIf

                	cSql := ""
					cSql := "SELECT M2_DATA,"
                	cSql += "       R_E_C_N_O_ AS REGSM2"
                	cSql += "  FROM " + RetSqlName("SM2")
                	cSql += " WHERE M2_DATA = '" + Dtos(Date() + 1) + "'"
                	cSql += "   AND D_E_L_E_T_ = ''"

                	cSql := ChangeQuery(cSql)
                	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SM2",.T.,.T.)   

                	If T_SM2->( EOF() )
   		        	   DbSelectArea("SM2")
		        	   DbSetOrder(1)	
			    	   RecLock("SM2",.T.)
                	   SM2->M2_DATA   := DATE() + 1
                	   SM2->M2_INFORM := "S"
					Else
   		        	   DbSelectArea("SM2")
		        	   DbSetOrder(1)	
					   DbGoTo(T_SM2->REGSM2)
			    	   RecLock("SM2",.F.)
                	Endif

                	Do Case
	            	   	Case T_SZ1->Z1_MOEDA == 2
					   	     SM2->M2_MOEDA2 := __TaxaMediaMoeda
					   	Case T_SZ1->Z1_MOEDA == 3
					   	     SM2->M2_MOEDA3 := __TaxaMediaMoeda
					   	Case T_SZ1->Z1_MOEDA == 4
					   	     SM2->M2_MOEDA4 := __TaxaMediaMoeda
					   	Case T_SZ1->Z1_MOEDA == 5
					   	     SM2->M2_MOEDA5 := __TaxaMediaMoeda
					   	Case T_SZ1->Z1_MOEDA == 6
					   	     SM2->M2_MOEDA6 := __TaxaMediaMoeda
					   	Case T_SZ1->Z1_MOEDA == 7
					   	     SM2->M2_MOEDA7 := __TaxaMediaMoeda
					   	Case T_SZ1->Z1_MOEDA == 8
					   	     SM2->M2_MOEDA8 := __TaxaMediaMoeda
					   	Case T_SZ1->Z1_MOEDA == 9
					   	     SM2->M2_MOEDA9 := __TaxaMediaMoeda
						Case T_SZ1->Z1_MOEDA == 10
					        SM2->M2_MOEDA9 := __TaxaMediaMoeda
                	EndCase
			    	MsUnLock()	
				EndIf 

				MSGRUN(oemtoansi("    Gerando NF de Saํda "+cNumeroNFS+" para pedido "+Alltrim(cNumPed)+"..."),"",{|| inkey(1)})
				MaPvlNfs( aPvlNfs, cSerie , .F. , .F. , .F. , .F. , .F. , 0 , 0 , .T. , .F., "" ,,,,, (Date()+1), .F.)
				
			EndIf

			If nI == 2
            	// Limpa as taxas das moedas na tabela SM2 para a data atual + 1 dia
            	If Select("T_SM2") > 0
            	   T_SM2->( dbCloseArea() )
            	EndIf

            	cSql := ""
        		cSql := "SELECT M2_DATA,"
            	cSql += "       R_E_C_N_O_ AS REGSM2"
            	cSql += "  FROM " + RetSqlName("SM2")
            	cSql += " WHERE M2_DATA = '" + Dtos(Date() + 1) + "'"
            	cSql += "   AND D_E_L_E_T_ = ''"

            	cSql := ChangeQuery(cSql)
            	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_SM2",.T.,.T.)   

            	If !T_SM2->( EOF() )
	        	   DbSelectArea("SM2")
		    	   DbSetOrder(1)	
				   DbGoTo(T_SM2->REGSM2)
				   RecLock("SM2",.F.)
		    	   SM2->M2_MOEDA2  := 0
		    	   SM2->M2_MOEDA3  := 0
		    	   SM2->M2_MOEDA4  := 0
		    	   SM2->M2_MOEDA5  := 0
		    	   SM2->M2_MOEDA6  := 0
		    	   SM2->M2_MOEDA7  := 0
		    	   SM2->M2_MOEDA8  := 0
		    	   SM2->M2_MOEDA9  := 0
				   SM2->M2_MOEDA10 := 0
				   MsUnLock()	
            	Endif
			EndIf 

			( cAliasT )->( dbSkip() )
		EndDo	
		
		( cAliasT )->( dbCloseArea() )
	Next nI
	RpcClearEnv()
Return(lReturn)
