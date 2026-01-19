#Include 'Protheus.ch'
#include "tryexception.ch"
#INCLUDE 'TOPCONN.CH'
#include "rwmake.ch" 
User Function ESTR001 
	Local oButton1
	Local oButton2
	Local oButton3
	Local oGet1
	Local dGet1 := CTOD(GetMV("MV_UTCEST1"))
	                        
	Local oGet2
	Local dGet2 := Date()
	Local oGet3:=SPACE(100)
	Local cGet3 := (GetMV("MV_UTCEST2"))+ SPACE(100)
	Local oSay1
	Local oSay2
	Local oSay3
	Static oDlg

	DEFINE MSDIALOG oDlg TITLE "RELATÓRIO " FROM 000, 000  TO 250, 500 COLORS 0, 16777215 PIXEL

	@ 077, 004 BUTTON oButton1 PROMPT "Gerar Rel." SIZE 070, 020 OF oDlg PIXEL ACTION(ESTR_OK(dGet2,dGet1,cGet3,"0"))
	@ 076, 082 BUTTON oButton2 PROMPT "Reprocessar Rel" SIZE 070, 020 OF oDlg PIXEL ACTION(ESTR_OK(dGet2,dGet1,cGet3,"1"))
	@ 076, 160 BUTTON oButton3 PROMPT "Canclelar" SIZE 070, 020 OF oDlg PIXEL ACTION(Close(oDlg))
	@ 014, 008 SAY oSay1 PROMPT "DATA INICAL" SIZE 050, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 014, 056 MSGET oGet1 VAR dGet1 SIZE 060, 012 OF oDlg PICTURE "@!D" COLORS 0, 16777215 PIXEL
	@ 030, 007 SAY oSay2 PROMPT "DATA FINAL: " SIZE 050, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 029, 056 MSGET oGet2 VAR dGet2 SIZE 060, 012 OF oDlg PICTURE "@!D" COLORS 0, 16777215 PIXEL
	@ 045, 007 SAY oSay3 PROMPT "TIPO PRODUTO" SIZE 050, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 044, 057 MSGET oGet3 VAR cGet3 SIZE 148, 012 OF oDlg PICTURE "@!"  COLORS 0, 16777215  PIXEL

	ACTIVATE MSDIALOG oDlg CENTERED

	Return

Return

Static Function ESTR_OK(dGet2,dGet1,cGet3,nRepro)
	Local dFim:=""
	Local dIni:= ""
	Local CTipo:="0"
	Local cSite:= GetMV("MV_UTCEST3")
	IF EMPTY(dGet2) .OR.EMPTY(dGet1) .OR. EMPTY(cGet3)
		MsgStop("Existem campos na tela em branco, verifique!!!","Atenção") 
	Else
		dFim:= Dtos(dGet2)
		dIni:= Dtos(dGet1) 
		cTipo:=cValToChar(cGet3)

		If nRepro=="0"
			MsgRun("Aguarde...","",{|| CursorWait(),  ESTR1(dFim,dIni,cTipo,nRepro), CursorArrow()})
			ShellExecute("open","chrome.exe",cSite,"", 1 )
		Else
			MsgRun("Aguarde...","",{|| CursorWait(),  ESTR1(dFim,dIni,cTipo,nRepro), CursorArrow()})
		EndIf





	EndIf



Return NIL


Static Function ESTR1(dFim,dIni,cTipo,nRepro)
Local i
	Local nCusto:=0
	Loca nRet:=0
	Local cCodigo:=""
	Local aProd:={}
	Local aData:={}
	Local aSB9:={}
	Local cCont:=0
	Local strESTR2:=""
	Local dData2:=""
	Local nTotal:=0
	Local  SaldoIni:=0
	Local cQuery:=""
	Local nCont1:=0
	Local nCont2:=0
	Private cDirLoc:=""
	Private cDir :=""
	Private _cCRLF:= Chr(13) + Chr(10)
	cDir:=U_CriarPasta(cDirLoc)
	//ESTR1()




	_cLogInt:="********************************************************************************************************" +_cCRLF
	_cLogInt:="INICIO"+_cCRLF
	_cLogInt:="********************************************************************************************************"+_cCRLF
	If nRepro=="0"
		cQuery:="SELECT 'SB9',SUM(CUSTO)AS TOTAL,FILIAL  AS B9_FILIAL,DTDIGIT AS B9_DATA  FROM [RelatoriosUTC].[dbo].[UTC_ESTR001]   WHERE DTDIGIT =(SELECT MAX(DTDIGIT)   FROM [RelatoriosUTC].[dbo].[UTC_ESTR001]) GROUP BY FILIAL,DTDIGIT ORDER BY FILIAL"
		
	else
		F_DELETE(dIni)

		cQuery:="SELECT 'SB9',SUM(B9_VINI1)AS TOTAL,B9_FILIAL,B9_DATA  FROM SB9010 INNER JOIN SB1010 ON B9_COD=B1_COD  WHERE  B1_TIPO IN(" + cTipo + ") AND B9_DATA ='" + dIni + "' GROUP BY B9_FILIAL,B9_DATA ORDER BY SB9010.B9_FILIAL"
	EndIf


	If Select("SB9") > 0
		SB9->(DbCloseArea())
	EndIf
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"SB9",.F.,.T.)
	nCont1:=0
	nCont2:=0
	Count To nCont1
	DbSelectArea("SB9")
	SB9->(DbGoTop())

	While ! SB9->(EOF()) 
	If nRepro=="0"
	dIni:=SB9->B9_DATA
	
	dIni=DTOS(DaySum(CTOD(cValToChar(Stod(dIni)) ), 1 ))
	EndIf
	 
		nCont2:=nCont2+1

		MsgRun("ETAPA 01: Consultando base de dados, aguarde... " + cValToChar(nCont2) + " de " + cValToChar(nCont1)  ,"",{|| CursorWait(),  ,CursorArrow()})
		aadd(aSB9,{SB9->B9_FILIAL,SB9->TOTAL})
		SB9->(dbSkip())
	ENDDO
	If Select("SB9") > 0
		SB9->(DbCloseArea())
	EndIf

	FOR i=1 TO LEN(aSB9)

		nCont1:=LEN(aSB9)
		nCont2:=0

		MsgRun("ETAPA 02: Consultando base de dados, aguarde... " + cValToChar(nCont2) + " de " + cValToChar(nCont1)  ,"",{|| CursorWait(),  ,CursorArrow()})
		cCUSTO:=aSB9[I,2]
		dFim2:= dIni

		WHILE  CTOD(cValToChar(Stod(dFim)))>= CTOD(cValToChar(Stod(dFim2)))

			cCUSTO:=cCUSTO + ESTR2(dFim2,aSB9[i,1],cTipo)

			cQuery:="INSERT INTO [RelatoriosUTC].[dbo].[UTC_ESTR001]([FILIAL], [DTDIGIT],[CUSTO],[FILIAL_NOME])"
			cQuery+="VALUES"
			cQuery+="('"+ aSB9[i,1]+ "','"+ cValToChar(dFim2) + "'," +  cValToChar(cCUSTO) +",'" +  FWFilName ('01',aSB9[i,1]) + "')"
			//_cLogInt:=cQuery+_cCRLF
			//Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "ESTR001" + ".txt", _cLogInt)
			MsgRun("ETAPA 03: Consultando base de dados, aguarde... " + cValToChar(aSB9[i,1])  ,"",{|| CursorWait(),  ,CursorArrow()})
			Insert(cQuery)

			dFim2=DTOS(DaySum(CTOD(cValToChar(Stod(dFim2)) ), 1 ))
		Enddo

	NEXT



Return nil

Static Function ESTR2(cdata,clfilial,cTipo)
	Local  cRet:=0
	Local cQuery := ""


	cQuery += "SELECT 'SD1'AS T, " 
	cQuery +=  "     (SUM(SD1.D1_CUSTO)) AS TOTAL " 
	cQuery += "	,SD1.D1_FILIAL FILIAL,SD1.D1_DTDIGIT AS  DT " 
	cQuery += "FROM SB1010 SB1 " 
	cQuery += "	,SD1010 SD1 " 
	cQuery += "	,SF4010 SF4 " 
	cQuery += "WHERE SB1.B1_COD = SD1.D1_COD " 
	cQuery += "	AND SF4.F4_FILIAL = '    ' " 
	cQuery += "	AND SD1.D1_TES = SF4.F4_CODIGO " 
	cQuery += "	AND SF4.F4_ESTOQUE = 'S' " 
	cQuery += "	AND SD1.D1_DTDIGIT = '"+ cdata + "' " 
	cQuery += "	AND SD1.D1_ORIGLAN <> 'LF' " 
	cQuery += "	AND D1_LOCAL = '01' " 
	cQuery += "	AND SD1.D_E_L_E_T_ = ' ' " 
	cQuery += "	AND SF4.D_E_L_E_T_ = ' ' " 
	cQuery += "	AND SB1.B1_FILIAL = '    ' " 
	cQuery += "	AND SB1.B1_TIPO IN(" + cValToChar(cTipo) + ")" 
	cQuery += "	AND SB1.B1_GRUPO >= '0000' " 
	cQuery += "	AND SB1.B1_GRUPO <= '9999' " 
	cQuery +=  "	AND SB1.B1_COD <> 'PROD. IMPORTADO' " 
	cQuery += "	AND SB1.D_E_L_E_T_ = ' ' " 
	cQuery +=  "	AND SD1.D1_FILIAL = '" + clfilial +"'"
	cQuery += "	GROUP BY SD1.D1_FILIAL,D1_DTDIGIT " 
	cQuery +=  " " 
	cQuery += "UNION  " 
	cQuery +=  " " 
	cQuery += " SELECT 'SD2',(-(SUM(D2_CUSTO1))) AS TOTAL " 
	cQuery += "	,SD2.D2_FILIAL FILIAL, SD2.D2_EMISSAO  AS DT " 
	cQuery += " FROM SB1010 SB1 " 
	cQuery += "	,SD2010 SD2 " 
	cQuery += "	,SF4010 SF4 " 
	cQuery += " WHERE SB1.B1_COD = SD2.D2_COD " 
	cQuery += "	AND SF4.F4_FILIAL = '    ' " 
	cQuery +=  "	AND SD2.D2_TES = SF4.F4_CODIGO " 
	cQuery += "	AND SF4.F4_ESTOQUE = 'S' " 
	cQuery += "	AND SD2.D2_EMISSAO = '"+ cdata +"' " 
	cQuery += "	AND SD2.D2_ORIGLAN <> 'LF' " 
	cQuery += "	AND D2_LOCAL = '01' " 
	cQuery += "	AND SD2.D_E_L_E_T_ = ' ' " 
	cQuery += "	AND SF4.D_E_L_E_T_ = ' ' " 
	cQuery += "	AND SB1.B1_FILIAL = '    ' " 
	cQuery += "	AND SB1.B1_TIPO IN(" + cValToChar(cTipo) + ")" 
	cQuery += "	AND SB1.B1_GRUPO >= '0000' " 
	cQuery += "	AND SB1.B1_GRUPO <= '9999' " 
	cQuery += "	AND SB1.B1_COD <> 'PROD. IMPORTADO' " 
	cQuery += "	AND SB1.D_E_L_E_T_ = ' ' " 
	cQuery += "	AND SD2.D2_FILIAL = '" + clfilial +"'"
	cQuery += "	GROUP BY SD2.D2_FILIAL,SD2.D2_EMISSAO " 
	cQuery += "UNION  " 
	cQuery += " " 
	cQuery += " SELECT 'SD3', " 
	cQuery += "	SUM(CASE WHEN SD3.D3_TM<=499 THEN D3_CUSTO1 ELSE 0 END )-SUM(CASE WHEN SD3.D3_TM>499 THEN D3_CUSTO1 ELSE 0 END ) AS TOTAL " 
	cQuery += "	,SD3.D3_FILIAL FILIAL,SD3.D3_EMISSAO AS DT " 
	cQuery += " FROM SB1010 SB1 " 
	cQuery += "	,SD3010 SD3 " 
	cQuery += " WHERE SB1.B1_COD = SD3.D3_COD " 
	cQuery += "	AND SD3.D3_EMISSAO ='"+ cdata  + "' " 
	cQuery += "	AND D3_ESTORNO <> 'S' " 
	cQuery += "	AND D3_LOCAL = '01' " 
	cQuery += "	AND SB1.B1_FILIAL = '    ' " 
	cQuery += "	AND SB1.B1_TIPO IN(" + cValToChar(cTipo) + ")" 
	cQuery += "	AND SB1.B1_GRUPO >= '0000' " 
	cQuery += "	AND SB1.B1_GRUPO <= '9999' " 
	cQuery += "	AND SB1.B1_COD <> 'PROD. IMPORTADO' " 
	cQuery += "	AND SB1.D_E_L_E_T_ = ' ' " 
	cQuery += "	AND SD3.D_E_L_E_T_ = ' ' " 
	cQuery += "	AND SD3.D3_FILIAL = '" + clfilial +"'" 
	cQuery += " GROUP BY SD3.D3_FILIAL,SD3.D3_EMISSAO"
	If Select("QRY") > 0
		QRY->(DbCloseArea())
	EndIf
	cQuery := ChangeQuery(cQuery)

	DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"QRY",.F.,.T.)
	DbSelectArea("QRY")
	QRY->(DbGoTop())
	While ! QRY->(EOF())
		cRet:=cRet+QRY->TOTAL
		QRY->(dbSkip())
	Enddo


	If Select("QRY") > 0
		QRY->(DbCloseArea())
	EndIf
Return cRet

Static FUNCTION Insert(cQuery)
	TCLink()

	// insert em uma tabela não existente
	nStatus := TCSqlExec(cQuery)

	if (nStatus < 0)
		Alert("Sql com erro" + TCSQLError())
	endif

	TCUnlink()
RETURN

Static FUNCTION F_DELETE(dIni)
	Local cQuery :="DELETE FROM [RelatoriosUTC].[dbo].[UTC_ESTR001] WHERE DTDIGIT >='" + dIni + "'"
	TCLink()

	// insert em uma tabela não existente
	nStatus := TCSqlExec(cQuery)

	if (nStatus < 0)
		Alert("Sql com erro" + TCSQLError())
	endif

	TCUnlink()
RETURN

