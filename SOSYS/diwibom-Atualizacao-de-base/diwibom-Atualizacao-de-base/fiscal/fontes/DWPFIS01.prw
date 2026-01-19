#include 'protheus.ch'
#include 'parmtype.ch'
#include "rwmake.ch" 
#include "totvs.ch" 
#DEFINE  ENTER CHR(13)+CHR(10) 

User Function DWPFIS01()
	Private cPerg	:= Padr("DWPFIS01",Len(SX1->X1_GRUPO))
	Private dDtIni	:= CTOD("//")
	Private dDtFim	:= CTOD("//")
	Private nEmpreg := 0
	Private nFatura := 0
	Private nVlrFolha:=0
	Private nIPI
	ValidPerg()
	Pergunte(cPerg, .T.)

	DEFINE MSDIALOG oDlg TITLE "E115" FROM 434,480 TO 559,873 PIXEL
	
	//Botões
	@ 020,015 Say "Programa com objetivo de automatizar a geração de dados para o E115 " Font oFont Color CLR_BLACK Pixel
	oBtConf := TButton():New( 039,018,"Parâmetros",oDlg,{|| Pergunte(cPerg, .T.) },037,012,,,,.T.,,'',,,,.F. )
	oBtConf := TButton():New( 039,064,"Confirmar",oDlg,{|| nopcx:= 1, Close(oDlg) },037,012,,,,.T.,,'',,,,.F. )
	oBtCanc := TButton():New( 039,110,"Cancelar" ,oDlg,{|| nOpcx:= 0, Close(oDlg)},037,012,,,,.T.,,'',,,,.F. )
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	If nOpcx == 1
		_processa()
	EndIf

Return

Static Function _processa()
	
	Local cQuery	:= ""
	Local nVlrRef	:= 0
	Local cCFOP		:= ""
	Local lRet		:= .F.
	Local aICMOut	:= {}
	Local cAliasTMP
	
	
	
	dDTIni := DToS(mv_par01) //Data inicial do período de acordo com os parâmetros
	dDTFim := DToS(mv_par02) //Data final do período de acordo com os parâmetros
	
	If mv_par03 > 0  //Número de Empregados
		nEmpreg := mv_par03
		cCodAju := "RS000032"
		lRet := _Consulta(cCodAju)
		If lRet
			_Grava(cCodAju,nEmpreg)
		EndIf
	EndIf
	
	If mv_par04 > 0  //Faturamento
		nFatura := mv_par04
		cCodAju := "RS000031"
		lRet := _Consulta(cCodAju)
		If lRet		
			_Grava(cCodAju,nFatura)
		EndIf
	EndIf
	
	If mv_par05 > 0  //Valor da Folha de Pagamento
		nVlrFolha := mv_par05
		cCodAju := "RS000033"
		lRet := _Consulta(cCodAju)
		If lRet		
			_Grava(cCodAju,nVlrFolha)
		EndIf
	EndIf	
	
	//IPI OBS
	cQuery := "SELECT FT_CFOP, SUM(FT_IPIOBS) VALOR " + ENTER
	cQuery += "FROM " + RetSQLName("SFT") + " " + ENTER
	cQuery += "WHERE D_E_L_E_T_ = '' " + ENTER
	cQuery += "AND FT_TIPOMOV = 'E' " + ENTER
	cQuery += "AND FT_IPIOBS <> '' " + ENTER
	cQuery += "AND FT_DTCANC = '' " + ENTER
	cQuery += "AND FT_TIPO <> 'D' " + ENTER //20171220 - Para não buscar as notas de devolução
	cQuery += "AND FT_ENTRADA BETWEEN '" + dDtIni + "' AND '" + dDtFim + "' " + ENTER
	cQuery += "GROUP BY FT_CFOP " + ENTER
	cAliasTMP := GetNextAlias()
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), cAliasTMP,.F.,.F.)	
	Do While !(cAliasTMP)->(EOF())
		nVlrRef := 0
		cCFOP	:= ""
		cCodAju := "RS013092"
		nVlrRef	:= (cAliasTMP)->VALOR
		cCFOP	:= (cAliasTMP)->FT_CFOP
		//lRet := _Consulta(cCodAju,cCFOP)
		//If lRet
			_Grava(cCodAju,nVlrRef,cCFOP)
		//EndIf
		(cAliasTMP)->(DbSkip())
	EndDo
	DbCloseArea((cAliasTMP))
	
	//ICMS RETIDO
	cQuery := "SELECT FT_CFOP, SUM(FT_ICMSRET) VALOR " + ENTER
	cQuery += "FROM " + RetSQLName("SFT") + " FT " + ENTER
	cQuery += "INNER JOIN " + RetSQLName("SD1") + " D1 " + ENTER
	cQuery += " ON D1.D1_FILIAL = FT.FT_FILIAL " + ENTER
 	cQuery += "AND D1.D1_DOC = FT.FT_NFISCAL " + ENTER
	cQuery += "AND D1.D1_SERIE = FT.FT_SERIE " + ENTER
	cQuery += "AND D1.D1_FORNECE = FT.FT_CLIEFOR " + ENTER
	cQuery += "AND D1.D1_ITEM = FT.FT_ITEM " + ENTER
	cQuery += "INNER JOIN SF4010 F4 " + ENTER 
	cQuery += " ON F4_CODIGO = D1_TES " + ENTER
	cQuery += "WHERE FT.D_E_L_E_T_ = '' AND D1.D_E_L_E_T_ = '' AND F4.D_E_L_E_T_ = '' " + ENTER
	cQuery += "AND FT_TIPOMOV = 'E' " + ENTER
	cQuery += "AND FT_ICMSRET > 0 " + ENTER
	cQuery += "AND FT_DTCANC = '' " + ENTER
	cQuery += "AND FT_TIPO <> 'D' " + ENTER //20171220 - Para não buscar as notas de devolução
	cQuery += "AND FT_ENTRADA BETWEEN '" + dDtIni + "' AND '" + dDtFim + "' " + ENTER
	//cQuery += "AND F4_INCSOL <> 'S' " + ENTER //2017120 - A regra que a contabilidade havia passado estava errada
	cQuery += "AND F4_INCSOL <> 'N' " + ENTER
	cQuery += "GROUP BY FT_CFOP " + ENTER
	cAliasTMP := GetNextAlias()
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), cAliasTMP,.F.,.F.)	
	Do While !(cAliasTMP)->(EOF())
		nVlrRef := 0
		cCFOP	:= ""
		cCodAju := "RS013091"
		nVlrRef	:= (cAliasTMP)->VALOR
		cCFOP	:= (cAliasTMP)->FT_CFOP		
		//lRet := _Consulta(cCodAju,cCFOP)
		//If lRet
			_Grava(cCodAju,nVlrRef,cCFOP)
		//EndIf
		(cAliasTMP)->(DbSkip())
	EndDo
	DbCloseArea((cAliasTMP))	

/*	cQuery := "SELECT FT_CFOP, F4_CODE115, " + ENTER
	cQuery += "    SUM(CASE WHEN F4_VLRE115 = '1' Then FT_VALCONT Else 0 End ) as FT_VALCONT, " + ENTER
	cQuery += "	   SUM(CASE WHEN F4_VLRE115 = '2' Then FT_ISENICM Else 0 End ) as FT_ISENICM, " + ENTER
	cQuery += "	   SUM(CASE WHEN F4_VLRE115 = '3' Then FT_OUTRICM Else 0 End ) as FT_OUTRICM " + ENTER	  
	cQuery += "FROM " + RetSQLName("SFT") + " FT " + ENTER
	cQuery += "INNER JOIN " + RetSQLName("SD1") + " D1 " + ENTER
	cQuery += "  ON D1.D1_FILIAL = FT.FT_FILIAL " + ENTER
	cQuery += " AND D1.D1_DOC = FT.FT_NFISCAL " + ENTER
	cQuery += " AND D1.D1_SERIE = FT.FT_SERIE " + ENTER
	cQuery += " AND D1.D1_FORNECE = FT.FT_CLIEFOR " + ENTER
	cQuery += " AND D1.D1_ITEM = FT.FT_ITEM " + ENTER
	cQuery += "INNER JOIN " + RetSQLName("SF4") + " F4 " + ENTER
	cQuery += "  ON F4_CODIGO = D1_TES " + ENTER
	cQuery += "INNER JOIN " + RetSQLName("CDY") + " CDY " + ENTER
	cQuery += "  ON CDY_CODAJU = F4_CODE115 " + ENTER
	cQuery += "WHERE FT.D_E_L_E_T_ = '' AND D1.D_E_L_E_T_ = ''  " + ENTER
	cQuery += "  AND F4.D_E_L_E_T_ = '' AND CDY.D_E_L_E_T_ = '' " + ENTER
	cQuery += "AND FT_TIPOMOV = 'E' " + ENTER
	cQuery += "AND FT_DTCANC = '' " + ENTER
	cQuery += "AND FT_ENTRADA BETWEEN '" + dDtIni + "' AND '" + dDtFim + "' " + ENTER
	cQuery += "GROUP BY FT_CFOP,F4_CODE115" + ENTER
	cAliasTMP := GetNextAlias()
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), cAliasTMP,.F.,.F.)	
	Do While !(cAliasTMP)->(EOF())
		nVlrRef := 0
		cCFOP	:= ""
		cCodAju := (cAliasTMP)->F4_CODE115
		cCFOP	:= (cAliasTMP)->FT_CFOP
		//lRet := _Consulta(cCodAju,cCFOP)
		//If lRet
			If (cAliasTMP)->FT_VALCONT > 0 
				nVlrRef	:= (cAliasTMP)->FT_VALCONT
			ElseIf (cAliasTMP)->FT_ISENICM > 0
				nVlrRef	:= (cAliasTMP)->FT_ISENICM
			ElseIf (cAliasTMP)->FT_OUTRICM > 0
				nVlrRef	:= (cAliasTMP)->FT_OUTRICM
			EndIf
			_Grava(cCodAju,nVlrRef,cCFOP)
		//EndIf
		(cAliasTMP)->(DbSkip())
	EndDo
	DbCloseArea((cAliasTMP))	

	//NOTAS FISCAIS DE SAÍDA COM CST DO ICMS DIFERENTE DE 60
	cQuery := "SELECT FT_CFOP, F4_CODE115, " + ENTER
	cQuery += "	      SUM(CASE WHEN F4_VLRE115 = '1' Then FT_VALCONT Else 0 End ) as FT_VALCONT, " + ENTER	   
	cQuery += "	      SUM(CASE WHEN F4_VLRE115 = '2' Then FT_ISENICM Else 0 End ) as FT_ISENICM, " + ENTER	   
	cQuery += "	      SUM(CASE WHEN F4_VLRE115 = '3' Then FT_OUTRICM Else 0 End ) as FT_OUTRICM " + ENTER
	cQuery += "FROM " + RetSQLName("SFT") + " FT " + ENTER
	cQuery += "INNER JOIN " + RetSQLName("SD2") + " D2 " + ENTER
	cQuery += "  ON D2.D2_FILIAL = FT.FT_FILIAL " + ENTER
	cQuery += " AND D2.D2_DOC = FT.FT_NFISCAL " + ENTER 
	cQuery += " AND D2.D2_SERIE = FT.FT_SERIE " + ENTER 
	cQuery += " AND D2.D2_CLIENTE = FT.FT_CLIEFOR " + ENTER 
	cQuery += " AND D2.D2_LOJA = FT.FT_LOJA " + ENTER
	cQuery += " AND D2.D2_ITEM = FT.FT_ITEM " + ENTER
	cQuery += "INNER JOIN " + RetSQLName("SF4") + " F4 " + ENTER
	cQuery += "  ON F4_CODIGO = D2_TES " + ENTER
	cQuery += "  AND F4_FILIAL = D2_FILIAL " + ENTER
	cQuery += "INNER JOIN " + RetSQLName("CDY") + " CDY " + ENTER
	cQuery += "ON CDY_CODAJU = F4_CODE115 " + ENTER
	cQuery += "WHERE FT.D_E_L_E_T_ = '' AND D2.D_E_L_E_T_ = '' " + ENTER  
	cQuery += "  AND F4.D_E_L_E_T_ = '' AND CDY.D_E_L_E_T_ = '' " + ENTER
	cQuery += "  AND FT_TIPOMOV = 'S' " + ENTER
	cQuery += "  AND FT_DTCANC = '' " + ENTER
	cQuery += "  AND FT_EMISSAO BETWEEN '" + dDtIni + "' AND '" + dDtFim + "' " + ENTER
	cQuery += "  AND SUBSTRING(D2_CLASFIS,2,2) <> '60' " + ENTER
	cQuery += "GROUP BY FT_CFOP,F4_CODE115 " 
	cAliasTMP := GetNextAlias()
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), cAliasTMP,.F.,.F.)	
	Do While !(cAliasTMP)->(EOF())
		nVlrRef := 0
		cCFOP	:= ""
		cCodAju := (cAliasTMP)->F4_CODE115
		cCFOP	:= (cAliasTMP)->FT_CFOP		
		//lRet := _Consulta(cCodAju,cCFOP)
		//If lRet
			If (cAliasTMP)->FT_VALCONT > 0 
				nVlrRef	:= (cAliasTMP)->FT_VALCONT
			ElseIf (cAliasTMP)->FT_ISENICM > 0
				nVlrRef	:= (cAliasTMP)->FT_ISENICM
			ElseIf (cAliasTMP)->FT_OUTRICM > 0
				nVlrRef	:= (cAliasTMP)->FT_OUTRICM
			EndIf

			_Grava(cCodAju,nVlrRef,cCFOP)
		//EndIf
		(cAliasTMP)->(DbSkip())
	EndDo
	DbCloseArea((cAliasTMP))	
*/	
Return

Static Function _Grava(cCodAju,nVlrRef,cCFOP)
		
	DbSelectArea("CDV")
	Reclock("CDV",.T.)
	CDV->CDV_FILIAL	:= xFilial("CDV")
	CDV->CDV_PERIOD := Substr(dDtIni,1,6)
	CDV->CDV_CODAJU := cCodAju
	CDV->CDV_DESCR	:= Posicione('CDY', 1, xFilial("CDY") + cCodAju, "CDY_DESCR") 
	CDV->CDV_LIVRO	:= "*"
	CDV->CDV_VALOR	:= nVlrRef
	CDV->CDV_CFOP	:= cCFOP
	Msunlock()
	
Return

Static Function _Consulta(cCodAju/*,_cCFOP*/)

	Local _lRet := .T.
		
	DbSelectArea("CDV")
	DbSetOrder(1)
	If DbSeek(xFilial("CDV")+Substr(dDtIni,1,6)+cCodAju/*+_cCFOP*/)
		_lRet := .F.
	EndIf
	
Return _lRet

Static Function ValidPerg()
	local _aRegsPerg := {}
	
	//                     PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
	aadd (_aRegsPerg, {01, "Período De          ", "D", 08, 0,  "!Vazio()",   "", {},"Período De			      "})
	aadd (_aRegsPerg, {02, "Período Ate			", "D", 08, 0,  "!Vazio()",   "", {},"Período Ate			  "})
	aadd (_aRegsPerg, {03, "Número de Empregados", "N", 03, 0,  "",   		 "", {},"Número de Empregados 	  "})
	aadd (_aRegsPerg, {04, "Faturamento			", "N", 09, 2,  "",   		 "", {},"Faturamento			  "})
	aadd (_aRegsPerg, {05, "Valor Folha de Pgto	", "N", 09, 2,  "",   		 "", {},"Valor Folha de Pgto	  "})	
	
	U_ValPerg (cPerg, _aRegsPerg)
Return