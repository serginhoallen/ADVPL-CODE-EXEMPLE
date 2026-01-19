#Include 'Protheus.ch'
#Include 'Topconn.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ SD1100I  ³ Autor ³ Felipe S. Raota             ³ Data ³ 11/06/15  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ felipe.raota@totvs.com.br             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Este Ponto de entrada é executado durante a inclusão do           ³±±
±±³          ³ Documento de Entrada, após a inclusão do item na tabela SD1.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³  /  /  ³                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function MT103UPC()	
	Local aAreaSB1 := SB1->( GetArea() )
	Local aAreaSD1 := SD1->( GetArea() )
	Local aAreaSF1 := SF1->( GetArea() )
	Local nUPrc := 0
	Local cQry := ""
	Local cCrlf := Chr(13) + Chr(10)
	dbSelectArea( "SF8" )
	SF8->( dbSetOrder( 2 ) )
	
	SF1->( dbSetOrder( 1 ) )
	
	SF1->( MsSeek( xFilial( "SF1" ) + SD1->( D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA ) ) )

	If SD1->D1_TIPO != "D"
		
		nUPrc := Round(SD1->D1_CUSTO / SD1->D1_QUANT,5)

		If Select("_TRBMCD") > 0
			_TRBMCD->(dbCloseArea())
		Endif

		If SF8->( MsSeek( xFilial( "SF8" ) + SF1->F1_DOC + SF1->F1_SERIE ) )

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
			cQry += "   AND SD1.D1_COD = '" + SD1->D1_COD + "' " + cCrlf
			cQry += "   AND ORG.D_E_L_E_T_ = ' ' " + cCrlf
			cQry += " GROUP BY SD1.D1_DOC ,SD1.D1_SERIE ,SD1.D1_FORNECE,SD1.D1_LOJA,SD1.D1_TOTAL,SF8.F8_NFORIG,SF8.F8_SERORIG ,SF8.F8_FORNECE,SF8.F8_LOJA,SD1.D1_COD " + cCrlf

			cQry := ChangeQuery(cQry)

			//MemoWrite("C:\temp\mt103upc.txt",cQry)
			TCQuery cQry New Alias "_TRBMCD"
			
			If !_TRBMCD->(EoF())
			
				nUPrc += Round((_TRBMCD->CUST_FRETE / _TRBMCD->QTD_ORIGEM),5)
			
			Endif
		
		Endif
			
	endif
	
	if !IsInCallStack('U_FB904TMK') .and. !IsInCallStack('U_T11') // t11 é do callcenter novo. Machado - Leef - 26/02/19
		DbSelectArea("SB1")
		IF FIELDPOS("B1_MULTPRC") > 0
		   IF dbRLock(SB1->(RECNO())) //Verifica se registro já está bloqueado.
		      SB1->B1_MULTPRC := SD1->D1_VUNIT
		   Else
//			  RecLock( "SB1", .F. )
	     	  SB1->B1_MULTPRC := SD1->D1_VUNIT
//			  SB1->( MsUnlock() )
		   Endif
		EndIf	
	endif

	RestArea( aAreaSB1 )
	RestArea( aAreaSD1 )
	RestArea( aAreaSF1 )

Return nUPrc
