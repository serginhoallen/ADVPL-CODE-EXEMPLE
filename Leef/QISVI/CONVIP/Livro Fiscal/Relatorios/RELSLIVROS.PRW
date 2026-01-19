#Include "Protheus.ch" 
#Include "Topconn.ch"
#Include "Tbiconn.ch"          
#Include "FWPrintSetup.ch"
#Include "RptDef.ch"

/*/{Protheus.doc} RelSLivros
Relatório RelSLivros - Lista Notas Fiscais de Entrada que não estão nos Livros Fiscais.
@author Lucas Moresco - Sosys Business Insight
@since 04/11/2015
@version 1.0
/*/
User Function RELSLIVROS()     

Local cPerg := "RELSLIVROS"

Private oDlgT1, oMWnd, oBnt1, oBnt2, oBnt3
Private	aCampos := {}

	CriaPerg(cPerg)
	
	If (! Pergunte(cPerg,.T.))
		Return(.F.)
	EndIf
	
	aCampos	:= {{ "FILIAL"   		 , ,"FILIAL"		 ,"@!"},;
				{ "DT_ENTRAD"        , ,"DATA ENTRADA"   ,"@D"},;
				{ "ESPECIE"          , ,"ESPECIE"		 ,"@!"},;
				{ "SERIE"            , ,"SERIE DOC"		 ,"@!"},;
				{ "NUMERO"           , ,"NUMERO DOC"	 ,"@!"},;
				{ "DT_EMISSAO"       , ,"DATA EMISSAO"	 ,"@D"},;
				{ "CNPJ"             , ,"CNPJ"           ,"@R 99.999.999/9999-99"},;
				{ "UF"               , ,"ESTADO"         ,"@!"},;
				{ "VLR_TOTAL"        , ,"VALOR TOTAL"	 ,"@E 999,999,999.9999"},;
			    { "CFOP"             , ,"CFOP"		     ,"@9"}}	  

	MsgRun("Aguarde...","Processando",{|| MontTrab() })

	cAlias	:=	Alias()	
	
	If (! Empty(cAlias))
	
		DEFINE MSDIALOG oDlgT1 TITLE OemToAnsi("Rel. Notas Fiscais s/ Livro Fiscal") From 0,0 To 560,1300 OF oMWnd PIXEL
	
		oBrowse := MsSelect():New(cAlias,,,aCampos,,,{3,3,260,650})	
		oBnt1	:= TButton():New( 265, 480, "Excel",oDlgT1,{||Processa({|lEnd| ExpExcel(), "Exportando para Excel"})}, 40,10,,,.F.,.T.,.F.,,.F.,,,.F. )    
	    oBnt2   := TButton():New( 265, 540, "PDF",oDlgT1,{||Processa({|lEnd| ImpPDF(), "Exportando para PDF"})}, 40,10,,,.F.,.T.,.F.,,.F.,,,.F. )    	
		oBnt3	:= TButton():New( 265, 600, "Sair",oDlgT1,{||oDlgT1:End()}, 40,10,,,.F.,.T.,.F.,,.F.,,,.F. )    	
		
		ACTIVATE MSDIALOG oDlgT1 CENTERED

	EndIf
	
	If Select("TMPQRY") > 0
		DbSelectArea("TMPQRY")
		TMPQRY->(DbCloseArea("TMPQRY"))
	EndIf
	
	If Select("TMPQRY2") > 0
		DbSelectArea("TMPQRY2")
		TMPQRY2->(DbCloseArea("TMPQRY2"))
	EndIf
	
Return()

Static Function LucasT()

Local cA := ""

Return(.T.)
	                                   
/*/{Protheus.doc} MontTrab
Gera a consulta por SQL.
@author Lucas Moresco - Sosys Business Insight Business Insight
@since 04/11/2015
@version 1.0
/*/	                                   
Static Function MontTrab()

Local cArqPRO	 := CriaTrab(aCampos,.F.)
Local cArqName := Left(Alltrim(cArqPRO),8)+'.Dbf'
Local cQry := ""

	If Select("TMPQRY") > 0
		TMPQRY->(DbCloseArea("TMPQRY"))
	EndIf	                                   	                                
	
	cQry := "SELECT F1_FILIAL AS FILIAL, SUBSTRING(F1_DTDIGIT,7,2)+ '/' +SUBSTRING(F1_DTDIGIT,5,2)+ '/' +SUBSTRING(F1_DTDIGIT,1,4) AS DT_ENTRAD, F1_ESPECIE AS ESPECIE, F1_SERIE AS SERIE, "+chr(13)
	cQry += "       F1_DOC AS NUMERO, SUBSTRING(F1_EMISSAO,7,2)+ '/' +SUBSTRING(F1_EMISSAO,5,2)+ '/' +SUBSTRING(F1_EMISSAO,1,4) AS DT_EMISSAO, A2_CGC AS CNPJ, A2_EST AS UF, SUM(D1_TOTAL) AS VLR_TOTAL, D1_CF AS CFOP "+chr(13)
	cQry += " FROM "+RetSqlName("SF1")+" SF1(NOLOCK) "+chr(13)
	cQry += "  INNER JOIN "+RetSqlName("SD1")+" SD1(NOLOCK) "+chr(13)
	cQry += "   ON (SF1.F1_DOC = SD1.D1_DOC AND SF1.F1_SERIE = SD1.D1_SERIE AND SD1.D1_FILIAL = '"+xFilial("SD1")+"' AND SD1.D_E_L_E_T_ <> '*')
	cQry += "  LEFT JOIN "+RetSqlName("SA2")+" SA2(NOLOCK) "+chr(13)
	cQry += "   ON (SF1.F1_FORNECE = SA2.A2_COD AND SF1.F1_LOJA = SA2.A2_LOJA AND SA2.A2_FILIAL = '"+xFilial("SA2")+"' AND SA2.D_E_L_E_T_ <> '*')
	cQry += "  LEFT JOIN "+RetSqlName("SF3")+" SF3(NOLOCK) "+chr(13)
	cQry += "   ON (SF3.F3_NFISCAL = SF1.F1_DOC AND SF3.F3_SERIE = SF1.F1_SERIE AND SF3.F3_FILIAL = '"+xFilial("SF3")+"' AND SF3.D_E_L_E_T_ <> '*')
	cQry += "  WHERE "+chr(13)
	cQry += "  SF3.F3_NFISCAL IS NULL AND "+chr(13)
	cQry += "  SF1.F1_DTDIGIT BETWEEN '"+DtoS(MV_PAR01)+"' AND '"+DtoS(MV_PAR02)+"' AND "+chr(13)
	cQry += "  SF1.D_E_L_E_T_ <> '*' "+chr(13)
	cQry += " GROUP BY F1_FILIAL, F1_DTDIGIT, F1_ESPECIE, F1_SERIE, F1_DOC, F1_EMISSAO, A2_CGC, A2_EST, D1_CF "+chr(13)
	cQry += "ORDER BY F1_EMISSAO, F1_DOC, F1_SERIE, F1_FILIAL "
	
	TCQUERY cQry NEW ALIAS "TMPQRY"

	dbSelectArea("TMPQRY");DbGoTop()
	
	If TMPQRY->(Eof())         
	
		MsgInfo("Nenhum registro encontrado para os parâmetros selecionados")
		If (Select("TMPQRY") > 0)
			TMPQRY->(DbCloseArea('TMPQRY'))
		EndIf
	
		Return(.F.)
	
	EndIf 
    
	Copy to &cArqName
	DbUseArea(.T.,'DBFCDX',cArqName, 'TMPQRY2', .F., .F. )
	
	
Return(.T.)


/*/{Protheus.doc} CriaPerg
Cria Perguntas no SX1.
@author Lucas Moresco - Sosys Business Insight
@since 04/11/2015
@version 1.0
/*/	 
Static Function CriaPerg(cPerg)

	PutSx1(cPerg,"01","Entrada Inicial"     ,"Entrada Inicial"     ,"Issue Date Ini"	,"MV_CH1","D",8,0,0  ,"G","",""   ,"","","mv_par01","","","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"02","Entrada Final"       ,"Entrada Final"       ,"Issue Date Fim"	,"MV_CH2","D",8,0,0  ,"G","",""   ,"","","mv_par02","","","","","","","","","","","","","","","","","","","")

Return()

/*/{Protheus.doc} ExpExcel
Exporta relatório para Excel
@author Lucas Moresco - Sosys Business Insight
@since 04/11/2015
@version 1.0
/*/	 
Static Function ExpExcel()

Local oExcelApp 
Local oExcel
Local cSpreadSheet := ""
Local cTable       := ""
Local cArq         := CriaTrab(Nil,.F.) + ".xml"
Local cDirTmp      := GetTempPath()

	If ! ApOleClient( 'MsExcel' ) 
	   MsgStop("MsExcel nao instalado.") 
	   Return(Nil)       
	EndIf 
	
	oExcel := FWMSEXCEL():New()
	cSpreadSheet := "Rel. Notas Fiscais s/ Livro Fiscal"
	cTable       := "Rel. Notas Fiscais s/ Livro Fiscal"
	oExcel:AddworkSheet(cSpreadSheet)
	oExcel:AddTable (cSpreadSheet,cTable)
	oExcel:AddColumn(cSpreadSheet,cTable,"FILIAL",1,1,.F.)
	oExcel:AddColumn(cSpreadSheet,cTable,"DATA ENTRADA",1,1,.F.)
	oExcel:AddColumn(cSpreadSheet,cTable,"ESPECIE",1,1,.F.)	
	oExcel:AddColumn(cSpreadSheet,cTable,"SERIE DOC",1,1,.F.)
	oExcel:AddColumn(cSpreadSheet,cTable,"NUMERO DOC",1,1,.F.)
	oExcel:AddColumn(cSpreadSheet,cTable,"DATA EMISSAO",1,1,.F.)
	oExcel:AddColumn(cSpreadSheet,cTable,"CNPJ",1,1,.F.)
	oExcel:AddColumn(cSpreadSheet,cTable,"ESTADO",1,1,.F.)
	oExcel:AddColumn(cSpreadSheet,cTable,"VALOR TOTAL",1,1,.F.)
	oExcel:AddColumn(cSpreadSheet,cTable,"CFOP",1,1,.F.)
	                                 
	dbSelectArea("TMPQRY");DbGoTop()
	
	While ! Eof()
		
		oExcel:AddRow(cSpreadSheet,cTable,;
		{AllTrim(TMPQRY->FILIAL),;
		Transform(TMPQRY->DT_ENTRAD,"@D"),;
		AllTrim(TMPQRY->ESPECIE),;
		AllTrim(TMPQRY->SERIE),;
		AllTrim(TMPQRY->NUMERO),;
		Transform(TMPQRY->DT_EMISSAO,"@D"),;
		Transform(TMPQRY->CNPJ,"@R 99.999.999/9999-99"),;
		AllTrim(TMPQRY->UF),;
		Transform(TMPQRY->VLR_TOTAL,"@E 999,999,999.99"),;
		Transform(TMPQRY->CFOP,"@9")})
		
		DbSkip()
	EndDo
	                 
	cArq := CriaTrab( NIL, .F. ) + ".xml"
	cDirTmp := GetTempPath()
	
	oExcel:Activate()
	oExcel:GetXMLFile(cArq)
	
	If __CopyFile( cArq, cDirTmp + cArq )
		oExcelApp := MsExcel():New()
		oExcelApp:WorkBooks:Open( cDirTmp + cArq )
		oExcelApp:SetVisible(.T.)
	EndIf
	
	
Return(.T.)


/*/{Protheus.doc} ImpPDF
Imprime relatório em PDF
@author Lucas Moresco - Sosys Business Insight
@since 04/11/2015
@version 1.0
/*/	 
Static Function ImpPDF()

Local lAdjustToLegacy := .F.
Local lDisableSetup  := .T.

Private oPrinter
Private oFont5	   := TFont():New('Arial' , , -5, .T. , .F. )
Private oFont6	   := TFont():New('Arial' , , -6, .T. , .F. )
Private oFont6N	   := TFont():New('Arial' , , -6, .T. , .T. )
Private oFont7	   := TFont():New('Arial' , , -7, .T. , .F. )
Private oFont6N	   := TFont():New('Arial' , , -7, .T. , .T. )
Private oFont8	   := TFont():New('Arial' , , -8, .T. , .F. )
Private oFont8N	   := TFont():New('Arial' , , -8, .T. , .T. )
Private oFont10	   := TFont():New('Arial' , , -10, .T. , .F. )
Private oFont10N   := TFont():New('Arial' , , -10, .T. , .T. )
Private oFont11	   := TFont():New('Arial' , , -11, .T. , .F. )
Private oFont11N   := TFont():New('Arial' , , -11, .T. , .T. )
Private oFont12	   := TFont():New('Arial' , , -12, .T. , .F. )
Private oFont12N   := TFont():New('Arial' , , -12, .T. , .T. )
Private oFont13	   := TFont():New('Arial' , , -13, .T. , .F. )
Private oFont13N   := TFont():New('Arial' , , -13, .T. , .T. )
Private oFont14	   := TFont():New('Arial' , , -14, .T. , .F. )
Private oFont14N   := TFont():New('Arial' , , -14, .T. , .T. )
Private oFont15	   := TFont():New('Arial' , , -15, .T. , .F. )
Private oFont15N   := TFont():New('Arial' , , -15, .T. , .T. )
Private oFont16	   := TFont():New('Arial' , , -16, .T. , .F. )
Private oFont16N   := TFont():New('Arial' , , -16, .T. , .T. )
Private oFont18	   := TFont():New('Arial' , , -18, .T. , .F. )
Private oFont18N   := TFont():New('Arial' , , -18, .T. , .T. )
Private oFont24	   := TFont():New('Arial' , , -24, .T. , .F. )
Private oFont24N   := TFont():New('Arial' , , -24, .T. , .T. )
Private cWhite     := Rgb(255,255,255)
Private cBlue      := Rgb(0,128,192)
Private cGray      := Rgb(224,224,224)
Private cGrayPI    := Rgb(240,240,240)
Private cL1Gray    := Rgb(248,248,248)
Private cL2Gray    := Rgb(240,240,240)
Private oBrushBlue := TBrush():New(,cBlue)
Private oBrushGray := TBrush():New(,cGray)
Private oBrushPI   := TBrush():New(,cGrayPI)
Private oBrushL1G  := TBrush():New(,cL1Gray)
Private oBrushL2G  := TBrush():New(,cL2Gray)

Private cNomPdf	:= "RelEntLiv" + dtos(Date()) + "_" + SubStr(Time(),1,2) + SubStr(Time(),4,2) + SubStr(Time(),7,2)

Private cLocPdf	:= GetTempPath()
Private cArqLoc	:= cLocPdf + cNomPdf + ".pdf" 

Private cSrvPdf	:= "\spool\" 
Private cArqSrv	:= cSrvPdf + cNomPdf + ".pdf" 
Private cArqSrR	:= cSrvPdf + cNomPdf + ".rel" 

	
	oPrinter := FWMsPrinter():New(cNomPdf, IMP_PDF, lAdjustToLegacy,cSrvPdf, lDisableSetup, , , , , , .F., .T.)
	
	oPrinter:SetPortrait()
	oPrinter:SetPaperSize(9)
	oPrinter:cPathPDF := cLocPdf
	
	Processa({|lEnd| ImpRel(), "Imprimindo relatório, aguarde..."})
	
	oPrinter:Preview()
	
	FreeObj(oPrinter)
	oPrinter := Nil

Return(.T.)


/*/{Protheus.doc} ImpRel
Função auxiliar para montagem das linhas do relatório.
@author Lucas Moresco - Sosys Business Insight
@since 04/11/2015
@version 1.0
/*/	 
Static Function ImpRel()


Private nCurPaper := 1
Private nMaxLin   := 700
Private nLine     := 0

	ImpCabec(nCurPaper) 
    
	DbSelectArea("TMPQRY");dbGoTop()

	While TMPQRY->(!Eof())	
		oPrinter:Fillrect( {nLine,000,nLine,844}, oBrushL1G, "16")
		
		oPrinter:Say(nLine, 005 ,AllTrim(TMPQRY->FILIAL)                     , oFont10,,)      
		oPrinter:Say(nLine, 035 ,AllTrim(Transform(TMPQRY->DT_ENTRAD,"@D"))  , oFont10,,)      
		oPrinter:Say(nLine, 100 ,AllTrim(TMPQRY->ESPECIE)                    , oFont10,,)      
		oPrinter:Say(nLine, 140 ,AllTrim(TMPQRY->SERIE)                      , oFont10,,)      
		oPrinter:Say(nLine, 190 ,AllTrim(TMPQRY->NUMERO)                     , oFont10,,)      
		oPrinter:Say(nLine, 250 ,AllTrim(Transform(TMPQRY->DT_EMISSAO,"@D")) , oFont10,,)      
		oPrinter:Say(nLine, 320 ,AllTrim(Transform(TMPQRY->CNPJ,"@R 99.999.999/9999-99"))    , oFont10,,)      
		oPrinter:Say(nLine, 420 ,AllTrim(TMPQRY->UF)                         , oFont10,,)      
		oPrinter:Say(nLine, 490 ,AllTrim(Transform(TMPQRY->VLR_TOTAL,"@E 999,999,999.999"))  , oFont10,,)      
		oPrinter:Say(nLine, 560 ,AllTrim(Transform(TMPQRY->CFOP,"@9"))       , oFont10,,)      
	
		nLine+= 14	
	
		If (nLine > nMaxLin)
			oPrinter:EndPage()
			nCurPaper++
			ImpCabec(nCurPaper)
		EndIf
		  
		TMPQRY->(dbSkip())	
    
	EndDo

Return()

/*/{Protheus.doc} ImpCabec
Função auxiliar para montagem do cabecalho do relatório.
@author Lucas Moresco - Sosys Business Insight
@since 04/11/2015
@version 1.0
/*/	 
Static Function ImpCabec(nCurPaper) 

Local nCabLin := 0080
    
	nLine := 0100    
    oPrinter:StartPage()
    
    oPrinter:Say( 0030, 010,AllTrim(SM0->M0_NOME), oFont12)  
	oPrinter:Say( 0050, 010, "Rel. Notas Fiscais s/ Livro Fiscal", oFont16N)
	
	oPrinter:Say( 0030, 0490, "Folha:", oFont12)                                 
	oPrinter:Say( 0030, 0522, cValToChar(nCurPaper), oFont12)
	
	oPrinter:Say( 0045, 0490, "Data:", oFont12)
	oPrinter:Say( 0045, 0522, DtoC(Date()), oFont12)
	                                 
	oPrinter:Say( 0060, 0490, "Hora:", oFont12)                                 
	oPrinter:Say( 0060, 0522, Time(), oFont12)  
	
	oPrinter:Fillrect( {nCabLin,000,nCabLin,844}, oBrushBlue, "16")
	
	oPrinter:Say(nCabLin + 4, 005,"Filial"        , oFont12,,cWhite)      
	oPrinter:Say(nCabLin + 4, 035,"Data Entrada"  , oFont12,,cWhite)
	oPrinter:Say(nCabLin + 4, 100,"Espécie"       , oFont12,,cWhite)
	oPrinter:Say(nCabLin + 4, 140,"Série Doc"     , oFont12,,cWhite)      		
	oPrinter:Say(nCabLin + 4, 190,"Núm Doc."      , oFont12,,cWhite)      
	oPrinter:Say(nCabLin + 4, 250,"Data Emissão"  , oFont12,,cWhite)      
	oPrinter:Say(nCabLin + 4, 320,"CNPJ"          , oFont12,,cWhite)      
	oPrinter:Say(nCabLin + 4, 420,"Estado"        , oFont12,,cWhite)      
	oPrinter:Say(nCabLin + 4, 490,"Valor Total"   , oFont12,,cWhite)      
	oPrinter:Say(nCabLin + 4, 560,"CFOP"          , oFont12,,cWhite)  
		
Return()