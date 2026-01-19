///Bibliotecas
#Include "Protheus.ch"
#INCLUDE "FWCOMMAND.CH"
#Include "TopConn.ch"

//Constantes
#Define STR_PULA    Chr(13)+Chr(10)

/*/{Protheus.doc} CCOMR01
Funcao que cria Relatorio Compras 
@author Henrique Martins - HDthink
@since 06/12/2022
@version 1.0
    @example
    u_CCOMR01()
/*/

User Function CCOMR01()

	dbSelectArea("SX1")

	If(pergunte("CCOMR01",.T.))

		RptStatus({|| CCOMR01A()}, "Aguarde...", "Executando rotina...")

	EndIf

RETURN

Static function CCOMR01A()

	Local aArea        := GetArea()
	Local cQuery        := ""
	Local oExcel := FWMsExcelEx():New()
	Local cArquivo    := GetTempPath()+'CCOMR01.xml'
	Local nAtual := 0
	Local nTotal := 0
	Local nIx  := 0
	Local nI   := 0
	Local _cCCusto := ""
	Local _cCCDesc := ""
	Local _cNomeApv := ""
	Local cUserslb  := GetMV("ZZ_USRVSBC")
	Local cCompP   := ""//GETMV("ZZ_USRVSPC")
	Local cUSRVSBC := "('"//GetMV("ZZ_USRVSBC")
	Local cClassC  := ""//AllTrim(SuperGetMV("ZZ_CLASSPC", .F., " "))
	Local cClasses := "('"
	Local cUserLib := Alltrim(__CUSERID)
	//Private cPerg	   	:= "CCOMR01"
	Local nRecnoAC9 := 0
	Local nRecnoSF1 := 0
	Local wStatus   := 0
	Local wSaldo    := 0

	DBSelectArea("ZZG")
	DBSetOrder(1)

	if dbSeek(xFilial('ZZG')+__CUSERID)
		wxClass:=allTrim(ZZG_CLASSE)
		wxUSRGRP :=allTrim(ZZG_USRGRP)

		IF !empty(wxUSRGRP) .and. !empty(wxClass)
			//cFiltro :=" (C7_XUSERO $ '"+__CUSERID +"')   "     ////  O Próprio Usuário
			//cfiltro := cFiltro + " .or.   ( C7_XUSERO $ '"+wxUSRGRP+ "' .and.  !(C7_XCODCLA $ '"+wxClass + "') )"
			cClassC := wxClass
			cUserLib += "|"+wxUSRGRP
		Endif

		IF empty(wxUSRGRP) .and. !empty(wxClass)
			//cfiltro :=   " !(C7_XCODCLA $ '"+wxClass + "')  "
			cClassC := wxClass
		endif

		IF !empty(wxUSRGRP) .and. empty(wxClass)
			//cFiltro :=" (C7_XUSERO $ '"+__CUSERID +"')   "     ////  O Próprio Usuário
			//cfiltro := cFiltro + " .or.   ( C7_XUSERO $ '"+wxUSRGRP+ "' )"
			cUserLib += "|"+wxUSRGRP
		Endif

	Else

		If Alltrim(__CUSERID) $ GetMV("ZZ_USRVSBC")

			cUserLib := "" // Pode Ver tudo

		EndIf

	Endif

	cCompP := Separa(cUserLib,"|")
	cZZClass :=Separa(cClassC,"|")

	If Len(cZZClass) > 0

		For nIx := 1 to Len(cZZClass)
			cClasses += IIF(nIx > 1,",'","") + cZZClass[nIx] + "'"
		Next nIx

		cClasses += ")"

	EndIf

	If Len(cCompP) > 0

		For nI := 1 to Len(cCompP)
			cUSRVSBC += IIF(nI > 1,",'","") + cCompP[nI] + "'"
		Next nI

		cUSRVSBC += ")"

	EndIf

	if select("QRYSCR") > 0
		QRYSCR->(Dbclosearea())
	Endif

	//Pegando os dados //

	If MV_PAR09 == 1 .or. MV_PAR09 == 2

		cQuery += " SELECT  " + STR_PULA
		cQuery += " C7_FILIAL, " + STR_PULA
		cQuery += " C7_ITEM, " + STR_PULA
		cQuery += " C7_NUM, " + STR_PULA
		cQuery += " C7_EMISSAO, " + STR_PULA
		cQuery += " C7_FORNECE+' - '+A2_NOME AS FORNECE, " + STR_PULA
		cQuery += " C7_PRODUTO, " + STR_PULA
		cQuery += " C7_DESCRI, " + STR_PULA
		cQuery += " C7_XCODCLA, " + STR_PULA
		cQuery += " C7_XCLASSE, " + STR_PULA
		cQuery += " C7_CC AS CCUSTO, " + STR_PULA
		cQuery += " C7_XCDESCR DESCRCC, " + STR_PULA
		cQuery += " C7_ITEMCTA, " + STR_PULA
		cQuery += " C7_XDESIC, " + STR_PULA
		cQuery += " C7_XCCRATE CCRATEIO," + CRLF
		cQuery += " C7_PRECO, " + STR_PULA
		cQuery += " C7_QUANT, " + STR_PULA
		cQuery += " C7_TOTAL, " + STR_PULA
		cQuery += " C7_QUJE,  " + STR_PULA
		cQuery += " C7_OBS, " + STR_PULA
		cQuery += " C7_XUSERO, " + STR_PULA
		cQuery += " C7_XSCUNIC, " + STR_PULA
		cQuery += " C1_XSCUNIC, " + STR_PULA
		cQuery += " C7_XEMAIL, " + STR_PULA
		cQuery += " C7_XTEL, " + STR_PULA
		cQuery += " C7_XVENC01, " + STR_PULA
		cQuery += " C7_XVENC02, " + STR_PULA
		cQuery += " C7_XVENC03, " + STR_PULA
		cQuery += " C7_DATPRF, " + STR_PULA
		cQuery += " CASE WHEN F1_XDTINCL = '' THEN D1_DTDIGIT ELSE F1_XDTINCL END AS DTDIGIT," + STR_PULA
		cQuery += " (SELECT TOP 1 CR_APROV FROM SCR010 SCR WHERE SCR.CR_NUM = SC7.C7_NUM AND SCR.CR_STATUS IN ('02','04','06') AND SCR.D_E_L_E_T_ <> '*') AS APROV, " + STR_PULA
		cQuery += " 'Aguardando Aprovacao' AS STATUS_APROV, " + STR_PULA
		cQuery += " ' ' AS DT_APROV,  " + STR_PULA
		cQuery += " ISNULL((SELECT top 1 CASE WHEN AC9_CODOBJ = NULL then 'Sem Anexo' Else 'Com Anexo' END FROM AC9010 AC9 WHERE AC9.AC9_FILENT = SC7.C7_FILIAL AND AC9_ENTIDA = 'SC7' AND SUBSTRING(AC9_CODENT,1,8) = SC7.C7_FILIAL+SC7.C7_NUM AND AC9.D_E_L_E_T_ <> '*') ,'Sem Anexo ') AS ANEXO, " + STR_PULA
		//cQuery += " (SELECT top 1 CONVERT(VARCHAR,DATEADD(DAY,((ASCII(SUBSTRING(AC9_USERGI,12,1)) - 50) * 100 + (ASCII(SUBSTRING(AC9_USERGI,16,1)) - 50)),'19960101'),112) FROM AC9010 AC9 WHERE AC9.AC9_FILENT = SC7.C7_FILIAL AND AC9_ENTIDA = 'SC7' AND SUBSTRING(AC9_CODENT,1,8) = SC7.C7_FILIAL+SC7.C7_NUM AND AC9.D_E_L_E_T_ <> '*') AS DATACH " + STR_PULA
		cQuery += " (SELECT MAX(AC9.R_E_C_N_O_) FROM AC9010 AC9 WHERE AC9.AC9_FILENT = SC7.C7_FILIAL AND AC9_ENTIDA = 'SC7' AND SUBSTRING(AC9_CODENT,1,8) = SC7.C7_FILIAL+SC7.C7_NUM AND AC9.D_E_L_E_T_ <> '*') AS DATACH " + STR_PULA

		//Thabata 23/05/23 -  usuario de inclus?o
		cQuery += " ,D1_DOC, D1_SERIE,  D1_QUANT, D1_PEDIDO, D1_ITEMPC, F1_USERLGA, F1_USERLGI, SF1.R_E_C_N_O_ AS RECNO " + STR_PULA

		cQuery += " FROM SC7010 SC7 " + STR_PULA

		//Thabata 23/05/23 -  usuario de inclus?o
		cQuery += " LEFT JOIN SD1010 SD1 " + STR_PULA
		cQuery += " ON SD1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery += " AND SD1.D1_FILIAL = SC7.C7_FILIAL " + STR_PULA
		cQuery += " AND SD1.D1_PEDIDO = SC7.C7_NUM " + STR_PULA
		cQuery += " AND SD1.D1_ITEMPC = SC7.C7_ITEM " + STR_PULA
		cQuery += " AND SD1.D1_FORNECE = SC7.C7_FORNECE AND SD1.D1_LOJA = SC7.C7_LOJA " + STR_PULA
		cQuery += " AND SD1.D1_COD = SC7.C7_PRODUTO " + STR_PULA

		cQuery += " LEFT JOIN SF1010 SF1 " + STR_PULA
		cQuery += " ON SF1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery += " AND SF1.F1_FILIAL = SD1.D1_FILIAL " + STR_PULA
		cQuery += " AND SF1.F1_FORNECE = SD1.D1_FORNECE AND SF1.F1_LOJA = SD1.D1_LOJA " + STR_PULA
		cQuery += " AND SF1.F1_DOC = SD1.D1_DOC " + STR_PULA
		cQuery += " AND SF1.F1_SERIE = SD1.D1_SERIE " + STR_PULA

		cQuery += " LEFT JOIN SC1010 SC1  " + STR_PULA
		cQuery += " ON SC1.D_E_L_E_T_ <> '*'  " + STR_PULA
		cQuery += " AND SC1.C1_FILIAL = SC7.C7_FILIAL  " + STR_PULA
		cQuery += " AND SC1.C1_NUM = SC7.C7_NUMSC  " + STR_PULA
		cQuery += " AND SC1.C1_ITEM = SC7.C7_ITEMSC  " + STR_PULA

		cQuery += " INNER JOIN SA2010 SA2  " + STR_PULA
		cQuery += " 	ON SA2.A2_COD = SC7.C7_FORNECE AND SA2.A2_LOJA = SC7.C7_LOJA AND SA2.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery += " WHERE " + STR_PULA
		cQuery += "  SC7.C7_CONAPRO = 'B' " + STR_PULA
		cQuery += "  AND SC7.C7_FILIAL BETWEEN '  ' AND 'ZZ' " + STR_PULA
		cQuery += "  AND SC7.C7_NUM BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' " + STR_PULA
		cQuery += "  AND SC7.C7_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' " + STR_PULA
		cQuery += "  AND SC7.C7_FORNECE BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' " + STR_PULA
		cQuery += "  AND SC7.C7_LOJA BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' " + STR_PULA
		cQuery += "  AND SC7.C7_RESIDUO = ' ' " + STR_PULA

		If !Empty(cClassC)//__CUSERID $ cCompP
			cQuery += "  AND SC7.C7_XCODCLA NOT IN "+cClasses+" " + STR_PULA
		EndIf

		if !Empty(cUserLib) .and. ((__CUSERID <> "000000") .or. !(__CUSERID $ cUserslb))
			cQuery += "  AND SC7.C7_XUSERO IN "+cUSRVSBC+"  " + STR_PULA
		EndIf

		cQuery += "  AND SC7.D_E_L_E_T_ <> '*' " + STR_PULA

	EndIf

	If MV_PAR09 == 1

		cQuery += "  UNION ALL " + STR_PULA

	EndIf

	If MV_PAR09 == 1 .or. MV_PAR09 == 3

		cQuery += "  SELECT " + STR_PULA
		cQuery += "  C7_FILIAL, " + STR_PULA
		cQuery += "  C7_ITEM, " + STR_PULA
		cQuery += "  C7_NUM, " + STR_PULA
		cQuery += "  C7_EMISSAO, " + STR_PULA
		cQuery += "  C7_FORNECE+' - '+A2_NOME AS FORNECE, " + STR_PULA
		cQuery += "  C7_PRODUTO, " + STR_PULA
		cQuery += "  C7_DESCRI, " + STR_PULA
		cQuery += "  C7_XCODCLA, " + STR_PULA
		cQuery += "  C7_XCLASSE, " + STR_PULA
		cQuery += "  C7_CC AS CCUSTO, " + STR_PULA
		cQuery += "  C7_XCDESCR DESCRCC, " + STR_PULA
		cQuery += "  C7_ITEMCTA, " + STR_PULA
		cQuery += "  C7_XDESIC, " + STR_PULA
		cQuery += "  C7_XCCRATE CCRATEIO," + CRLF
		cQuery += "  C7_PRECO, " + STR_PULA
		cQuery += "  C7_QUANT, " + STR_PULA
		cQuery += "  C7_TOTAL, " + STR_PULA
		cQuery += "  C7_QUJE, " + STR_PULA
		cQuery += "  C7_OBS, " + STR_PULA
		cQuery += "  C7_XUSERO, " + STR_PULA
		cQuery += "  C7_XSCUNIC, " + STR_PULA
		cQuery += "  C1_XSCUNIC, " + STR_PULA
		cQuery += "  C7_XEMAIL, " + STR_PULA
		cQuery += "  C7_XTEL, " + STR_PULA
		cQuery += "  C7_XVENC01, " + STR_PULA
		cQuery += "  C7_XVENC02, " + STR_PULA
		cQuery += "  C7_XVENC03, " + STR_PULA
		cQuery += "  C7_DATPRF, " + STR_PULA
		cQuery += " CASE WHEN F1_XDTINCL = '' THEN D1_DTDIGIT ELSE F1_XDTINCL END AS DTDIGIT," + STR_PULA
		cQuery += " (SELECT TOP 1 CR_APROV FROM SCR010 SCR WHERE SCR.CR_NUM = SC7.C7_NUM AND SCR.CR_NIVEL = (SELECT tOP 1 CR_NIVEL FROM SCR010 SCRA WHERE SCRA.CR_NUM = SC7.C7_NUM AND SCRA.D_E_L_E_T_ <> '*' ORDER BY CR_NIVEL DESC) AND SCR.D_E_L_E_T_ <> '*') AS APROV, " + STR_PULA
		cQuery += "  CASE WHEN C7_RESIDUO = 'S' THEN 'Eliminado sem NF' ELSE 'Liberado' END  AS STATUS_APROV, " + STR_PULA
		cQuery += " (SELECT TOP 1 CR_DATALIB FROM SCR010 SCR WHERE SCR.CR_NUM = SC7.C7_NUM AND SCR.CR_NIVEL = (SELECT tOP 1 CR_NIVEL FROM SCR010 SCRA WHERE SCRA.CR_NUM = SC7.C7_NUM AND SCRA.D_E_L_E_T_ <> '*' ORDER BY CR_NIVEL DESC) AND SCR.D_E_L_E_T_ <> '*') AS DT_APROV, " + STR_PULA
		cQuery += " ISNULL((SELECT top 1 CASE WHEN AC9_CODOBJ = NULL then 'Sem Anexo' Else 'Com Anexo' END FROM AC9010 AC9 WHERE AC9.AC9_FILENT = SC7.C7_FILIAL AND AC9_ENTIDA = 'SC7' AND SUBSTRING(AC9_CODENT,1,8) = SC7.C7_FILIAL+SC7.C7_NUM AND AC9.D_E_L_E_T_ <> '*') ,'Sem Anexo ') AS ANEXO, " + STR_PULA
		//cQuery += " (SELECT top 1 CONVERT(VARCHAR,DATEADD(DAY,((ASCII(SUBSTRING(AC9_USERGI,12,1)) - 50) * 100 + (ASCII(SUBSTRING(AC9_USERGI,16,1)) - 50)),'19960101'),112) FROM AC9010 AC9 WHERE AC9.AC9_FILENT = SC7.C7_FILIAL AND AC9_ENTIDA = 'SC7' AND SUBSTRING(AC9_CODENT,1,8) = SC7.C7_FILIAL+SC7.C7_NUM AND AC9.D_E_L_E_T_ <> '*') AS DATACH " + STR_PULA
		cQuery += " (SELECT MAX(AC9.R_E_C_N_O_) FROM AC9010 AC9 WHERE AC9.AC9_FILENT = SC7.C7_FILIAL AND AC9_ENTIDA = 'SC7' AND SUBSTRING(AC9_CODENT,1,8) = SC7.C7_FILIAL+SC7.C7_NUM AND AC9.D_E_L_E_T_ <> '*') AS DATACH " + STR_PULA

		//Thabata 23/05/23 -  usuario de inclus?o
		cQuery += " ,D1_DOC, D1_SERIE, D1_QUANT, D1_PEDIDO, D1_ITEMPC, F1_USERLGA,F1_USERLGI, SF1.R_E_C_N_O_ AS RECNO " + STR_PULA

		cQuery += "  FROM SC7010 SC7 " + STR_PULA
		cQuery += "  INNER JOIN SA2010 SA2 " + STR_PULA
		cQuery += "  	ON SA2.A2_COD = SC7.C7_FORNECE AND SA2.A2_LOJA = SC7.C7_LOJA AND SA2.D_E_L_E_T_ <> '*' " + STR_PULA

		//Thabata 23/05/23 -  usuario de inclus?o
		cQuery += " LEFT JOIN SD1010 SD1 " + STR_PULA
		cQuery += " ON SD1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery += " AND SD1.D1_FILIAL = SC7.C7_FILIAL " + STR_PULA
		cQuery += " AND SD1.D1_PEDIDO = SC7.C7_NUM " + STR_PULA
		cQuery += " AND SD1.D1_ITEMPC = SC7.C7_ITEM " + STR_PULA
		cQuery += " AND SD1.D1_FORNECE = SC7.C7_FORNECE AND SD1.D1_LOJA = SC7.C7_LOJA " + STR_PULA
		cQuery += " AND SD1.D1_COD = SC7.C7_PRODUTO " + STR_PULA

		cQuery += " LEFT JOIN SC1010 SC1  " + STR_PULA
		cQuery += " ON SC1.D_E_L_E_T_ <> '*'  " + STR_PULA
		cQuery += " AND SC1.C1_FILIAL = SC7.C7_FILIAL  " + STR_PULA
		cQuery += " AND SC1.C1_NUM = SC7.C7_NUMSC  " + STR_PULA
		cQuery += " AND SC1.C1_ITEM = SC7.C7_ITEMSC  " + STR_PULA

		cQuery += " LEFT JOIN SF1010 SF1 " + STR_PULA
		cQuery += " ON SF1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery += " AND SF1.F1_FILIAL = SD1.D1_FILIAL " + STR_PULA
		cQuery += " AND SF1.F1_FORNECE = SD1.D1_FORNECE AND SF1.F1_LOJA = SD1.D1_LOJA " + STR_PULA
		cQuery += " AND SF1.F1_DOC = SD1.D1_DOC " + STR_PULA
		cQuery += " AND SF1.F1_SERIE = SD1.D1_SERIE " + STR_PULA


		cQuery += "  WHERE " + STR_PULA
		cQuery += "  SC7.C7_CONAPRO in ('L','') " + STR_PULA
		cQuery += "  AND SC7.C7_FILIAL BETWEEN '  ' AND 'ZZ' " + STR_PULA
		cQuery += "  AND SC7.C7_NUM BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' " + STR_PULA
		cQuery += "  AND SC7.C7_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' " + STR_PULA
		cQuery += "  AND SC7.C7_FORNECE BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' " + STR_PULA
		cQuery += "  AND SC7.C7_LOJA BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' " + STR_PULA
		cQuery += "  AND SC7.C7_RESIDUO IN (' ','S') " + STR_PULA
		cQuery += "  AND SC7.C7_ENCER in (' ','E') " + STR_PULA
		cQuery += "  AND SC7.C7_QUJE = 0 " + STR_PULA

		If !Empty(cClassC)//__CUSERID $ cCompP
			cQuery += "  AND SC7.C7_XCODCLA NOT IN "+cClasses+" " + STR_PULA
		EndIf

		if !Empty(cUserLib) .and. ((__CUSERID <> "000000") .or. !(__CUSERID $ cUserslb))
			cQuery += "  AND SC7.C7_XUSERO IN "+cUSRVSBC+"  " + STR_PULA
		EndIf

		cQuery += "  AND SC7.D_E_L_E_T_ <> '*' " + STR_PULA

	EndIf

	If MV_PAR09 == 1

		cQuery += "  UNION ALL " + STR_PULA

	EndIf

	If MV_PAR09 == 1 .or. MV_PAR09 == 4

		cQuery += "  SELECT " + STR_PULA
		cQuery += "  C7_FILIAL, " + STR_PULA
		cQuery += "  C7_ITEM, " + STR_PULA
		cQuery += "  C7_NUM, " + STR_PULA
		cQuery += "  C7_EMISSAO, " + STR_PULA
		cQuery += "  C7_FORNECE+' - '+A2_NOME AS FORNECE, " + STR_PULA
		cQuery += "  C7_PRODUTO, " + STR_PULA
		cQuery += "  C7_DESCRI, " + STR_PULA
		cQuery += "  C7_XCODCLA, " + STR_PULA
		cQuery += "  C7_XCLASSE, " + STR_PULA
		cQuery += "  C7_CC AS CCUSTO, " + STR_PULA
		cQuery += "  C7_XCDESCR DESCRCC, " + STR_PULA
		cQuery += "  C7_ITEMCTA, " + STR_PULA
		cQuery += "  C7_XDESIC, " + STR_PULA
		cQuery += "  C7_XCCRATE CCRATEIO," + CRLF
		cQuery += "  C7_PRECO, " + STR_PULA
		cQuery += "  C7_QUANT, " + STR_PULA
		cQuery += "  C7_TOTAL, " + STR_PULA
		cQuery += "  C7_QUJE,  " + STR_PULA
		cQuery += "  C7_OBS, " + STR_PULA
		cQuery += "  C7_XUSERO, " + STR_PULA
		cQuery += "  C7_XSCUNIC, " + STR_PULA
		cQuery += "  C1_XSCUNIC, " + STR_PULA
		cQuery += "  C7_XEMAIL, " + STR_PULA
		cQuery += "  C7_XTEL, " + STR_PULA
		cQuery += "  C7_XVENC01, " + STR_PULA
		cQuery += "  C7_XVENC02, " + STR_PULA
		cQuery += "  C7_XVENC03, " + STR_PULA
		cQuery += "  C7_DATPRF, " + STR_PULA
		cQuery += " CASE WHEN F1_XDTINCL = '' THEN D1_DTDIGIT ELSE F1_XDTINCL END AS DTDIGIT," + STR_PULA
		cQuery += "  (SELECT TOP 1 CR_APROV FROM SCR010 SCR WHERE SCR.CR_NUM = SC7.C7_NUM AND SCR.CR_NIVEL = (SELECT tOP 1 CR_NIVEL FROM SCR010 SCRA WHERE SCRA.CR_NUM = SC7.C7_NUM AND SCRA.D_E_L_E_T_ <> '*' ORDER BY CR_NIVEL DESC) AND SCR.D_E_L_E_T_ <> '*') AS APROV, " + STR_PULA
		cQuery += "  CASE WHEN C7_RESIDUO = 'S' THEN 'Eliminado Resíduo' ELSE 'Finalizado' END  AS STATUS_APROV, " + STR_PULA
		cQuery += "  (SELECT TOP 1 CR_DATALIB FROM SCR010 SCR WHERE SCR.CR_NUM = SC7.C7_NUM AND SCR.CR_NIVEL = (SELECT tOP 1 CR_NIVEL FROM SCR010 SCRA WHERE SCRA.CR_NUM = SC7.C7_NUM AND SCRA.D_E_L_E_T_ <> '*' ORDER BY CR_NIVEL DESC) AND SCR.D_E_L_E_T_ <> '*') AS DT_APROV, " + STR_PULA
		cQuery += "  ISNULL((SELECT top 1 CASE WHEN AC9_CODOBJ = NULL then 'Sem Anexo' Else 'Com Anexo' END FROM AC9010 AC9 WHERE AC9.AC9_FILENT = SC7.C7_FILIAL AND AC9_ENTIDA = 'SC7' AND SUBSTRING(AC9_CODENT,1,8) = SC7.C7_FILIAL+SC7.C7_NUM AND AC9.D_E_L_E_T_ <> '*') ,'Sem Anexo ') AS ANEXO, " + STR_PULA
		//cQuery += "  (SELECT top 1 CONVERT(VARCHAR,DATEADD(DAY,((ASCII(SUBSTRING(AC9_USERGI,12,1)) - 50) * 100 + (ASCII(SUBSTRING(AC9_USERGI,16,1)) - 50)),'19960101'),112) FROM AC9010 AC9 WHERE AC9.AC9_FILENT = SC7.C7_FILIAL AND AC9_ENTIDA = 'SC7' AND SUBSTRING(AC9_CODENT,1,8) = SC7.C7_FILIAL+SC7.C7_NUM AND AC9.D_E_L_E_T_ <> '*') AS DATACH " + STR_PULA
		cQuery += " (SELECT MAX(AC9.R_E_C_N_O_) FROM AC9010 AC9 WHERE AC9.AC9_FILENT = SC7.C7_FILIAL AND AC9_ENTIDA = 'SC7' AND SUBSTRING(AC9_CODENT,1,8) = SC7.C7_FILIAL+SC7.C7_NUM AND AC9.D_E_L_E_T_ <> '*') AS DATACH " + STR_PULA

		//Thabata 23/05/23 -  usuario de inclus?o
		cQuery += " ,D1_DOC, D1_SERIE, D1_QUANT, D1_PEDIDO, D1_ITEMPC,F1_USERLGA, F1_USERLGI, SF1.R_E_C_N_O_ AS RECNO " + STR_PULA

		cQuery += "  FROM SC7010 SC7 " + STR_PULA
		cQuery += "  INNER JOIN SA2010 SA2 " + STR_PULA
		cQuery += "  	ON SA2.A2_COD = SC7.C7_FORNECE AND SA2.A2_LOJA = SC7.C7_LOJA AND SA2.D_E_L_E_T_ <> '*' " + STR_PULA
		//cQuery += "  LEFT JOIN SD1010 SD1 " + STR_PULA
		//cQuery += "  ON SD1.D1_FILIAL = SC7.C7_FILIAL AND SD1.D1_PEDIDO = SC7.C7_NUM AND SD1.D1_ITEMPC = SC7.C7_ITEM AND SD1.D_E_L_E_T_ <> '*' " + STR_PULA

		//Thabata 23/05/23 -  usuario de inclus?o
		cQuery += " LEFT JOIN SD1010 SD1 " + STR_PULA
		cQuery += " ON SD1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery += " AND SD1.D1_FILIAL = SC7.C7_FILIAL " + STR_PULA
		cQuery += " AND SD1.D1_PEDIDO = SC7.C7_NUM " + STR_PULA
		cQuery += " AND SD1.D1_ITEMPC = SC7.C7_ITEM " + STR_PULA
		cQuery += " AND SD1.D1_FORNECE = SC7.C7_FORNECE AND SD1.D1_LOJA = SC7.C7_LOJA " + STR_PULA
		cQuery += " AND SD1.D1_COD = SC7.C7_PRODUTO " + STR_PULA

		cQuery += " LEFT JOIN SC1010 SC1  " + STR_PULA
		cQuery += " ON SC1.D_E_L_E_T_ <> '*'  " + STR_PULA
		cQuery += " AND SC1.C1_FILIAL = SC7.C7_FILIAL  " + STR_PULA
		cQuery += " AND SC1.C1_NUM = SC7.C7_NUMSC  " + STR_PULA
		cQuery += " AND SC1.C1_ITEM = SC7.C7_ITEMSC  " + STR_PULA

		cQuery += " LEFT JOIN SF1010 SF1 " + STR_PULA
		cQuery += " ON SF1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery += " AND SF1.F1_FILIAL = SD1.D1_FILIAL " + STR_PULA
		cQuery += " AND SF1.F1_FORNECE = SD1.D1_FORNECE AND SF1.F1_LOJA = SD1.D1_LOJA " + STR_PULA
		cQuery += " AND SF1.F1_DOC = SD1.D1_DOC " + STR_PULA
		cQuery += " AND SF1.F1_SERIE = SD1.D1_SERIE " + STR_PULA


		cQuery += "  WHERE " + STR_PULA
		cQuery += "  SC7.C7_CONAPRO in ('L','') " + STR_PULA
		cQuery += "  AND SC7.C7_FILIAL BETWEEN '  ' AND 'ZZ' " + STR_PULA
		cQuery += "  AND SC7.C7_NUM BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' " + STR_PULA
		cQuery += "  AND SC7.C7_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' " + STR_PULA
		cQuery += "  AND SC7.C7_FORNECE BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' " + STR_PULA
		cQuery += "  AND SC7.C7_LOJA BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' " + STR_PULA
		cQuery += "  AND SC7.C7_RESIDUO IN (' ','S') " + STR_PULA
		cQuery += "  AND SC7.C7_QUJE >= C7_QUANT " + STR_PULA

		If !Empty(cClassC)//__CUSERID $ cCompP
			cQuery += "  AND SC7.C7_XCODCLA NOT IN "+cClasses+" " + STR_PULA
		EndIf

		if !Empty(cUserLib) .and. ((__CUSERID <> "000000") .or. !(__CUSERID $ cUserslb))
			cQuery += "  AND SC7.C7_XUSERO IN "+cUSRVSBC+"  " + STR_PULA
		EndIf

		cQuery += "  AND SC7.D_E_L_E_T_ <> '*' " + STR_PULA

	EndIf

	If MV_PAR09 == 1

		cQuery += "  UNION ALL " + STR_PULA

	EndIf

	If MV_PAR09 == 1 .or. MV_PAR09 == 5

		cQuery += "  SELECT " + STR_PULA
		cQuery += "  C7_FILIAL, " + STR_PULA
		cQuery += "  C7_ITEM, " + STR_PULA
		cQuery += "  C7_NUM, " + STR_PULA
		cQuery += "  C7_EMISSAO, " + STR_PULA
		cQuery += "  C7_FORNECE+' - '+A2_NOME AS FORNECE, " + STR_PULA
		cQuery += "  C7_PRODUTO, " + STR_PULA
		cQuery += "  C7_DESCRI, " + STR_PULA
		cQuery += "  C7_XCODCLA, " + STR_PULA
		cQuery += "  C7_XCLASSE, " + STR_PULA
		cQuery += "  C7_CC AS CCUSTO, " + STR_PULA
		cQuery += "  C7_XCDESCR DESCRCC, " + STR_PULA
		cQuery += "  C7_ITEMCTA, " + STR_PULA
		cQuery += "  C7_XDESIC, " + STR_PULA
		cQuery += "  C7_XCCRATE CCRATEIO," + CRLF
		cQuery += "  C7_PRECO, " + STR_PULA
		cQuery += "  C7_QUANT, " + STR_PULA
		cQuery += "  C7_TOTAL, " + STR_PULA
		cQuery += "  C7_QUJE,  "+ STR_PULA
		cQuery += "  C7_OBS, " + STR_PULA
		cQuery += "  C7_XUSERO, " + STR_PULA
		cQuery += "  C7_XSCUNIC, " + STR_PULA
		cQuery += "  C1_XSCUNIC, " + STR_PULA
		cQuery += "  C7_XEMAIL, " + STR_PULA
		cQuery += "  C7_XTEL, " + STR_PULA
		cQuery += "  C7_XVENC01, " + STR_PULA
		cQuery += "  C7_XVENC02, " + STR_PULA
		cQuery += "  C7_XVENC03, " + STR_PULA
		cQuery += "  C7_DATPRF, " + STR_PULA
		cQuery += " CASE WHEN F1_XDTINCL = '' THEN D1_DTDIGIT ELSE F1_XDTINCL END AS DTDIGIT," + STR_PULA
		cQuery += " (SELECT TOP 1 CR_APROV FROM SCR010 SCR WHERE SCR.CR_NUM = SC7.C7_NUM AND SCR.CR_NIVEL = (SELECT tOP 1 CR_NIVEL FROM SCR010 SCRA WHERE SCRA.CR_NUM = SC7.C7_NUM AND SCRA.D_E_L_E_T_ <> '*' ORDER BY CR_NIVEL DESC) AND SCR.D_E_L_E_T_ <> '*') AS APROV, " + STR_PULA
		cQuery += "  CASE WHEN C7_RESIDUO = 'S' THEN 'Eliminado Residuo' ELSE 'Parcial' END  AS STATUS_APROV, " + STR_PULA
		cQuery += " (SELECT TOP 1 CR_DATALIB FROM SCR010 SCR WHERE SCR.CR_NUM = SC7.C7_NUM AND SCR.CR_NIVEL = (SELECT tOP 1 CR_NIVEL FROM SCR010 SCRA WHERE SCRA.CR_NUM = SC7.C7_NUM AND SCRA.D_E_L_E_T_ <> '*' ORDER BY CR_NIVEL DESC) AND SCR.D_E_L_E_T_ <> '*') AS DT_APROV, " + STR_PULA
		cQuery += " ISNULL((SELECT top 1 CASE WHEN AC9_CODOBJ = NULL then 'Sem Anexo' Else 'Com Anexo' END FROM AC9010 AC9 WHERE AC9.AC9_FILENT = SC7.C7_FILIAL AND AC9_ENTIDA = 'SC7' AND SUBSTRING(AC9_CODENT,1,8) = SC7.C7_FILIAL+SC7.C7_NUM AND AC9.D_E_L_E_T_ <> '*') ,'Sem Anexo ') AS ANEXO, " + STR_PULA
		//cQuery += " (SELECT top 1 CONVERT(VARCHAR,DATEADD(DAY,((ASCII(SUBSTRING(AC9_USERGI,12,1)) - 50) * 100 + (ASCII(SUBSTRING(AC9_USERGI,16,1)) - 50)),'19960101'),112) FROM AC9010 AC9 WHERE AC9.AC9_FILENT = SC7.C7_FILIAL AND AC9_ENTIDA = 'SC7' AND SUBSTRING(AC9_CODENT,1,8) = SC7.C7_FILIAL+SC7.C7_NUM AND AC9.D_E_L_E_T_ <> '*') AS DATACH " + STR_PULA
		cQuery += " (SELECT MAX(AC9.R_E_C_N_O_) FROM AC9010 AC9 WHERE AC9.AC9_FILENT = SC7.C7_FILIAL AND AC9_ENTIDA = 'SC7' AND SUBSTRING(AC9_CODENT,1,8) = SC7.C7_FILIAL+SC7.C7_NUM AND AC9.D_E_L_E_T_ <> '*') AS DATACH " + STR_PULA

		//Thabata 23/05/23 - usuario de inclus?o
		cQuery += " ,D1_DOC, D1_SERIE, D1_QUANT, D1_PEDIDO, D1_ITEMPC, F1_USERLGA, F1_USERLGI , SF1.R_E_C_N_O_ AS RECNO " + STR_PULA

		cQuery += "  FROM SC7010 SC7 " + STR_PULA
		cQuery += "  INNER JOIN SA2010 SA2 " + STR_PULA
		cQuery += "  	ON SA2.A2_COD = SC7.C7_FORNECE AND SA2.A2_LOJA = SC7.C7_LOJA AND SA2.D_E_L_E_T_ <> '*' " + STR_PULA

		//Thabata 23/05/23 - usuario de inclus?o
		cQuery += " LEFT JOIN SD1010 SD1 " + STR_PULA
		cQuery += " ON SD1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery += " AND SD1.D1_FILIAL = SC7.C7_FILIAL " + STR_PULA
		cQuery += " AND SD1.D1_PEDIDO = SC7.C7_NUM " + STR_PULA
		cQuery += " AND SD1.D1_ITEMPC = SC7.C7_ITEM " + STR_PULA
		cQuery += " AND SD1.D1_FORNECE = SC7.C7_FORNECE AND SD1.D1_LOJA = SC7.C7_LOJA " + STR_PULA
		cQuery += " AND SD1.D1_COD = SC7.C7_PRODUTO " + STR_PULA

		cQuery += " LEFT JOIN SF1010 SF1 " + STR_PULA
		cQuery += " ON SF1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery += " AND SF1.F1_FILIAL = SD1.D1_FILIAL " + STR_PULA
		cQuery += " AND SF1.F1_FORNECE = SD1.D1_FORNECE AND SF1.F1_LOJA = SD1.D1_LOJA " + STR_PULA
		cQuery += " AND SF1.F1_DOC = SD1.D1_DOC " + STR_PULA
		cQuery += " AND SF1.F1_SERIE = SD1.D1_SERIE " + STR_PULA

		cQuery += " LEFT JOIN SC1010 SC1  " + STR_PULA
		cQuery += " ON SC1.D_E_L_E_T_ <> '*'  " + STR_PULA
		cQuery += " AND SC1.C1_FILIAL = SC7.C7_FILIAL  " + STR_PULA
		cQuery += " AND SC1.C1_NUM = SC7.C7_NUMSC  " + STR_PULA
		cQuery += " AND SC1.C1_ITEM = SC7.C7_ITEMSC  " + STR_PULA


		cQuery += "  WHERE " + STR_PULA
		cQuery += "  SC7.C7_CONAPRO in ('L','') " + STR_PULA
		cQuery += "  AND SC7.C7_FILIAL BETWEEN '  ' AND 'ZZ' " + STR_PULA
		cQuery += "  AND SC7.C7_NUM BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' " + STR_PULA
		cQuery += "  AND SC7.C7_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' " + STR_PULA
		cQuery += "  AND SC7.C7_FORNECE BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' " + STR_PULA
		cQuery += "  AND SC7.C7_LOJA BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' " + STR_PULA
		cQuery += "  AND SC7.C7_RESIDUO IN (' ','S') " + STR_PULA
		cQuery += "  AND SC7.C7_QUJE < C7_QUANT " + STR_PULA
		cQuery += "  AND SC7.C7_QUJE > 0 " + STR_PULA

		If !Empty(cClassC)//__CUSERID $ cCompP
			cQuery += "  AND SC7.C7_XCODCLA NOT IN "+cClasses+" " + STR_PULA
		EndIf

		if !Empty(cUserLib) .and. ((__CUSERID <> "000000") .or. !(__CUSERID $ cUserslb))
			cQuery += "  AND SC7.C7_XUSERO IN "+cUSRVSBC+"  " + STR_PULA
		EndIf

		cQuery += "  AND SC7.D_E_L_E_T_ <> '*' " + STR_PULA

	EndIf


	TCQuery cQuery New Alias "QRYSCR"

	if QRYSCR->(eof())
		MsgAlert("Nenhum registro com os parametros solicitados!!!")
		Return
	EndIf

	//Criando o objeto que ira gerar o conteúdo do Excel
	// oFWMsExcel := FWMsExcelEx():New()

	//Aba 01 - Produtos
	oExcel:AddworkSheet("Pedido de Compras - Em Aprovacao")
	//Criando a Tabela
	//Numero"," Cod. Produto"," Produto"," Quantidade"," Cod. Operação", " Operacao", " Departamento", "Centro de Custo";

	oExcel:AddTable("Pedido de Compras", "Pedidos Bloqueados")
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Filial",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Item",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Numero",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Data da Compra",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Data da Digitacao",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Usuario que incluiu a NF",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Fornecedor",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Cod. Produto",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Produto",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Classe",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Centro Custo",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Item Contábil",1)
	///oExcel:SetTitleHAlign(1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Preco",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Qtd Compra",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Entregue",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Saldo",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Vlr Total",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Data Entrega",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Observacao",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Usuario",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","E-mail",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Telefone",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Aprovador",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Status",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Dt. Aprov",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Anexo",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Data Anexo",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Vencimento 1",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Vencimento 2",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Vencimento 3",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","SC UNIC",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","NF",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Serie",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Qtd NF",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Aprovador 1",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Status 1",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Dt. Aprov 1",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Aprovador 2",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Status 2",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Dt. Aprov 2",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Aprovador 3",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Status 3",1)
	oExcel:AddColumn("Pedido de Compras","Pedidos Bloqueados","Dt. Aprov 3",1)


	oExcel:SetCelBold(.T.)
	oExcel:SetCelFont('Arial')
	oExcel:SetCelItalic(.T.)
	oExcel:SetCelUnderLine(.T.)
	oExcel:SetCelSizeFont(10)

	//Conta quantos registros existem, e seta no tamanho da régua
	Count To nTotal
	SetRegua(nTotal)

	QRYSCR->(DbGoTop())

	//Criando as Linhas... Enquanto não for fim da query
	While !(QRYSCR->(EoF()))

		if Empty(QRYSCR->CCUSTO)
			_cCCusto := TRIM(QRYSCR->CCRATEIO)
			_cCCDesc := TRIM(POSICIONE("CTT",1,XFILIAL("CTT")+_cCCusto,"CTT_DESC01"))
		else
			_cCCusto := TRIM(QRYSCR->CCUSTO)
			_cCCDesc := TRIM(QRYSCR->DESCRCC)
		EndIf

		_cItemCta:=''
		if !Empty(QRYSCR->C7_ITEMCTA)
			_cItemCta:=QRYSCR->C7_ITEMCTA+' - '
			_cItemCta:=_cItemCta+TRIM(POSICIONE("CTD",1,XFILIAL("CTD")+QRYSCR->C7_ITEMCTA,"CTD_DESC01"))
		Endif


		///_cNomeApv := Alltrim(QRYSCR->APROV) + '-' + TRIM(POSICIONE("SAK",1,XFILIAL("SAK")+QRYSCR->APROV,"AK_NOME"))
		_cNomeApv := Alltrim(QRYSCR->APROV) + '-' + TRIM(POSICIONE("SAK",1,QRYSCR->C7_FILIAL+QRYSCR->APROV,"AK_NOME"))


		nRecnoSF1 := QRYSCR->RECNO
		SF1->( dbGoTo( nRecnoSF1 ) )

		nRecnoAC9 := QRYSCR->DATACH
		AC9->( dbGoTo( nRecnoAC9 ) )


		/////  Tratamento da Data de Gravação AC9_USERGI

		wDx:=''

		if alltrim(QRYSCR->ANEXO)='Com Anexo'
			if FWLeUserlg("AC9_USERGI",2)=''
				wDx:=STOD(QRYSCR->C7_EMISSAO)
			else
				wDx:=FWLeUserlg("AC9_USERGI",2)
				if substr(wDx,7,4)<='2000'
					wDx:=STOD(QRYSCR->C7_EMISSAO)
				Endif
			Endif
		Endif


		//////////////////////////////////////////

		wSaldo:=iif(QRYSCR->C7_QUANT>QRYSCR->C7_QUJE,QRYSCR->C7_QUANT-QRYSCR->C7_QUJE,0)


		wStatus:=Alltrim(QRYSCR->STATUS_APROV)

		//if  wStatus='Liberado'
		//    if wSaldo>0.00 .and. QRYSCR->C7_QUJE>0.00
		//       wStatus:='Parcial'
		//	endif
		//endif

		///////////////////////////////////////////////

		ww:=u_StatusSCR(QRYSCR->C7_FILIAL,QRYSCR->C7_NUM, QRYSCR->C7_ITEM)

		oExcel:AddRow("Pedido de Compras","Pedidos Bloqueados",{;
			QRYSCR->C7_FILIAL,;
			QRYSCR->C7_ITEM,;
			QRYSCR->C7_NUM,;
			STOD(QRYSCR->C7_EMISSAO),;
			STOD(QRYSCR->DTDIGIT),;
			IIF(FWLeUserlg("F1_USERLGA")=="",FWLeUserlg("F1_USERLGI"),FWLeUserlg("F1_USERLGA")),; /////IIF(MV_PAR09=4, FWLeUserlg("F1_USERLGA"), FWLeUserlg("F1_USERLGI")),;
			QRYSCR->FORNECE,;
			QRYSCR->C7_PRODUTO,;
			QRYSCR->C7_DESCRI,;
			QRYSCR->C7_XCODCLA + ' - ' + QRYSCR->C7_XCLASSE,;
			_cCCusto + ' - ' + _cCCDesc,;
			_cItemCta,;
			QRYSCR->C7_PRECO,;
			QRYSCR->C7_QUANT,;
			QRYSCR->C7_QUJE,;
			wSaldo,;
			QRYSCR->C7_TOTAL,;
			STOD(QRYSCR->C7_DATPRF),;
			QRYSCR->C7_OBS,;
			UsrRetName(QRYSCR->C7_XUSERO),;
			QRYSCR->C7_XEMAIL,;
			QRYSCR->C7_XTEL,;
			_cNomeApv,;
			wStatus,;
			STOD(QRYSCR->DT_APROV),;
			QRYSCR->ANEXO,;
			wDx,;   //iif(FWLeUserlg("AC9_USERGI",2),;
			STOD(QRYSCR->C7_XVENC01),;
			STOD(QRYSCR->C7_XVENC02),;
			STOD(QRYSCR->C7_XVENC03),;
			IIF(EMPTY(QRYSCR->C7_XSCUNIC),QRYSCR->C1_XSCUNIC,QRYSCR->C7_XSCUNIC),;
			QRYSCR->D1_DOC,;
			QRYSCR->D1_SERIE,;
			QRYSCR->D1_QUANT,;
			iif(len(ww)>=1,ww[1,1] ,''),;
			iif(len(ww)>=1,ww[1,2] ,''),;
			iif(len(ww)>=1,ww[1,3] ,''),;
			iif(len(ww)>=2,ww[2,1] ,''),;
			iif(len(ww)>=2,ww[2,2] ,''),;
			iif(len(ww)>=2,ww[2,3] ,''),;
			iif(len(ww)>=3,ww[3,1] ,''),;
			iif(len(ww)>=3,ww[3,2] ,''),;
			iif(len(ww)>=3,ww[3,3] ,'');
			})


		///iif(len(ww)>=2,alltrim(ww[2,1])+space(100- len(alltrim(ww[2,1])))+'.' ,''),;

		//Incrementa a mensagem na regua
		nAtual++
		IncRegua()

		//Pulando Registro
		QRYSCR->(DbSkip())
	EndDo

	//Ativando o arquivo e gerando o xml
	oExcel:Activate()
	oExcel:GetXMLFile(cArquivo)

	//Abrindo o excel e abrindo o arquivo xml
	oExcel := MsExcel():New()             //Abre uma nova conexão com Excel
	oExcel:WorkBooks:Open(cArquivo)     //Abre uma planilha
	oExcel:SetVisible(.T.)                 //Visualiza a planilha
	oExcel:Destroy()                        //Encerra o processo do gerenciador de tarefas

	QRYSCR->(DbCloseArea())
	RestArea(aArea)

Return



User Function StatusSCR(wFilial,wPedido, wItem)
	Local wQry   :=' '
	Local QRY1   :=' '
	Local wRet   :={}
	Local wSt    :=''
	Local wNome  :=''

	wQry=  " SELECT CR_NIVEL,  C7_ITEM , CR_NUM,   CR_APROV , CR_USER, CR_STATUS ,CR_DATALIB ,C7_RESIDUO , "
	wQry+= " CR_FILIAL, C7_CONAPRO, C7_QUJE , C7_QUANT   FROM SC7010 SC7  "
	wQry+="  INNER JOIN  SCR010 SCR ON CR_FILIAL = C7_FILIAL  AND  CR_NUM=C7_NUM AND  SCR.D_E_L_E_T_ <> '*' "
//wQry+="  LEFT JOIN SD1010 SD1 ON   SD1.D1_FILIAL = SC7.C7_FILIAL  AND SD1.D1_PEDIDO = SC7.C7_NUM AND "
//wQry+="  SD1.D1_ITEMPC = SC7.C7_ITEM AND SD1.D1_FORNECE = SC7.C7_FORNECE AND SD1.D1_LOJA = SC7.C7_LOJA  AND "
//wQry+="  SD1.D1_COD = SC7.C7_PRODUTO AND  SD1.D_E_L_E_T_ <> '*' "
	wQry+="  WHERE SC7.C7_FILIAL = '" + wFilial + "'  AND  SC7.C7_NUM ='" +wPedido+ "'  AND SC7.C7_ITEM ='" +wItem+ "' AND  SC7.D_E_L_E_T_ <> '*' "
	wQry+="  GROUP  BY  CR_NIVEL,C7_ITEM,CR_NUM,CR_APROV,CR_USER,CR_STATUS,CR_DATALIB,C7_RESIDUO,CR_FILIAL,C7_CONAPRO, C7_QUJE , C7_QUANT "
	wQry+="  ORDER  BY  CR_NIVEL,C7_ITEM,CR_NUM,CR_APROV,CR_USER,CR_STATUS,CR_DATALIB,C7_RESIDUO,CR_FILIAL,C7_CONAPRO, C7_QUJE , C7_QUANT   DESC "



	if select("QRY1") > 0
		QRY1->(Dbclosearea())
	Endif

	TCQuery wQry New Alias "QRY1"

	QRY1->(DbGoTop())

	While !(QRY1->(EoF()))

		wSt:=''

		IF QRY1->CR_STATUS  = '03'
			wSt:='Liberado'
		Endif


		IF QRY1->CR_STATUS  $ '020406'
			wSt:='Aguardando Aprovacao'
		else
			IF QRY1->CR_STATUS  = '03'	 .and.  QRY1->C7_QUJE =0
				wSt:='Liberado'
			Endif

			if  QRY1->C7_RESIDUO = 'S'
				if  QRY1->C7_QUJE =0
					wSt:='Eliminado sem NF'
				else
					wSt:='Eliminado com NF '
				Endif
			else
				if QRY1->C7_QUJE > 0
					wSt:='Finalizado'
					if QRY1->C7_QUJE < QRY1->C7_QUANT
						wSt:='Parcial'
					Endif
				Endif
			Endif

			if empty(wst) .and.  QRY1->CR_STATUS  = '01' .and. QRY1->C7_QUJE < QRY1->C7_QUANT
				wSt:='Pendente em níveis anteriores'
			EndIf

		Endif

		wNome:= Alltrim(QRY1->CR_APROV) + '-' + TRIM(POSICIONE("SAK",1,QRY1->CR_FILIAL+QRY1->CR_APROV,"AK_NOME"))

		aadd(wRet,{ wNome, wSt, stod(QRY1->CR_DATALIB) })

		QRY1->(DBSKIP())

	Enddo

Return wRet
