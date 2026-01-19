#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#Include "TbiConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ KLLR004  ³ Autor ³Gregory Araujo         ³ Data ³11/12/2015³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Etiqueta de Identificacao de Saída do almoxarifado e central³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ u_KllR004()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Especifico KLL                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function KLLR004(lPonto)

	Local cPerg			:= PadR("KLLR004",10)
	Local cFilePrint	:= "etiqueta_identificação_saída_almoxarifado_e_central"+ DtoS( dDataBase ) + StrTran(Time(),":","")
	Local cPathInServer	:= "\spool\"
	Local cMsg			:= ""
	Local cSession		:= GetPrinterSession()
	Local aDevice		:= {}
	Local lOk			:= .T.
		
	Private oFont6  := TFont():New('Arial',,6 ,.T.)
	Private oFont6n := TFont():New('Arial',,6 ,.T.,.T.)
	Private oPrint  := Nil
	Private oSetup  := Nil 
	
	Private nLin	:= 0
	Private nCol	:= 0
	Private nLinBar	:= 0
	Private nColBar := 0	
	
	Private aExec   := { .F.,"" }
	Private lPe		:= (lPonto != Nil )	

	If lPe
	   aExec:=R004SDB()// Grava informações do ponto de entrada
	   	//aExec[1] := .T. // Não popula o AliasTmp, pois utiliza o aCols
	Else
		
		If Pergunte(cPerg,.T.)
			aExec := R004Area( MV_PAR01, MV_PAR02, MV_PAR03, MV_PAR04, MV_PAR05, MV_PAR06	) // Retorna a area da query
		EndIf
		
	EndIf
		
	If aExec[1]

		aAdd(aDevice,"DISCO") // 1
		aAdd(aDevice,"SPOOL") // 2
		aAdd(aDevice,"EMAIL") // 3
		aAdd(aDevice,"EXCEL") // 4
		aAdd(aDevice,"HTML" ) // 5
		aAdd(aDevice,"PDF"  ) // 6
		
		nLocal       	:= If( GetProfString( cSession,"LOCAL"			,"SERVER"		,.T. ) == "SERVER"	,1,2 )
		nOrientation	:= If( GetProfString( cSession,"ORIENTATION"	,"PORTRAIT"	,.T. ) == "PORTRAIT"	,1,2 )
		cDevice     	:= 		GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )
		nPrintType		:= aScan( aDevice,{|x| x == cDevice } )
		
		nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
		oSetup := FWPrintSetup():New( nFlags , cFilePrint )
		
		oSetup:SetPropert(PD_PRINTTYPE   , IMP_SPOOL)
		oSetup:SetPropert(PD_ORIENTATION , nOrientation)
		oSetup:SetPropert(PD_DESTINATION , nLocal)
		oSetup:SetPropert(PD_MARGIN      , {0,0,0,0})
		oSetup:SetPropert(PD_PAPERSIZE   , 6)
		
		lAdjustToLegacy := .F.
		lDisableSetup   := .T.
		lViewPDF        := .T.
		lPdfAsPng       := .T.
		
		oPrint := FWMSPrinter():New( cFilePrint ,IMP_SPOOL , lAdjustToLegacy , cPathInServer , lDisableSetup , , oSetup , , , lPdfAsPng , , lViewPDF )
		
		If oSetup:Activate() == PD_OK // PD_OK =1
		
			// ----------------------------------------------
			// Salva os Parametros no Profile  
			// ----------------------------------------------
			WriteProfString( cSession, "LOCAL"      , If(oSetup:GetProperty(PD_DESTINATION) == 1 ,"SERVER"    ,"CLIENT"    ), .T. )
			WriteProfString( cSession, "PRINTTYPE"  , If(oSetup:GetProperty(PD_PRINTTYPE)   == 1 ,"SPOOL"     ,"PDF"       ), .T. )
			WriteProfString( cSession, "ORIENTATION", If(oSetup:GetProperty(PD_ORIENTATION) == 1 ,"PORTRAIT"  ,"LANDSCAPE" ), .T. )
			
			// ----------------------------------------------
			// Define saida de impressão
			// ----------------------------------------------
			oPrint:SetPortrait()
			oPrint:SetMargin( 0,0,0,0 ) //nEsquerda, nSuperior, nDireita, nInferior
			
			If	oSetup:GetProperty(PD_PRINTTYPE) = IMP_SPOOL
				
				//oPrint:SetPaperSize(27)
				oPrint:nDevice := IMP_SPOOL
				// ----------------------------------------------
				// Salva impressora selecionada
				// ----------------------------------------------
				fwWriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
				oPrint:cPrinter := oSetup:aOptions[PD_VALUETYPE]
						
			ElseIf oSetup:GetProperty(PD_PRINTTYPE) = IMP_PDF
				
				//oPrint:SetPaperSize(0,80,50)
				oPrint:nDevice := IMP_PDF
				// ----------------------------------------------
				// Define para salvar o PDF
				// ----------------------------------------------
				oPrint:cPathPDF := oSetup:aOptions[PD_VALUETYPE]
							
			EndIf
			
			Processa( {|| lOk := R004Exec() }, "Imprimindo etiqueta" ,"Aguarde...." )
		
			If lOk
				oPrint:Preview() // Abre preview do PDF
			EndIf
			
		EndIf	
	
		FreeObj( oPrint ) 
		FreeObj( oSetup )
		oPrint   := Nil
		oSetup   := Nil
	
	Else
	
		cMsg := "Não há etiqueta a ser impressa." + CRLF + CRLF
		cMsg += "Verifique os parâmetros de impressão e execute novamente a rotina."
		
		Aviso("Atenção!",cMsg,{"Ok"},1)
		
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R004Area ³ Autor ³Gregory Araujo         ³ Data ³11/12/2015³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Monta a area da query                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R004Area()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1:[1] Retorno logico se ha dados na query               ³±±
±±³          ³      [2] Area Temporaria da query                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function R004Area(cDocumIni, cDocumFin, cDataIni, cDataFin, cProdIni, cProdFin )

	Local aRet			:= {.F.,""}
	Local cQuery		:= ""
	Local cAliasTmp		:= GetNextAlias()
	Local aAreaSDB		:= SDB->(GetArea())
	
			
	cQuery := "     SELECT SDB.DB_PRODUTO," 
	cQuery += "            SDB.DB_LOTECTL,"
	cQuery += "            SDB.DB_DATA,"
	cQuery += "            SDB.DB_DOC"
	cQuery += "       FROM " + RetSqlName("SDB") + " SDB"
	cQuery += "      WHERE SDB.DB_FILIAL = '" + xFilial("SDB") + "'"
	cQuery += "        AND SDB.DB_ORIGEM = 'SD3' "
	cQuery += "        AND SDB.DB_TM = '502' "
	cQuery += "        AND SDB.DB_DATA >= '" + DtoS(cDataIni)  + "'"
	cQuery += "        AND SDB.DB_DATA <= '" + DtoS(cDataFin)  + "'"
	cQuery += "        AND SDB.DB_ESTORNO <> 'S' "
	cQuery += "        AND SDB.DB_DOC      BETWEEN '" + cDocumIni + "' AND '" + cDocumFin + "'"
	cQuery += "        AND SDB.DB_PRODUTO  BETWEEN '" + cProdIni  + "' AND '" + cProdFin  + "'"
	cQuery += "        AND SDB.D_E_L_E_T_<> '*' " 	
      
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T. )     
	
	TCSetField(cAliasTmp,"DB_DATA","D",08,0) 

	dbSelectArea( cAliasTmp )
	( cAliasTmp )->( dbGoTop() )

	If ( cAliasTmp )->( !EoF() )
	
		aRet[1] := .T.
		aRet[2] := cAliasTmp
	
	EndIf

RestArea(aAreaSDB)


Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R004SDB ³ Autor ³Paola                  ³ Data ³24/04/2017³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Monta a area da query                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R004sdb()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1:[1] Retorno logico se ha dados na query               ³±±
±±³          ³      [2] Area Temporaria da query                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function R004SDB( )

	Local aRet			:= {.F.,""}
	Local cQuery		:= ""
	Local cAliasTmp		:= GetNextAlias()
	Local aAreaSDB		:= SDB->(GetArea())
	
			
	cQuery := "     SELECT SDB.DB_PRODUTO," 
	cQuery += "            SDB.DB_LOTECTL,"
	cQuery += "            SDB.DB_DATA,"
	cQuery += "            SDB.DB_DOC"
	cQuery += "       FROM " + RetSqlName("SDB") + " SDB"
	cQuery += "      WHERE SDB.DB_FILIAL = '" + xFilial("SDB") + "'"
	cQuery += "        AND SDB.DB_ORIGEM = 'SD3' "
	cQuery += "        AND SDB.DB_TM = '502' "
	cQuery += "        AND SDB.DB_DATA = '" + Dtos(Date())  + "'"
	cQuery += "        AND SDB.DB_ESTORNO <> 'S' "
	cQuery += "        AND SDB.DB_DOC  = '"+ SDB->DB_DOC + "'"
	cQuery += "        AND SDB.D_E_L_E_T_<> '*' " 	
      
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T. )     
	
	TCSetField(cAliasTmp,"DB_DATA","D",08,0) 

	dbSelectArea( cAliasTmp )
	( cAliasTmp )->( dbGoTop() )

	If ( cAliasTmp )->( !EoF() )
	
		aRet[1] := .T.
		aRet[2] := cAliasTmp
	
	EndIf

RestArea(aAreaSDB)


Return( aRet )







/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R004Exec ³ Autor ³Gregory Araujo         ³ Data ³17/11/2015³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Executa a rotina de impressao                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R004Exec()                                                 ³±±
?±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Retorno logico da execucao da rotina                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function R004Exec()

	Local cAliasTmp	:= aExec[2]
	Local lRet		:= .T.
	Local nI		:= 0
	Local nPosProd 
	Local nPosLote

	While ( cAliasTmp )->( !EoF() )
			
			nLin 	:= 018
			nCol	:= 012
			nLinBar := 4.11
			nColBar := 2.20
			
			oPrint:StartPage()                 
				
				dbSelectArea("SB1")
				dbSetOrder(1)
				dbSeek(xFilial("SB1")+( cAliasTmp )->DB_PRODUTO)				
				R004Imp(( cAliasTmp )->DB_PRODUTO,; 
								  SB1->B1_DESC,; 
              			  ( cAliasTmp )->DB_PRODUTO,;
						  ( cAliasTmp )->DB_LOTECTL,; 
						  ( cAliasTmp )->DB_DATA,; 
						  ( cAliasTmp )->DB_DOC)
	
			oPrint:EndPage()
			( cAliasTmp )->( dbSkip() )
		EndDo
		
		( cAliasTmp )->( dbCloseArea() )
	
		
Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R004Imp  ³ Autor ³Gregory Araujo         ³ Data ³11/12/2015³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Imprime as informacoes a serem impressas na etiqueta        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³R004Imp(ExpC1, ExpC2, ExpC3, ExpC4)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do Produto                                    ³±±
±±³          ³ExpC2: Descricao do Produto                                 ³±±
±±³          ³ExpC3: Lote do Produto                                      ³±±
±±³          ³ExpC4: Codigo de Barras do Produto                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function R004Imp( cCodProd, cDescProd, cCodBar, cLoteProd, cData, cDoc)
    
    nCol 	+= 0     
    nLin 	+= 0     
    nLinBar += 0
    nColBar += 0    
    
   	oPrint:Say( nLin	, nCol		, "COD. PRODUTO: "		, oFont6n )
  	oPrint:Say( nLin	, nCol+060 	, AllTrim(cCodProd)		, oFont6n)
	                               	
 	oPrint:Say( nLin+7	, nCol 		, "DESCRICAO: "			, oFont6n )
  	oPrint:Say( nLin+7	, nCol+060 	, SubStr(AllTrim(cDescProd),1,24)	, oFont6n)
	
	//-- Cod. Barras
  	oPrint:Say( nLin+20	, nCol 		, "CODIGO: " + AllTrim(cCodBar)	, oFont6n )
	oPrint:FwMsBar("CODE128", nLinBar-0.8,nColBar-1,AllTrim(cCodBar)   ,oPrint,.F.,,,,0.5, , , , .F. )
   	
 	oPrint:Say( nLin+50	, nCol		, "LOTE: " + AllTrim(cLoteProd)	, oFont6n )
	oPrint:FwMsBar("CODE128", nLinBar+1.8,nColBar-1,AllTrim(cLoteProd), oPrint,.F.,,,,0.5, , , , .F. )

 	oPrint:Say( nLin+50, nCol+090	, "DATA SEPARAÇÃO: " + Transform(cData, "@E")		, oFont6n )	
   	
   	oPrint:Say( nLin+82	, nCol		, "DOCUMENTO: " + cDoc	, oFont6n )
	oPrint:FwMsBar("CODE128", nLinBar+4.6,nColBar-1,AllTrim(cDoc), oPrint,.F.,,,,0.5, , , , .F. )
 	oPrint:Say( nLin+82, nCol+85	 , "INDUSTRIA BRASILEIRA"	, oFont6n )
 	//oPrint:Say( nLin+82, nCol+120	 , "BRASILEIRA"	, oFont6n )
 	
     
Return
