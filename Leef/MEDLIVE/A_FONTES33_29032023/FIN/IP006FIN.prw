#INCLUDE "PROTHEUS.CH"
#INCLUDE "RPTDEF.CH"  
#INCLUDE "FWPrintSetup.ch"

#DEFINE	IMP_DISCO 1
#DEFINE	IMP_SPOOL 2
#DEFINE	IMP_EMAIL 3
#DEFINE	IMP_EXCEL 4
#DEFINE	IMP_HTML  5
#DEFINE	IMP_PDF   6 

/*/{Protheus.doc} IP006FIN
Impressão do extrato bancário
@author CBUBLITZ
@since 05/05/2015
@version 1.0
/*/
User Function IP006FIN()
	Local lContinua := .T.
	Local aParambox := {}
	Local cTitulo := "Impressão do Extrato Bancario"
	Local aRet := {}
	Local bOK := {|| .T.}
	Local aButtons := {}
	Local lCentered := .T.
	Local nPosX := 0
	Local nPosY := 0
	Local oDlg := nil
	Local cLoad := "IP006FIN.PRB"
	Local lCanSave := .T.
	Local lUserSave := .T.

	fImprime()

Return

Static Function fImprime()
	Local oPrinter := nil 
	Local cBitmap := GetSrvProfString("StartPath", "") + "DANFE01.BMP"
	Local nLargura := 100
	Local nAltura := 50
	Local nLinIni := 12
	Local nColIni := 12
	Local nLinFim := 595//830
	Local nColFim := 820//580
	Local oBrush1 := TBrush():New( , CLR_BLACK)
	Local oBrush2 := TBrush():New( , CLR_HGRAY)
	Local nI := 0
	Local lImpPag := .T.
	Local lImpCabec := .T.
	Local nMaxLin := 585//700
	Local nLinDup := 0
	Local lImpComp := .T.	
	Local nLinComp := 0
	Local cQuery := ""
	Local nLinAux := 0
	Local nValorTotal := 0	
	Local cHora := ""
	Local aParambox := {}
	Local cDataDe := Space( TamSX3( "E5_DTDISPO" )[1] )
	Local cDataAte := Space( TamSX3( "E5_DTDISPO" )[1] )
	Local cFil := space(TamSX3("E8_FILIAL")[1] )
	Local cBanco := space(TamSX3("E5_BANCO")[1] )
	Local cAgencia := space(TamSX3("E5_AGENCIA")[1] )
	Local cConta := space(TamSX3("E5_CONTA")[1] )
	Local cMoedal := space(TamSX3("E5_MOEDA")[1] )
	Local cMoeda := ""
	Local aRet := {}	
	Local cModo := 0
	Local nSaldoIni := 0
	Local nSaldoAtu := 0
	Local nEntradas := 0
	Local nSaidas := 0
	Local nMoeda	:= 0
	Local nValor := 0
	Local nMoedaBco := 0
	Local cDtSaldoIni := 0
	Local aCombo := {"Pela data do movimento", "Pela data do dia"}
	 
	Private nMoedaBco := 1
	Private nMoedaBco := 1
	
	Private _oFont18N	:= TFont():New( "ARIAL", , -18, .T. )
	Private _oFont12N	:= TFont():New( "ARIAL", , -12, .T. )
	Private _oFont12 	:= TFont():New( "ARIAL", , -12, .F. )
	Private _oFont10N	:= TFont():New( "ARIAL", , -10, .T., .T. )
	Private _oFont9N 	:= TFont():New( "ARIAL", , -9, .T., .T. )
	Private _oFont9 	:= TFont():New( "ARIAL", , -9, .F. )
	Private _oFont6 	:= TFont():New( "ARIAL", , -6, .F. )
	
	AADD( aParamBox, { 1, "Período De"		, Ctod(Space(8))	, "" 	, "", ""		, "", 50, .T. } )
	AADD( aParamBox, { 1, "Período Ate"	, Ctod(Space(8))	, "" 	, "", ""		, "", 50, .T. } )
	AADD( aParamBox, { 1, "Banco"			, cBanco			, "" 	, "", "SA6"	, "",  8, .T. } )
	AADD( aParamBox, { 1, "Agencia"			, cAgencia			, "" 	, "", ""		, "",  8, .T. } )
	AADD( aParamBox, { 1, "Conta"			, cConta			, "" 	, "", ""		, "", 50, .T. } )
	AADD( aParamBox, { 1, "Moeda"			, cMoedal			, "" 	, "", ""		, "",  8, .T. } )
	AADD( aParamBox, { 3, "Modo Conversão"	, 1					,aCombo, 80, '.T.'	,.T.			} )

	If (Parambox(aParamBox, "Parâmetros", @aRet))

		If oPrinter == nil
	
			oPrinter := FWMSPrinter():New( "Extrato_Bancario", IMP_PDF, .F., , .T. )
			
                 
			//oPrinter:SetPortrait()
			oPrinter:SetLandScape() 
			
			oPrinter:SetPaperSize( 9 )//-- 620 x 876 A4
			
			oPrinter:SetMargin( 10, 10, 10, 10 )
			
			oPrinter:cPathPDF :="C:\TEMP\"
	
		EndIf
		
		cHora = TIME()
		
		//Busca saldo inicial
		cQuery := "SELECT"
		cQuery +=" E8_SALATUA,"
		cQuery +=" E8_DTSALAT"
		cQuery +=" FROM SE8010" 
		cQuery +=" WHERE D_E_L_E_T_ = ''"
		cQuery +=" AND E8_BANCO = '" + aRet[3] + "'"
		cQuery +=" AND E8_AGENCIA = '" + aRet[4] + "'"
		cQuery +=" AND E8_CONTA = '" + aRet[5] + "'"
		cQuery +=" AND E8_DTSALAT = (SELECT MAX(E8_DTSALAT) FROM SE8010 WHERE E8_DTSALAT < '" + DtoS(aRet[1]) + "' AND E8_BANCO = '" + aRet[3] + "' AND E8_AGENCIA = '" + aRet[4] + "' AND E8_CONTA = '" + aRet[5] + "' AND D_E_L_E_T_ = '')" 

		MemoWrite( "IP006FIN_1.SQL", cQuery )
		cQuery := ChangeQuery(cQuery)		
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TMPSALDO",.F.,.T.)
		
		nSaldoIni := TMPSALDO->E8_SALATUA
		cDtSaldoIni := TMPSALDO->E8_DTSALAT
		
		If (Alltrim(aRet[6]) == "01")
			cMoeda := "REAL"
		Elseif (Alltrim(aRet[6]) == "02")
			cMoeda := "DOLAR" 
		Elseif (Alltrim(aRet[6]) == "03")
		    cMoeda := ""
		Else
			cMoeda := "EURO"
		Endif 
		
		dbSelectArea( "SA6" )
		SA6->( dbSetOrder( 1 ) )
		SA6->( MsSeek( xFilial( "SA6" ) + aRet[3] + aRet[4] + aRet[5] ) )
		
		nMoedaBco := SA6->A6_MOEDA
		
		//Converte saldo inicial
		If (Val(Alltrim(aRet[6])) != nMoedaBco)
			//Se pela taxa do movimento
			If (aRet[8] == 1)
				nSaldoIni := xMoeda(nSaldoIni,nMoedaBco,Val(aRet[6]),CtoD(SubStr(cDtSaldoIni,7,8)+ "/" + SubStr(SubStr(cDtSaldoIni,5,6),1,2) + "/" + SubStr(cDtSaldoIni,1,4)))
			Else
				nValor := xMoeda(nSaldoIni,nMoedaBco,Val(aRet[6]),dDatabase)
			Endif	
		Else
				nValor := nSaldoIni
		Endif
		

		fImpCabec(@oPrinter,cHora,"",DtoS(aRet[1]),DtoS(aRet[2]),(aRet[3]+" - "+ SA6->A6_NOME),aRet[4],aRet[5],cMoeda,nSaldoIni)

		lImpCabec := .F.
		
		
		cQuery := "SELECT"
		cQuery +=" E5_DTDISPO,"
		cQuery +=" E5_BENEF,"
		cQuery +=" E5_NUMCHEQ,"
		cQuery +=" E5_TIPO,"
		cQuery +=" E5_PREFIXO,"
		cQuery +=" E5_NUMERO,"
		cQuery +=" E5_MOEDA,"
		cQuery +=" E5_RECPAG,"
		cQuery +=" E5_PARCELA,"	//pog
		cQuery +=" E5_CLIFOR,"	//pog
		cQuery +=" E5_LOJA,"		//pog
		cQuery +=" E5_VALOR,"
		cQuery +=" E5_VLMOED2,"
		cQuery +=" E5_HISTOR"
		cQuery +=" FROM SE5010"
		cQuery +=" WHERE SE5010.D_E_L_E_T_ = ''"
		cQuery +=" AND E5_TIPODOC NOT IN ('DC','JR','MT','CM','D2','J2','M2','V2','C2','CP','TL','BA','I2','EI')"
		cQuery +=" AND NOT (E5_MOEDA IN ('C1','C2','C3','C4','C5','CH')"
		cQuery +=" AND E5_NUMCHEQ = '               '"
		cQuery +=" AND (E5_TIPODOC NOT IN('TR','TE')))"
		//cQuery +=" AND	NOT (E5_TIPODOC IN ('TR','TE')"
		//cQuery +=" AND ((E5_NUMCHEQ BETWEEN '*              ' AND '*ZZZZZZZZZZZZZZ') OR (E5_DOCUMEN BETWEEN '*                ' AND '*ZZZZZZZZZZZZZZZZ' )))"
		//cQuery +=" AND NOT (E5_TIPODOC IN ('TR','TE') AND E5_NUMERO = '      ')"
		cQuery +=" AND E5_SITUACA <> 'C'"
		cQuery +=" AND E5_VALOR   <> 0"
		cQuery +=" AND NOT(E5_NUMCHEQ BETWEEN '*              ' AND '*ZZZZZZZZZZZZZZ')"
		cQuery +=" AND E5_DTDISPO >= '" + DtoS(aRet[1]) + "' AND E5_DTDISPO <= '" + DtoS(aRet[2]) + "'"
		cQuery +=" AND E5_BANCO = '" + aRet[3] + "'"
		cQuery +=" AND E5_AGENCIA = '" + aRet[4] + "'"
		cQuery +=" AND E5_CONTA = '" + aRet[5] + "'"
		cQuery +=" ORDER BY E5_DATA, R_E_C_N_O_"

		MemoWrite( "IP006FIN_2.SQL", cQuery )
		cQuery := ChangeQuery(cQuery)		
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TMPDADOS",.F.,.T.)

		nLinAux := 115
		nSaldoAtu := nSaldoIni
		nEntradas := 0
		nSaidas := 0
		 
		While !TMPDADOS->( Eof() )
		///// ERRO INICIO 
	
	  
			If lImpComp
				
				If lImpCabec
					fImpCabec( oPrinter,  cHora, "", DtoS(aRet[1]), DtoS(aRet[2]), (aRet[3] + " - " + SA6->A6_NOME), aRet[4], aRet[5], cMoeda, nSaldoIni )
					nLinComp := nLinAux + 47
				Else
					nLinComp := nLinAux + 25
				Endif
				
				lImpCabec := .F.
				lImpComp := .F.
			
			Endif	
		
			
					
		/*Data*/			oPrinter:Say( nLinComp + 6, nColIni + 10,  SubStr(TMPDADOS->E5_DTDISPO,7,8)+ "/" + SubStr(SubStr(TMPDADOS->E5_DTDISPO,5,6),1,2) + "/" + SubStr(TMPDADOS->E5_DTDISPO,1,4) , _oFont9, 100, CLR_BLACK )
		/*Beneficiario*/	oPrinter:Say( nLinComp + 6, nColIni + 60,  TMPDADOS->E5_BENEF, _oFont9, 100, CLR_BLACK )
		//*Operacao*/		oPrinter:SayAlign( nLinComp -8, nColIni + 215, TMPDADOS->E5_HISTOR, _oFont9, 220, 400,, 3, 2)
		/*Operacao*/		oPrinter:SayAlign( nLinComp -8, nColIni + 215, TMPDADOS->E5_HISTOR, _oFont9,100, CLR_BLACK)
		
		/*Documento*/		oPrinter:Say( nLinComp + 6, nColIni + 440, TMPDADOS->E5_NUMCHEQ, _oFont9, 100, CLR_BLACK )
			/*Tipo*/			oPrinter:Say( nLinComp + 6, nColIni + 500, TMPDADOS->E5_TIPO, _oFont9, 100, CLR_BLACK )
			/*Numero*/			oPrinter:Say( nLinComp + 6, nColIni + 530, TMPDADOS->E5_PREFIXO + " - " + TMPDADOS->E5_NUMERO, _oFont9, 100, CLR_BLACK )
			
			
			
			//Converte moeda
			
			If ((TMPDADOS->E5_VLMOED2 >= TMPDADOS->E5_VALOR) .OR. (Alltrim(TMPDADOS->E5_MOEDA) == 'TB'))			//Se Rotina correta
					
				If ( Alltrim(TMPDADOS->E5_MOEDA) != 'TB' .And. Alltrim(aRet[6]) != STRTRAN(TMPDADOS->E5_MOEDA, "M", "0"))
						//Se pela taxa do movimento
					If (aRet[8] == 1)
						nValor := xMoeda(TMPDADOS->E5_VALOR,Val(STRTRAN(TMPDADOS->E5_MOEDA, "M", "0")),Val(aRet[6]),CtoD(SubStr(TMPDADOS->E5_DTDISPO,7,8)+ "/" + SubStr(SubStr(TMPDADOS->E5_DTDISPO,5,6),1,2) + "/" + SubStr(TMPDADOS->E5_DTDISPO,1,4)))
					Else
						nValor := xMoeda(TMPDADOS->E5_VALOR,Val(STRTRAN(TMPDADOS->E5_MOEDA, "M", "0")),Val(aRet[6]),dDatabase)
					Endif
				Else
					nValor := TMPDADOS->E5_VALOR
				Endif
				// Antes da alteração do dia 22/03/2016
			Else															//Se Rotina Incorreta
				If ( Alltrim(TMPDADOS->E5_MOEDA) != 'TB' .And. Alltrim(aRet[6]) != STRTRAN(TMPDADOS->E5_MOEDA, "M", "0"))
					//Se pela taxa do movimento
					If (aRet[8] == 1)
						nValor := TMPDADOS->E5_VALOR
					Else
						nValor := xMoeda(TMPDADOS->E5_VLMOED2,Val(STRTRAN(TMPDADOS->E5_MOEDA, "M", "0")),Val(aRet[6]),dDatabase)
					Endif	
				Else
					if (TMPDADOS->E5_VLMOED2 = 0) // (TMPDADOS->E5_VLMOED2 > 0)
						//nValor := TMPDADOS->E5_VLMOED2
						//if ((TMPDADOS->E5_NUMERO = "000000305") .and. (TMPDADOS->E5_PARCELA = "01").and. (TMPDADOS->E5_CLIFOR = "003169") .and. (TMPDADOS->E5_LOJA = "0000")) //POG
							nValor := TMPDADOS->E5_VALOR //nValor := TMPDADOS->E5_VLMOED2
						//endif
						/*If(TMPDADOS->E5_VLMOED2 > TMPDADOS->E5_VALOR)
							nValor := TMPDADOS->E5_VLMOED2
						else
							nValor := TMPDADOS->E5_VALOR
						EndIf*/
					else
						If(TMPDADOS->E5_VLMOED2 > TMPDADOS->E5_VALOR)
							nValor := TMPDADOS->E5_VLMOED2
						else
							nValor := TMPDADOS->E5_VALOR
						EndIf
					EndIf
				Endif
			Endif
			
					
			
			If(TMPDADOS->E5_RECPAG == 'R')
			   	oPrinter:Say( nLinComp + 6, nColIni + 610, Transform( nValor, "@E 999,999,999.99" ), _oFont9, 100, CLR_BLACK )	
				nSaldoAtu := nSaldoAtu + nValor
				nEntradas := nEntradas + nValor
			Else
			  oPrinter:Say( nLinComp + 6, nColIni + 675, Transform( nValor, "@E 999,999,999.99" ), _oFont9, 100, CLR_BLACK )	
				nSaldoAtu := nSaldoAtu - nValor
				nSaidas := nSaidas + nValor
			Endif
			
			oPrinter:Say( nLinComp + 6, nColIni + 735, Transform( nSaldoAtu, "@E 999,999,999.99" ), _oFont9, 100, CLR_BLACK )	
			
			//linha Aqui
			oPrinter:Line( nLinComp + 10, nColIni, nLinComp + 10, nColFim, 0,"-4")	
			
			nLinComp += 18
			
			If nLinComp >= nMaxLin
			
				oPrinter:EndPage()
				
				lImpComp := .T.
				
				lImpCabec := .T.
				
				nLinAux := nLinIni + 80//68 70	
			
			Endif	
		
			TMPDADOS->( dbSkip() )
		///// ERRO FIM  
		End
		
		//Caso a consulta de movimentações não retornou nenhum dado
		If (nLinComp == 0)
			nLinComp := 150
		Endif
		
		If nLinComp >= nMaxLin - 50
				oPrinter:EndPage()
				nLinAux := nLinIni + 80
				fImpCabec( oPrinter,  cHora, "", DtoS(aRet[1]), DtoS(aRet[2]), (aRet[3] + " - " + SA6->A6_NOME), aRet[4], aRet[5], cMoeda, nSaldoIni )
				nLinComp := nLinAux + 47
		Endif	
			
		oPrinter:Say( nLinComp + 20, nColIni + 340, "SALDO INICIAL:", _oFont9N, 100, CLR_BLACK )	
		oPrinter:Say( nLinComp + 20, nColIni + 440, Transform( nSaldoIni, "@E 999,999,999.99" ), _oFont9N, 100, CLR_RED )	
		oPrinter:Say( nLinComp + 32, nColIni + 340, "ENTRADAS NO PERÍODO:", _oFont9N, 100, CLR_BLACK )	
		oPrinter:Say( nLinComp + 32, nColIni + 440, Transform( nEntradas, "@E 999,999,999.99" ), _oFont9N, 100, CLR_RED )	
		oPrinter:Say( nLinComp + 44, nColIni + 340, "SAÍDAS NO PERÍODO:", _oFont9N, 100, CLR_BLACK )	
		oPrinter:Say( nLinComp + 44, nColIni + 440, Transform( nSaidas, "@E 999,999,999.99" ), _oFont9N, 100, CLR_RED )	
		oPrinter:Say( nLinComp + 56, nColIni + 340, "SALDO ATUAL:", _oFont9N, 100, CLR_BLACK )	
		oPrinter:Say( nLinComp + 56, nColIni + 440, Transform( nSaldoAtu, "@E 999,999,999.99" ), _oFont9N, 100, CLR_RED )	
		oPrinter:EndPage()
	
		oPrinter:Print()
	
		FreeObj( oPrinter )
		DbCloseArea("TMPSALDO")
		DbCloseArea("TMPDADOS")
	Endif
		
Return

Static Function fImpCabec( oPrinter, hora, cFil, cDataDe, cDataAte, cBanco, cAgencia,cConta , cMoeda, cSaldo )
	Local cTexto1 := ""
	Local cTexto2 := ""
	Local cBitmap := GetSrvProfString("StartPath", "") + "lgrl01.bmp"
	Local nLargura := 100
	Local nAltura := 30
	Local nLinIni := 12
	Local nColIni := 12
	Local nLinFim := 595//830
	Local nColFim := 820//580
	Local oBrush1 := TBrush():New( , CLR_BLACK)
	Local oBrush2 := TBrush():New( , CLR_HGRAY)
		
	oPrinter:StartPage()
	
	oPrinter:Box( nLinIni + 5, nColIni, nLinFim, nColFim )
	
	oPrinter:SayBitmap( nLinIni + 10, nColIni + 5, cBitmap, nLargura, nAltura )
	
	oPrinter:Say( nLinIni + 30, nColIni + 330, "EXTRATO BANCÁRIO", _oFont18N, 50, CLR_BLACK )

	oPrinter:Say( nLinIni + 20, nColIni + 575, "PERÍODO DE: ", _oFont12, 50, CLR_BLACK )
	oPrinter:Say( nLinIni + 20, nColIni + 695, SubStr(cDataDe,7,8)+ "/" + SubStr(SubStr(cDataDe,5,6),1,2) + "/" + SubStr(cDataDe,1,4), _oFont12, 50, CLR_RED )
	oPrinter:Say( nLinIni + 32, nColIni + 575, "PERÍODO ATÉ: ", _oFont12, 50, CLR_BLACK )
	oPrinter:Say( nLinIni + 32, nColIni + 695, SubStr(cDataAte,7,8)+ "/" + SubStr(SubStr(cDataAte,5,6),1,2) + "/" + SubStr(cDataAte,1,4), _oFont12, 50, CLR_RED)
	oPrinter:Say( nLinIni + 44, nColIni + 575, "FILIAL: ", _oFont12, 50, CLR_BLACK )
	If (Empty(cFil))
		oPrinter:Say( nLinIni + 44, nColIni + 695, "TODAS", _oFont12, 50, CLR_RED )
	Else
		oPrinter:Say( nLinIni + 44, nColIni + 695, cFil, _oFont12, 50, CLR_RED )
	Endif
	oPrinter:Say( nLinIni + 56, nColIni + 575, "EMISSÃO RELATÓRIO: ", _oFont12, 50, CLR_BLACK )
	oPrinter:Say( nLinIni + 56, nColIni + 695, DtoC(dDatabase) + " - " + hora, _oFont12, 50, CLR_RED )
	
	oPrinter:FillRect( { nLinIni + 80 /*TOP*/, nColIni + 1 /*LEFT*/, nLinIni + 92 /*BOTTOM*/, nColFim - 1 /*RIGHT*/ }, oBrush2, "-2" )     	
	
	oPrinter:Say( nLinIni + 88, nColIni + 10,  "BANCO:"			, _oFont10N, 100, CLR_BLACK )
	oPrinter:Say( nLinIni + 88, nColIni + 350, "AGENCIA:"		, _oFont10N, 100, CLR_BLACK )
	oPrinter:Say( nLinIni + 88, nColIni + 455, "CONTA:"			, _oFont10N, 100, CLR_BLACK )
	oPrinter:Say( nLinIni + 88, nColIni + 530, "MOEDA:"			, _oFont10N, 100, CLR_BLACK )
	oPrinter:Say( nLinIni + 88, nColIni + 620, "SALDO INICIAL:"	, _oFont10N, 100, CLR_BLACK )
	
	oPrinter:Say( nLinIni + 88, nColIni + 45,  cBanco	, _oFont10N, 100, CLR_BLACK )
	oPrinter:Say( nLinIni + 88, nColIni + 395, cAgencia	, _oFont10N, 100, CLR_BLACK )
	oPrinter:Say( nLinIni + 88, nColIni + 490, cConta	, _oFont10N, 100, CLR_BLACK )
	oPrinter:Say( nLinIni + 88, nColIni + 570, cMoeda	, _oFont10N, 100, CLR_RED )
	oPrinter:Say( nLinIni + 88, nColIni + 685, Transform( cSaldo, "@E 999,999,999.99" ), _oFont10N, 100, CLR_RED )

	oPrinter:Line( nLinIni + 92, nColIni, nLinIni + 92, nColFim, 0,"-4")
	
	oPrinter:Say( nLinIni + 110, nColIni +  	      10, "DATA"				, _oFont9, 100, CLR_RED )
	oPrinter:Say( nLinIni + 110, nColIni +  /*80*/  60, "BENEFICIÁRIO"		, _oFont9, 100, CLR_RED )
	oPrinter:Say( nLinIni + 110, nColIni + /*260*/ 215, "OPERAÇÃO"			, _oFont9, 100, CLR_RED )
	oPrinter:Say( nLinIni + 110, nColIni + /*410*/ 435, "DOCUMENTO"			, _oFont9, 100, CLR_RED )
	oPrinter:Say( nLinIni + 110, nColIni + /*480*/ 500, "TIPO"				, _oFont9, 100, CLR_RED )
	oPrinter:Say( nLinIni + 110, nColIni + /*520*/ 530, "PREFIXO/TÍTULO"	, _oFont9, 100, CLR_RED )
	oPrinter:Say( nLinIni + 110, nColIni +         605, "ENTRADAS"			, _oFont9, 100, CLR_RED )
	oPrinter:Say( nLinIni + 110, nColIni +         670, "SAÍDAS"				, _oFont9, 100, CLR_RED )
	oPrinter:Say( nLinIni + 110, nColIni +         725, "SALDO ATUAL"		, _oFont9, 100, CLR_RED )

			
	
	oPrinter:Line( nLinIni + 120, nColIni, nLinIni + 120, nColFim, 0,"-4")

Return
