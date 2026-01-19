//{IX} ================================================================================
//{IX} 000017 = User Function T5b(_cOr)// Gera PDF - Gera PDF da cotação
//{IX} 000037 = Static Function fImprime()// Imprime cotação
//{IX} 000172 = Static Function fImpCabec( oPrinter )///  Imprime cabeçalho
//{IX} 000227 = Static Function fImpRoda( oPrinter, nLinhaAtu, lUltima, nTotal ) //Imprime rodapé
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "ap5mail.ch"

#DEFINE IMP_DISCO 1
#DEFINE IMP_SPOOL 2
#DEFINE IMP_EMAIL 3
#DEFINE IMP_EXCEL 4

#DEFINE IMP_HTML  5
#DEFINE IMP_PDF   6


User Function LE001PCP()// Gera PDF - Gera PDF da OP
    // Leef Tecnologia - 41524 - Katieli de Oliveira - Agosto/2019
    // ------------------------------------------------ --
    Local lContinua := .T.
    Local aParambox := {}
    Local cTitulo := "Impressão da OP"
    Local aRet := {}
    Local bOK := {|| .T.}
    Local aButtons := {}
    Local lCentered := .T.
    Local nPosX := 0
    Local nPosY := 0
    Local oDlg := nil
    Local cLoad := "LE001PCP.PRW"
    Private nPagina := 0
    //PRIVATE T5B
    alert("LE001PCP")
    fImprime()
Return

// -----------------------------------------------
Static Function fImprime()// Imprime OP
    // -----------------------------------------------
    Local oPrinter:= nil
    Local oBrush1 := TBrush():New( , CLR_BLACK)
    Local oBrush2 := TBrush():New( , CLR_HGRAY)
    Local nI    := 0
    Local nOpc := 1
    Local nX      := 0
    Local lImpPag := .T.
    Local lImpCabec := .T.
    Local nMaxLin := 520
    Local nLinDup := 0
    Local lImpComp := .T.
    Local nLinComp := 0
    Local aRet := {}
    Local nJ := 0
    Local nTotal := 0
    Local nAuxUGB := 0
    Local nNumUGB := 0
    Local cPathInSer   := "\spool"
    Local cPathPdfSer  := "C:\test"
    Local nQtditens := 0
    Local cQry := ""
    Local cNomeRel := "le001pcp.rel"
    //
    PRIVATE nLargura := 189
    PRIVATE nAltura  := 67
    PRIVATE nLargura2:= 46
    PRIVATE nAltura2 := 72
    PRIVATE nLinIni  := 30
    PRIVATE nColIni  := 12
    PRIVATE nLinFim  := 580//830
    PRIVATE nColFim  := 830//580
    //
    PRIVATE nColProEMP := 15
    PRIVATE nColDscPEM := nColProEMP +  150
    PRIVATE nColQntF   := nColDscPEM +  600
    PRIVATE nColPerF   := nColQntF   +  150
    PRIVATE nColQntPr  := nColPerF   +  100
    PRIVATE nColQntEmp := nColQntPr  +  100
    PRIVATE nColQntCon := nColQntEmp +  100
    PRIVATE nColStatus := nColQntCon +  200
    PRIVATE nLinAux
    Private _oFont18N := TFont():New( "ARIAL", , -18, .T. )
    Private _oFont12N := TFont():New( "ARIAL", , -12, .T. )
    Private _oFont12  := TFont():New( "ARIAL", , -12, .F. )
    Private _oFont10  := TFont():New( "ARIAL", , -10, .F. )
    Private _oFont9   := TFont():New( "ARIAL", , -9, .F. )
    Private _oFont9N  := TFont():New( "ARIAL", , -9, .T. )
    Private _oFont8   := TFont():New( "ARIAL", , -8, .F. )
    Private _oFont7N  := TFont():New( "ARIAL", , -7, .T. )
    Private _oFont7   := TFont():New( "ARIAL", , -7, .F. )
    Private _oFont6N  := TFont():New( "ARIAL", , -6, .T. )
    Private _oFont6   := TFont():New( "ARIAL", , -6, .F. )

    IF SELECT("TRB_SC2") > 0
        dbSelectArea("TRB_SC2")
        dbCloseArea()
    EndIf

	/*cQry := " SELECT * FROM ( "
	cQry += "		SELECT	DISTINCT C2_NUM + C2_ITEM + C2_SEQUEN  AS OP "
	cQry += "			,C2_PRODUTO AS CODPRO "
	cQry += "			,(SELECT B1_TIPO FROM SB1020 (NOLOCK) WHERE SB1020.D_E_L_E_T_ <>'*' AND B1_COD = C2_PRODUTO) AS TPPROD "
	cQry += "			,(SELECT B1_DESC FROM SB1020 (NOLOCK) WHERE SB1020.D_E_L_E_T_ <>'*' AND B1_COD = C2_PRODUTO) AS NOMPROD "
	cQry += "			,C2_QUANT AS QTDORIOP "
	cQry += "			,C2_QUJE AS QTDENTOP "
	cQry += "			,D4_DATA AS DATAEMP "
	cQry += "			,(SELECT B1_UGB FROM SB1020 (NOLOCK) WHERE SB1020.D_E_L_E_T_ <>'*' AND B1_COD = C2_PRODUTO) AS UGB "
	cQry += "			,D4_LOCAL AS ALMOX "
	cQry += "			,D4_COD AS CODCOMP "
	cQry += "			,(SELECT B1_DESC FROM SB1020 (NOLOCK) WHERE SB1020.D_E_L_E_T_ <>'*' AND B1_COD = D4_COD) AS NOMCOMP "
	cQry += "			,(SELECT B1_TIPO FROM SB1020 (NOLOCK) WHERE SB1020.D_E_L_E_T_ <>'*' AND B1_COD = D4_COD) AS TPCOMP "
	cQry += "			,G1_QUANT AS QTDFICHA "
	cQry += "			,G1_PERDA AS PERDA "
	cQry += "			,D4_QTDEORI AS EMPORI "
	cQry += "			,D4_QUANT AS EMPENHO "
	cQry += "			,(SELECT SUM(D3_QUANT) FROM SD3020 (NOLOCK) WHERE SD3020.D_E_L_E_T_ <>'*' AND D4_COD = D3_COD AND C2_NUM + C2_ITEM + C2_SEQUEN = D3_OP)  AS QTDREAL "
	cQry += "			,(CASE WHEN D4_DATA IS NULL THEN 'NAO EMPENHADO' WHEN D4_QTDEORI > 0 AND G1_QUANT = 0 AND SD4020.D_E_L_E_T_ ='' THEN 'NOVOEMPENHO' WHEN SD4020.D_E_L_E_T_ = '*' THEN 'EXCLUIDO' WHEN D4_QTDEORI = 0 AND G1_QUANT = 0 AND SD4020.D_E_L_E_T_ ='' THEN 'ZERADO' ELSE 'NORMAL' END) AS STATUS "
	cQry += "		FROM SC2020 (NOLOCK) "
	cQry += "			INNER JOIN SG1020 (NOLOCK) ON C2_PRODUTO = G1_COD " 
	cQry += "			LEFT JOIN SD4020 (NOLOCK) ON D4_OP = C2_NUM + C2_ITEM + C2_SEQUEN  "
	cQry += "		WHERE SC2020.D_E_L_E_T_ <>'*' "
	cQry += "			AND C2_FILIAL = '"+SC2->C2_FILIAL+"' AND C2_NUM = '"+SC2->C2_NUM+"' AND C2_ITEM = '"+SC2->C2_ITEM+"' AND C2_SEQUEN = '"+SC2->C2_SEQUEN+"' AND C2_QUANT > C2_QUJE AND C2_PRODUTO IN "
	cQry += "				(SELECT B1_COD FROM SB1020 (NOLOCK) WHERE D_E_L_E_T_ <> '*' AND B1_UGB <> '') "
	cQry += "			AND D4_QUANT > 0 "   
	cQry += "	) UGBLIST "   
	cQry += "		WHERE TPCOMP IN ('MD','BN') "
	cQry += "		ORDER BY UGB, CODCOMP "*/
	
	cQry := " SELECT DISTINCT C2_NUM + C2_ITEM + C2_SEQUEN AS OP, "
	cQry += " 			C2_PRODUTO AS CODPRO, "
	cQry += " 			(SELECT B1_TIPO FROM SB1020 WHERE  SB1020.D_E_L_E_T_ <>'*' AND B1_COD = C2_PRODUTO)  AS TPPROD, "
	cQry += " 			(SELECT B1_DESC  FROM  SB1020   WHERE  SB1020.D_E_L_E_T_ <>'*' AND B1_COD = C2_PRODUTO) AS NOMPROD, "
	cQry += " 			C2_QUANT AS QTDORIOP, "
	cQry += " 			C2_QUJE AS QTDENTOP, "
	cQry += " 			D4_DATA AS DATAEMP, "
	cQry += " 			(SELECT B1_UGB FROM SB1020 WHERE  SB1020.D_E_L_E_T_ <>'*' AND B1_COD = C2_PRODUTO)  AS UGB, "
	cQry += " 			D4_LOCAL AS ALMOX, "
	cQry += " 			D4_COD AS CODCOMP, "
	cQry += " 			B1_DESC AS NOMCOMP, "
	cQry += " 			B1_TIPO AS TPCOMP,  "
	cQry += " 			B1_UGB UGBX,  "
	cQry += " 			G1_QUANT AS QTDFICHA, "
	cQry += " 			G1_PERDA AS PERDA, "
	cQry += " 			D4_QTDEORI AS EMPORI, "
	cQry += " 			D4_QUANT AS EMPENHO, "
	cQry += " 			(SELECT SUM(D3_QUANT)  FROM  SD3020   WHERE  SD3020.D_E_L_E_T_ <>'*' AND D4_COD = D3_COD AND C2_NUM + C2_ITEM + C2_SEQUEN = D3_OP) AS QTDREAL, "
	cQry += " 			(CASE WHEN D4_DATA IS NULL THEN 'NAO EMPENHADO' WHEN D4_QTDEORI > 0 AND G1_QUANT = 0 AND SD4020.D_E_L_E_T_ =' ' THEN 'NOVOEMPENHO' WHEN SD4020.D_E_L_E_T_ = '*' THEN 'EXCLUIDO' WHEN D4_QTDEORI = 0 AND G1_QUANT = 0 AND SD4020.D_E_L_E_T_ =' ' THEN 'ZERADO' ELSE 'NORMAL' END) AS STATUS "
	cQry += " 		FROM SC2020 "
	cQry += " 			INNER JOIN SG1020 ON C2_PRODUTO = G1_COD "
	cQry += " 			LEFT JOIN SD4020 ON D4_OP = C2_NUM + C2_ITEM + C2_SEQUEN "
	cQry += " 			INNER JOIN SB1020 ON B1_COD = D4_COD "
	cQry += " 		WHERE "
	cQry += " 			SC2020.D_E_L_E_T_ <>'*' AND "
	cQry += "			C2_FILIAL = '010001' AND " 
	cQry += "			C2_NUM = '014697' AND " 
	cQry += "			C2_ITEM = '01' AND " 
	cQry += "			C2_SEQUEN = '001' AND " 
	cQry += "			C2_QUANT > C2_QUJE AND " 
	cQry += "			C2_PRODUTO IN (SELECT B1_COD FROM SB1020 WHERE  D_E_L_E_T_ <> '*' AND B1_UGB <> ' ')  AND " 
	cQry += "			D4_QUANT > 0 AND  "
	cQry += "			B1_TIPO IN ('MD','BN') "
	cQry += "		ORDER BY UGB, B1_UGB, D4_COD "
	memowrite( "C:\test\ARGAAACount.sql", cQry )
	cQry := ChangeQuery(cQry)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRB_SC2",.F.,.T.)

	//oPrinter:=FWMSPrinter():New( cNomeRel, IMP_SPOOL, .F., , .t.)//, , , , .t., , , .t. )
	oPrinter:=TMSPrinter():New( 'teste' )
	
    if !ExistDir(cPathInSer)
      MakeDir(cPathInSer)
    endif
   
   oPrinter:SetPortraint()
   oPrinter:StartPage()
   
   // Imprime cabeçalho
   //nLinAux := fImpCabec(@oPrinter)
   nLinAux := 30
   
   dbSelectArea("TRB_SC2")
   
   //dbgotop()
    do while !TRB_SC2->(eof())
	
		/*If nLinAux >= nMaxLin
			nLinAux := fImpRoda(@oPrinter, nLinAux, .F.,0)
    EndIf*/
		nLinAux += 30
    IF nAuxUGB <> TRB_SC2->UGBX
			
			nAuxUGB := TRB_SC2->UGBX
			nNumUGB++
			oPrinter:Say( nLinAux, nColProEMP ,"LOCAL DE ENTREGA"+cValToChar(nNumUGB)+": UGB"+TRB_SC2->UGBX, _oFont10, 50, CLR_BLACK )
			nLinAux += 30
			oPrinter:Say( nLinAux, nColProEMP , "CODIGO"   , _oFont10, 50, CLR_BLACK )
			oPrinter:Say( nLinAux, nColDscPEM , "DESCRICAO", _oFont10, 50, CLR_BLACK )
			oPrinter:Say( nLinAux, nColQntF	  , "QTD"	   , _oFont10, 50, CLR_BLACK )
			oPrinter:Say( nLinAux, nColPerF	  , "ALOCALCAO", _oFont10, 50, CLR_BLACK )
    EndIf
		nLinAux += 30
		oPrinter:Say( nLinAux, nColProEMP , TRB_SC2->CODCOMP                          	 			 , _oFont10, 50, CLR_BLACK )
		oPrinter:Say( nLinAux, nColDscPEM , TRB_SC2->NOMCOMP                           				 , _oFont10, 50, CLR_BLACK )
		oPrinter:Say( nLinAux, nColQntF	  , padl(Transform( TRB_SC2->QTDFICHA, "@E 999,999.99"  ),10), _oFont10, 50, CLR_BLACK )
		oPrinter:Say( nLinAux, nColPerF	  , TRB_SC2->ALMOX                           				 , _oFont10, 50, CLR_BLACK )
		/*oPrinter:Say( nLinAux, nColPerF   , padl(Transform( TRB_SC2->PERDA,    "@E 999,999.99"  ),14), _oFont10, 50, CLR_BLACK )
		oPrinter:Say( nLinAux, nColQntPr  , padl(Transform( TRB_SC2->EMPORI,   "@E 999,999.99"  ),14), _oFont10, 50, CLR_BLACK )
		oPrinter:Say( nLinAux, nColQntEmp , padl(Transform( TRB_SC2->EMPENHO,  "@E 999,999.99"  ),14), _oFont10, 50, CLR_BLACK )
		oPrinter:Say( nLinAux, nColQntCon , padl(Transform( TRB_SC2->QTDREAL,  "@E 999,999.99"  ),14), _oFont10, 50, CLR_BLACK )
		oPrinter:Say( nLinAux, nColStatus , TRB_SC2->STATUS                           				 , _oFont10, 50, CLR_BLACK )*/
		nQtditens++
      TRB_SC2->(dbskip())
end
   ALERT(nQtditens)
If nQtditens == 0
      msgInfo('Não há dados para imprimir','Atenção')
      Return
EndIf
   //fImpRoda( oPrinter, nLinAux, .T.)
   oPrinter:EndPage()
   oPrinter:Preview()
   //oPrinter:Print()
   
   //FreeObj(oPrinter)
Return

//-------------------------------------------------------
//-------------------------------------------------------
Static Function fImpCabec( oPrinter )///  Imprime cabeçalho
   //-------------------------------------------------------
   Local cBitmap  := GetSrvProfString("StartPath", "") + "lgrl02.bmp"
   Local oBrush1 := TBrush():New( , CLR_BLACK)
   Local oBrush2 := TBrush():New( , CLR_HGRAY)
   Local cPDFEnd := ''
   Local cPDFMun := ''
   Local cPDFEst := ''
   oPrinter:StartPage()
   nPagina += 1
   nLinAux := nLinIni
   oPrinter:Box( nLinIni, nColIni, nLinFim, nColFim )
   oPrinter:SayBitmap( nLinIni + 10, nColIni + 5, cBitmap, nLargura, nAltura )
   /*oPrinter:Say( nLinIni + 10, nLargura +10, SM0->M0_NOMECOM, _oFont12N, 50, CLR_BLACK )
   oPrinter:Say( nLinIni + 30, nLargura +10, "CNPJ: "+SM0->M0_CGC, _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinIni + 45, nLargura +10, "Endereço: "+SM0->M0_ENDCOB, _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinIni + 60, nLargura +10, "Cidade/UF: "+SM0->M0_CIDCOB+"/"+SM0->M0_ESTCOB, _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinIni + 75, nLargura +10, "Telefone: "+SM0->M0_TEL             , _oFont12, 50, CLR_BLACK )*/
   //oPrinter:SayBitmap( nLinIni +  7 , nColFim - nLargura2 - 5, cBitmap2, nLargura2, nAltura2 )
   oPrinter:FillRect({ nLinIni + 80 /*TOP*/, nColIni  /*LEFT*/, nLinIni + 80 /*BOTTOM*/, nColFim /*RIGHT*/ }, oBrush1, "-2" )
   //nLinAux +=  90
   oPrinter:Say( nLinAux +5, nColIni +10, "OP: " + c5Codigo, _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux +5, nColPerF   , "PRODUTO: "   + dToC(d5DtVal) , _oFont12, 50, CLR_BLACK )
   nLinAux += 20
    If nPagina == 1
      cPDFEnd := POSICIONE("SA1",1,xfilial('SA1')+c5Cliente,"A1_END")
      cPDFMun := alltrim(POSICIONE("SA1",1,xfilial('SA1')+c5Cliente,"A1_MUN"))+ ' / ' + alltrim(POSICIONE("SA1",1,xfilial('SA1')+c5Cliente,"A1_EST"))
      oPrinter:Say( nLinAux   , nColIni + 10, "Cód./Cliente:  "+ c5Cliente + c5RazSoc  , _oFont12, 50, CLR_BLACK )
      oPrinter:Say( nLinAux+15, nColIni + 10, "CNPJ:             "+ c5cnpj           , _oFont12, 50, CLR_BLACK )
      oPrinter:Say( nLinAux+30, nColIni + 10, "Endereço:       "+ cPDFEnd      , _oFont12, 50, CLR_BLACK )
      oPrinter:Say( nLinAux+45, nColIni + 10, "Cidade/UF:     "+ cPDFMun     , _oFont12, 50, CLR_BLACK )
      nLinAux += 55
    EndIf
   oPrinter:FillRect( { nLinAux /*TOP*/, nColIni  /*LEFT*/, nLinAux /*BOTTOM*/, nColFim  /*RIGHT*/ }, oBrush1, "-2" )
   nLinAux += 15
   oPrinter:Say( nLinAux, nColProEMP, "Componente"   	 , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux, nColDscPEM, "Desc. Componente" , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux, nColQntF,	  "Qnt. Ficha Tec."  , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux, nColPerF,   "Perda Ficha Tec." , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux, nColQntPr,  "Qnt. Prev. Cons." , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux, nColQntEmp, "Qnt. Empenhada"   , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux, nColQntCon, "Qnt. Consumida"   , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux, nColStatus, "Status"      	 , _oFont12, 50, CLR_BLACK )
   nLinAux += 15
Return nLinAux
//-------------------------------------------------------
Static Function fImpRoda( oPrinter, nLinhaAtu, lUltima, nTotal ) //Imprime rodapé
   //-------------------------------------------------------
   Local cTexto1 := "Dúvidas sobre esta cotação, por gentileza entrar em contato com seu vendedor, tendo em mãos o número da cotação."
   Local cTexto2 := ""
   Local nAux := 795
   Local oBrush1 := TBrush():New( , CLR_BLACK)
   Local oBrush2 := TBrush():New( , CLR_HGRAY)
   Local cValTot := ""
   Local nLinAux := 0
   Local nTam := 0
   // Rodapé do rodapé
   oPrinter:Say( nLinFim -5 , nColIni + 10, cTexto1, _oFont7N, 100, CLR_BLACK )
    If lUltima
      //oPrinter:FillRect( { nAux + 15 /*TOP*/, nColIni + 10 /*LEFT*/, nAux + 30 /*BOTTOM*/, 200 /*RIGHT*/ }, oBrush1, "-2" )
      oPrinter:Say( nLinhaAtu + 15, nColQntEmp   , "TOTAL: R$"                     , _oFont12  , 50 , CLR_BLACK)
      oPrinter:Say( nLinhaAtu + 15, nColStatus   , Transform( nTotal, "@E 9,999,999,999.99" )    , _oFont12N , 50 , CLR_BLACK)
      oPrinter:Say( nLinhaAtu + 15, nColIni + 10, "Obs:"                , _oFont9   , 100, CLR_BLACK )
      nLinhaAtu +=10
      nTam := len(c5Obs)
      nLin := mlcount(c5Obs,40)
        For i := 1 to nLin
         oPrinter:Say( nLinhaAtu + (i*10), nColIni + 10, memoline(c5Obs,40,i) , _oFont12   , 100, CLR_BLACK )
        Next
      nLinhaAtu += 20
      oPrinter:Say( nLinFim -25, nColIni + 10, "Data e Local: " + dToC(date()) + " VERA CRUZ / RS" , _oFont9   , 100, CLR_BLACK )
      oPrinter:Say( nLinFim -15, nColIni + 10, "Vendedor: "     + c5VenInt             , _oFont9   , 100, CLR_BLACK )
    Else
      oPrinter:EndPage()
      nLinAux := fImpCabec( @oPrinter )
    EndIf
Return nLinAux
