#Include 'Protheus.ch'
#Include 'Topconn.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT116AGR ³ Autor ³ Felipe S. Raota             ³ Data ³ 17/06/15  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ felipe.raota@totvs.com.br             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de Entrada executado após incluir Conhecimento de Frete.    ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³  /  /  ³                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

//Renomeado para XMT116AGR para aplicação de patch do Marcelo, CentralXML dia 11/01/2021
User Function XMT116AGR()

	Local cQry := ""
	Local cCrlf := Chr(13) + Chr(10)

	If !INCLUI
		Return
	Endif

	dbSelectArea("SB1")
	SB1->(dbSetOrder(1))
	
	
	//Alert( SD1->D1_DOC )
	
	dbSelectArea("SD1")
	SD1->(dbSetOrder(1)) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
	
	SD1->( MsSeek( xFilial( "SD1" ) + SF8->( F8_NFORIG + F8_SERORIG + F8_FORNECE + F8_LOJA ) ) )

	
	
	If Select("_TRBMCD") > 0
		_TRBMCD->(dbCloseArea())
	Endif

	cQry := " SELECT SD1.D1_DOC AS DOC_FRETE, SD1.D1_SERIE AS SER_FRETE, SD1.D1_FORNECE AS FORN_FRETE, SD1.D1_LOJA AS LOJ_FRETE, AVG( SD1.D1_TOTAL ) AS VAL_FRETE, " + cCrlf
	cQry += "        SF8.F8_NFORIG AS DOC_ORIG, SF8.F8_SERORIG AS SER_ORIG, SF8.F8_FORNECE AS FORN_ORIG, SF8.F8_LOJA AS LOJ_ORIG, " + cCrlf
	cQry += " 	     SUM( ORG.D1_QUANT ) AS QTD_ORIGEM, SD1.D1_COD AS PROD, AVG( SD1.D1_CUSTO ) AS CUST_FRETE " + cCrlf
	cQry += " FROM "+RetSqlName("SF8")+" SF8 INNER JOIN "+RetSqlName("SD1")+" SD1 ON SD1.D1_FILIAL = SF8.F8_FILIAL " + cCrlf
	cQry += "                                                                    AND SD1.D1_DOC = SF8.F8_NFDIFRE " + cCrlf
	cQry += " 									                                 AND SD1.D1_SERIE = SF8.F8_SEDIFRE " + cCrlf
	cQry += " 									                                 AND SD1.D1_FORNECE = SF8.F8_TRANSP " + cCrlf
	cQry += " 									                                 AND SD1.D1_LOJA = SF8.F8_LOJTRAN " + cCrlf
	cQry += "                                INNER JOIN "+RetSqlName("SD1")+" ORG ON ORG.D1_FILIAL = SF8.F8_FILIAL " + cCrlf
	cQry += "                                                                    AND ORG.D1_DOC = SF8.F8_NFORIG " + cCrlf
	cQry += " 									                                 AND ORG.D1_SERIE = SF8.F8_SERORIG " + cCrlf
	cQry += " 									                                 AND ORG.D1_FORNECE = SF8.F8_FORNECE " + cCrlf
	cQry += " 									                                 AND ORG.D1_LOJA = SF8.F8_LOJA " + cCrlf
	cQry += " 									                                 AND ORG.D1_COD = SD1.D1_COD " + cCrlf
	cQry += " WHERE SF8.R_E_C_N_O_ = " + Alltrim(Str(SF8->(RecNo()))) + cCrlf
	cQry += "   AND SF8.D_E_L_E_T_ = ' ' " + cCrlf
	cQry += "   AND SD1.D_E_L_E_T_ = ' ' " + cCrlf
	cQry += "   AND ORG.D_E_L_E_T_ = ' ' " + cCrlf
	//cQry += "   AND SD1.D1_COD = '" + SD1->D1_COD + "' " + cCrlf
	cQry += " GROUP BY SD1.D1_DOC ,SD1.D1_SERIE ,SD1.D1_FORNECE,SD1.D1_LOJA,SD1.D1_TOTAL,SF8.F8_NFORIG,SF8.F8_SERORIG ,SF8.F8_FORNECE,SF8.F8_LOJA,SD1.D1_COD " + cCrlf

	cQry := ChangeQuery(cQry)

	MemoWrite("C:\temp\mt116agr.txt",cQry)
	TCQuery cQry New Alias "_TRBMCD"

	If !_TRBMCD->(EoF())

		While !_TRBMCD->(EoF())
		
			If SB1->(MsSeek( xFilial("SB1") + _TRBMCD->PROD ))
				IF RetArqProd(SB1->B1_COD)
					RecLock("SB1", .F.)
					SB1->B1_UPRC += Round((_TRBMCD->CUST_FRETE / _TRBMCD->QTD_ORIGEM),5)
					MsUnLock()
				else
					RecLock("SBZ", .F.)
					SBZ->BZ_UPRC += Round((_TRBMCD->CUST_FRETE / _TRBMCD->QTD_ORIGEM),5)
					MsUnLock()
				endif
			
			Endif
		
			_TRBMCD->(dbSkip())
		EndDo

	Endif
	MsgRun("Processando...", "Atualizando os dados...",{ || u_FB904EST(.T., SF8->F8_NFDIFRE)} )	
Return

