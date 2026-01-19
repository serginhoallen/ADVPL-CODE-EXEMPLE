//Bibliotecas
#Include "Protheus.ch"
#Include "TopConn.ch"

//Constantes
#Define STR_PULA    Chr(13)+Chr(10)

/*/{Protheus.doc} CFCTBR01
Função que cria Relatorio contabil por centro de custo e item contabil
@author Henrique Martins - HDThink
@since 15/04/2024
@version 1.0
    @example
    u_CFCTBR01()
/*/

User Function CFCTBR01()

	FWMsgRun(, {|| CCTBR01A() },"Aguarde","Extraindo Relatório...")

Return

Static Function CCTBR01A()
	Local aArea        := GetArea()
	Local cQryCol        := ""
	Local cQryCta        := ""
	Local cQryCt2        := ""
	Local cQuery2        := ""
	Local nAux            := 0
	Local cQryColA        := ""
	Local cQryCtaA        := ""
	Local cQryCt2A        := ""
	Local cQuery2A        := ""
	Local nAux2           := 0
	Local oFWMsExcel
	Local oExcel
	Local cArquivo    := GetTempPath()+'CFCTBR01.xml'
	Local cWorkSheet    := "DIRETO"
	Local cWorkAba2     := "INDIRETO"
	Local cTable        := "Por Item Contábil"
	Local aColunas    := {}
	Local aLinhaAux    := {}
	Local aLinhaAux2    := {}
	Private cPerg	  := "CFCTBR01"

	dbSelectArea("SX1")

	If (pergunte(cPerg,.T.))

		cQryCol := " SELECT DISTINCT ZA4_CODOPE,ZA4_OPERAC " + STR_PULA
		cQryCol += " FROM " + RetSqlName("ZA4") + " ZA4 " + STR_PULA
		cQryCol += " WHERE ZA4.D_E_L_E_T_ <> '*' " + STR_PULA
		cQryCol += " ORDER BY ZA4_OPERAC " + STR_PULA

		Iif(Select("QRYZA4")>0,QRYZA4->(dbCloseArea()),Nil)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryCol),"QRYZA4",.F.,.T.)
		QRYZA4->(dbGoTop())

		//Compondo as colunas do relatório
		aAdd(aColunas, "Conta Contábil")
		aAdd(aColunas, "Descrição")
		While !QRYZA4->(EoF())
			aAdd(aColunas, QRYZA4->ZA4_OPERAC)
			QRYZA4->(DbSkip())
		EndDo
		QRYZA4->(DbCloseArea())

		//Montando a consulta de produtos
		cQryCta := " SELECT " + STR_PULA
		cQryCta += "     CT1_CONTA, " + STR_PULA
		cQryCta += "     CT1_DESC01 " + STR_PULA
		cQryCta += " FROM " + STR_PULA
		cQryCta += "     "+RetSQLName('CT1')+" CT1 " + STR_PULA
		cQryCta += " WHERE " + STR_PULA
		cQryCta += "     CT1_FILIAL = '"+FWxFilial('CT1')+"' " + STR_PULA
		cQryCta += "     AND CT1_CONTA BETWEEN '"+MV_PAR03+"'  AND '"+MV_PAR04+"' " + STR_PULA
		cQryCta += "     AND CT1.CT1_CLASSE = '2' " + STR_PULA
		cQryCta += "     AND CT1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQryCta += " ORDER BY " + STR_PULA
		cQryCta += "     CT1_CONTA " + STR_PULA

		Iif(Select("QRYCT1")>0,QRYCT1->(dbCloseArea()),Nil)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryCta),"QRYCT1",.F.,.T.)
		QRYCT1->(dbGoTop())

		//Criando o objeto que irá gerar o conteúdo do Excel
		oFWMsExcel := FWMSExcel():New()

		//Aba 01 - DIRETO
		oFWMsExcel:AddworkSheet(cWorkSheet) //Não utilizar número junto com sinal de menos. Ex.: 1-

		//Criando a Tabela
		oFWMsExcel:AddTable(cWorkSheet, cTable)

		//Criando Colunas
		For nAux := 1 To Len(aColunas)
			oFWMsExcel:AddColumn(cWorkSheet, cTable, aColunas[nAux], 3, 3)
		Next

		//Percorrendo os produtos
		While !QRYCT1->(EoF())
			//Criando a linha
			aLinhaAux := Array(Len(aColunas))
			aLinhaAux[1] := QRYCT1->CT1_CONTA
			aLinhaAux[2] := QRYCT1->CT1_DESC01
			For nAux := 3 To Len(aColunas)

				_cCCITEM := ""

				cQuery2 := " SELECT ZA4_CCITEM " + STR_PULA
				cQuery2 += " FROM " + RetSqlName("ZA4") + " ZA4 " + STR_PULA
				cQuery2 += " WHERE ZA4.D_E_L_E_T_ <> '*' AND ZA4.ZA4_OPERAC = '"+aColunas[nAux]+"' " + STR_PULA
				cQuery2 += " AND ZA4.ZA4_SITUAC = 'D' " + STR_PULA

				Iif(Select("QRYZA4A")>0,QRYZA4A->(dbCloseArea()),Nil)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery2),"QRYZA4A",.F.,.T.)
				QRYZA4A->(dbGoTop())

				While !(QRYZA4A->(EoF()))

					_cCCITEM += "'" + Alltrim(QRYZA4A->ZA4_CCITEM) + "',"

					QRYZA4A->(DbSkip())
				EndDo

				_cTiraVir := SUBSTR(_cCCITEM,1,Len(_cCCITEM)-1)

				_cCCITEM := _cTiraVir

				cQryCt2 := "SELECT " + STR_PULA
				cQryCt2 += "SUM(VALOR) AS VALOR " + STR_PULA
				cQryCt2 += "FROM ( " + STR_PULA
				cQryCt2 += "SELECT SUM(CT2_VALOR) AS VALOR " + STR_PULA
				cQryCt2 += "FROM CT2010 CT2 " + STR_PULA
				cQryCt2 += "WHERE CT2_DATA BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' " + STR_PULA
				cQryCt2 += "AND CT2_FILIAL BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' " + STR_PULA
				cQryCt2 += "AND CT2_DEBITO = '"+QRYCT1->CT1_CONTA+"' " + STR_PULA
				cQryCt2 += "AND TRIM(CT2_CCD)+TRIM(CT2_ITEMD) IN ("+_cCCITEM+") " + STR_PULA
				cQryCt2 += "AND CT2.D_E_L_E_T_ <> '*' " + STR_PULA

				cQryCt2 += "UNION ALL " + STR_PULA

				cQryCt2 += "SELECT SUM(CT2_VALOR)*-1 AS VALOR " + STR_PULA
				cQryCt2 += "FROM CT2010 CT2 " + STR_PULA
				cQryCt2 += "WHERE CT2_DATA BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' " + STR_PULA
				cQryCt2 += "AND CT2_FILIAL BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' " + STR_PULA
				cQryCt2 += "AND CT2_CREDIT = '"+QRYCT1->CT1_CONTA+"' " + STR_PULA
				cQryCt2 += "AND TRIM(CT2_CCC)+TRIM(CT2_ITEMC) IN ("+_cCCITEM+") " + STR_PULA
				cQryCt2 += "AND CT2.D_E_L_E_T_ <> '*' " + STR_PULA
				cQryCt2 += ") AS TAB2 " + STR_PULA

				Iif(Select("QRYCT2")>0,QRYCT2->(dbCloseArea()),Nil)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryCt2),"QRYCT2",.F.,.T.)
				QRYCT2->(dbGoTop())

				//Atribuindo o valor
				aLinhaAux[nAux] := QRYCT2->VALOR
				QRYCT2->(DbCloseArea())
			Next

			//Adiciona a linha no Excel
			oFWMsExcel:AddRow(cWorkSheet, cTable, aLinhaAux)

			QRYCT1->(DbSkip())
		EndDo

		// Aba 02 - INDIRETO -----------------------------------------//

		//Aba 01 - Teste
		oFWMsExcel:AddworkSheet(cWorkAba2) //Não utilizar número junto com sinal de menos. Ex.: 1-

		//Criando a Tabela
		oFWMsExcel:AddTable(cWorkAba2, cTable)

		//Criando Colunas
		For nAux2 := 1 To Len(aColunas)
			oFWMsExcel:AddColumn(cWorkAba2, cTable, aColunas[nAux2], 3, 3)
		Next

		QRYCT1->(dbGoTop())

		//Percorrendo os produtos
		While !QRYCT1->(EoF())
			//Criando a linha
			aLinhaAux2 := Array(Len(aColunas))
			aLinhaAux2[1] := QRYCT1->CT1_CONTA
			aLinhaAux2[2] := QRYCT1->CT1_DESC01
			For nAux2 := 3 To Len(aColunas)

				_cCCITEM := ""

				cQuery2 := " SELECT ZA4_CCITEM " + STR_PULA
				cQuery2 += " FROM " + RetSqlName("ZA4") + " ZA4 " + STR_PULA
				cQuery2 += " WHERE ZA4.D_E_L_E_T_ <> '*' AND ZA4.ZA4_OPERAC = '"+aColunas[nAux2]+"' " + STR_PULA
				cQuery2 += " AND ZA4.ZA4_SITUAC = 'I' " + STR_PULA

				Iif(Select("QRYZA4A")>0,QRYZA4A->(dbCloseArea()),Nil)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery2),"QRYZA4A",.F.,.T.)
				QRYZA4A->(dbGoTop())

				While !(QRYZA4A->(EoF()))

					_cCCITEM += "'" + Alltrim(QRYZA4A->ZA4_CCITEM) + "',"

					QRYZA4A->(DbSkip())
				EndDo

				_cTiraVir := SUBSTR(_cCCITEM,1,Len(_cCCITEM)-1)

				_cCCITEM := _cTiraVir

				cQryCt2 := "SELECT " + STR_PULA
				cQryCt2 += "SUM(VALOR) AS VALOR " + STR_PULA
				cQryCt2 += "FROM ( " + STR_PULA
				cQryCt2 += "SELECT SUM(CT2_VALOR) AS VALOR " + STR_PULA
				cQryCt2 += "FROM CT2010 CT2 " + STR_PULA
				cQryCt2 += "WHERE CT2_DATA BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' " + STR_PULA
				cQryCt2 += "AND CT2_FILIAL BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' " + STR_PULA
				cQryCt2 += "AND CT2_DEBITO = '"+QRYCT1->CT1_CONTA+"' " + STR_PULA
				cQryCt2 += "AND TRIM(CT2_CCD)+TRIM(CT2_ITEMD) IN ("+_cCCITEM+") " + STR_PULA
				cQryCt2 += "AND CT2.D_E_L_E_T_ <> '*' " + STR_PULA

				cQryCt2 += "UNION ALL " + STR_PULA

				cQryCt2 += "SELECT SUM(CT2_VALOR)*-1 AS VALOR " + STR_PULA
				cQryCt2 += "FROM CT2010 CT2 " + STR_PULA
				cQryCt2 += "WHERE CT2_DATA BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' " + STR_PULA
				cQryCt2 += "AND CT2_FILIAL BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' " + STR_PULA
				cQryCt2 += "AND CT2_CREDIT = '"+QRYCT1->CT1_CONTA+"' " + STR_PULA
				cQryCt2 += "AND TRIM(CT2_CCC)+TRIM(CT2_ITEMC) IN ("+_cCCITEM+") " + STR_PULA
				cQryCt2 += "AND CT2.D_E_L_E_T_ <> '*' " + STR_PULA
				cQryCt2 += ") AS TAB2 " + STR_PULA

				Iif(Select("QRYCT2")>0,QRYCT2->(dbCloseArea()),Nil)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryCt2),"QRYCT2",.F.,.T.)
				QRYCT2->(dbGoTop())

				//Atribuindo o valor
				aLinhaAux2[nAux2] := QRYCT2->VALOR
				QRYCT2->(DbCloseArea())
			Next

			//Adiciona a linha no Excel
			oFWMsExcel:AddRow(cWorkAba2, cTable, aLinhaAux2)

			QRYCT1->(DbSkip())
		EndDo

		//Ativando o arquivo e gerando o xml
		oFWMsExcel:Activate()
		oFWMsExcel:GetXMLFile(cArquivo)

		//Abrindo o excel e abrindo o arquivo xml
		oExcel := MsExcel():New()             //Abre uma nova conexão com Excel
		oExcel:WorkBooks:Open(cArquivo)     //Abre uma planilha
		oExcel:SetVisible(.T.)                 //Visualiza a planilha
		oExcel:Destroy()                        //Encerra o processo do gerenciador de tarefas

		QRYCT1->(DbCloseArea())
		RestArea(aArea)

	EndIf

Return

/*
//Bibliotecas
#Include "Protheus.ch"
#INCLUDE "FWCOMMAND.CH"
#Include "TopConn.ch"

//Constantes
#Define STR_PULA    Chr(13)+Chr(10)

User Function CFCTBR01()

	FWMsgRun(, {|| CCTBR01A() },"Aguarde","Extraindo Relatório...")

Return

Static Function CCTBR01A()
	Local aArea        := GetArea()
	Local cQuery       := ""
	Local cQuery2      := ""
	Local cQuery3      := ""
	Local oFWMsExcel
	Local oExcel
	Local cArquivo    := GetTempPath()+'CFCTBR01.xml'
	Local _cCCITEM    := ""
	Local _cTiraVir   := ""
	Local cVivoL      := ""
	Local cVivoM      := ""
	Local cVivoAo     := ""
	Local aColunas    := {}
	Private cPerg	  := "CFCTBR01"
	Private nP          := 0


	dbSelectArea("SX1")

	//IF (pergunte(cPerg,.T.))

	//Pegando os dados

	//Criando o objeto que irá gerar o conteúdo do Excel
	oFWMsExcel := FWMSExcel():New()

	cQuery := " SELECT DISTINCT ZA4_CODOPE,ZA4_OPERAC " + STR_PULA
	cQuery += " FROM " + RetSqlName("ZA4") + " ZA4 " + STR_PULA
	cQuery += " WHERE ZA4.D_E_L_E_T_ <> '*' " + STR_PULA
	cQuery += " ORDER BY ZA4_OPERAC " + STR_PULA

	Iif(Select("QRYZA4")>0,QRYZA4->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYZA4",.F.,.T.)
	QRYZA4->(dbGoTop())

	//Aba 01 - CENTRO DE CUSTO
	oFWMsExcel:AddworkSheet("Direto") //Não utilizar número junto com sinal de menos. Ex.: 1-
	//Criando a Tabela
	oFWMsExcel:AddTable("Direto","Por item Contábil")
	//Criando Colunas
	oFWMsExcel:AddTable("Direto","Por item Contábil")
	oFWMsExcel:AddColumn("Direto","Por item Contábil","Conta Contabil",1) //1 = Modo Texto
	While !(QRYZA4->(EoF()))
		oFWMsExcel:AddColumn("Direto","Por item Contábil",QRYZA4->ZA4_OPERAC,1) //2 = Valor sem R$
		//oFWMsExcel:AddColumn("Direto","Por item Contábil","Valor",3,3)
		AADD(aColunas,{Alltrim(QRYZA4->ZA4_OPERAC)})
		//Pulando Registro
		QRYZA4->(DbSkip())
	EndDo

	QRYZA4->(dbGoTop())

	While !(QRYZA4->(EoF()))
		nP += 1
		_cCCITEM := ""

		cQuery2 := " SELECT ZA4_CCITEM " + STR_PULA
		cQuery2 += " FROM " + RetSqlName("ZA4") + " ZA4 " + STR_PULA
		cQuery2 += " WHERE ZA4.D_E_L_E_T_ <> '*' AND ZA4.ZA4_CODOPE = '"+QRYZA4->ZA4_CODOPE+"' " + STR_PULA

		Iif(Select("QRYZA4A")>0,QRYZA4A->(dbCloseArea()),Nil)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery2),"QRYZA4A",.F.,.T.)
		QRYZA4A->(dbGoTop())

		While !(QRYZA4A->(EoF()))

			_cCCITEM += "'" + Alltrim(QRYZA4A->ZA4_CCITEM) + "',"

			QRYZA4A->(DbSkip())
		EndDo

		_cTiraVir := SUBSTR(_cCCITEM,1,Len(_cCCITEM)-1)

		_cCCITEM := _cTiraVir

		/*

		cQuery3 := "SELECT " + STR_PULA
		cQuery3 += "SUM(VALOR) VALOR " + STR_PULA
		//cQuery3 += "CONTA, " + STR_PULA
		//cQuery3 += "DESCTA " + STR_PULA
		cQuery3 += "FROM ( " + STR_PULA
		cQuery3 += "SELECT SUM(CT2_VALOR) AS VALOR " + STR_PULA
		//cQuery3 += "CT2_DEBITO AS CONTA, " + STR_PULA
		//cQuery3 += "CT1_DESC01 AS DESCTA " + STR_PULA
		cQuery3 += "FROM " + RetSqlName("CT2") + " CT2 " + STR_PULA
		cQuery3 += "LEFT JOIN " + RetSqlName("CT1") + " CT1 " + STR_PULA
		cQuery3 += "ON CT1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "AND CT1_CONTA = CT2_DEBITO " + STR_PULA
		cQuery3 += "LEFT JOIN " + RetSqlName("CTT") + " CTT " + STR_PULA
		cQuery3 += "ON CTT.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "AND CTT_CUSTO = CT2_CCD " + STR_PULA
		cQuery3 += "LEFT JOIN " + RetSqlName("CTD") + " CTD " + STR_PULA
		cQuery3 += "ON CTD.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "AND CTD_ITEM = CT2_ITEMD " + STR_PULA
		cQuery3 += "WHERE CT2_DATA BETWEEN '20240401' AND '20240431' " + STR_PULA
		cQuery3 += "AND CT2_DEBITO BETWEEN ''  AND 'ZZZZZZZZZZ' " + STR_PULA
		cQuery3 += "AND TRIM(CT2_CCD)+TRIM(CT2_ITEMD) IN ("+_cCCITEM+") " + STR_PULA
		cQuery3 += "AND CT2.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "GROUP BY CT2_DEBITO, CT1_DESC01, CT2_CCD, CTT_DESC01, CT2_ITEMD, CTD_DESC01 " + STR_PULA

		cQuery3 += "UNION ALL " + STR_PULA

		cQuery3 += "SELECT SUM(CT2_VALOR)*-1 AS VALOR " + STR_PULA
		//cQuery3 += "CT2_CREDIT AS CONTA, " + STR_PULA
		//cQuery3 += "CT1_DESC01 AS DESCTA " + STR_PULA
		cQuery3 += "FROM " + RetSqlName("CT2") + " CT2 " + STR_PULA
		cQuery3 += "LEFT JOIN " + RetSqlName("CT1") + " CT1 " + STR_PULA
		cQuery3 += "ON CT1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "AND CT1_CONTA = CT2_CREDIT " + STR_PULA
		cQuery3 += "LEFT JOIN " + RetSqlName("CTT") + " CTT " + STR_PULA
		cQuery3 += "ON CTT.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "AND CTT_CUSTO = CT2_CCC " + STR_PULA
		cQuery3 += "LEFT JOIN " + RetSqlName("CTD") + " CTD " + STR_PULA
		cQuery3 += "ON CTD.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "AND CTD_ITEM = CT2_ITEMC " + STR_PULA
		cQuery3 += "WHERE CT2_DATA BETWEEN '20240401' AND '20240431' " + STR_PULA
		cQuery3 += "AND CT2_CREDIT  BETWEEN ' '  AND 'ZZZZZZZZ' " + STR_PULA
		cQuery3 += "AND TRIM(CT2_CCC)+TRIM(CT2_ITEMC) IN ("+_cCCITEM+") " + STR_PULA
		cQuery3 += "AND CT1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "GROUP BY CT2_CREDIT, CT1_DESC01 " + STR_PULA
		cQuery3 += ") AS TAB2 " + STR_PULA
		//cQuery3 += "GROUP BY CONTA, DESCTA " + STR_PULA


		//If nP == 1

		cQuery3 += "SELECT " + STR_PULA
		cQuery3 += "SUM(VALOR) VALOR," + STR_PULA
		cQuery3 += "CONTA," + STR_PULA
		cQuery3 += "DESCTA," + STR_PULA
		cQuery3 += "'"+QRYZA4->ZA4_OPERAC+"' AS OPER " + STR_PULA
		cQuery3 += "FROM (" + STR_PULA
		cQuery3 += "SELECT SUM(CT2_VALOR) AS VALOR, " + STR_PULA
		cQuery3 += "   CT2_DEBITO AS CONTA," + STR_PULA
		cQuery3 += "           CT1_DESC01 AS DESCTA" + STR_PULA
		cQuery3 += "FROM CT2010 CT2 " + STR_PULA
		cQuery3 += "LEFT JOIN CT1010 CT1 ON CT1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "          AND CT1_CONTA = CT2_DEBITO" + STR_PULA
		cQuery3 += "LEFT JOIN CTT010 CTT ON CTT.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "          AND CTT_CUSTO = CT2_CCD" + STR_PULA
		cQuery3 += "LEFT JOIN CTD010 CTD ON CTD.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "          AND CTD_ITEM = CT2_ITEMD" + STR_PULA
		cQuery3 += "WHERE CT2_DATA BETWEEN '20240401' AND '20240431' " + STR_PULA
		cQuery3 += "	  AND CT2_DEBITO BETWEEN '413020010001'  AND '513020010001' " + STR_PULA
		cQuery3 += "AND TRIM(CT2_CCD)+TRIM(CT2_ITEMD) IN ("+_cCCITEM+") " + STR_PULA
		cQuery3 += "	  AND CT2.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "GROUP BY CT2_DEBITO, CT1_DESC01, CT2_CCD, CTT_DESC01, CT2_ITEMD, CTD_DESC01" + STR_PULA

		cQuery3 += "UNION ALL" + STR_PULA

		cQuery3 += "	SELECT SUM(CT2_VALOR)*-1 AS VALOR, " + STR_PULA
		cQuery3 += "       CT2_CREDIT AS CONTA, " + STR_PULA
		cQuery3 += "	   CT1_DESC01 AS DESCTA" + STR_PULA
		cQuery3 += "	FROM CT2010 CT2 " + STR_PULA
		cQuery3 += "		LEFT JOIN CT1010 CT1 ON CT1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "		          AND CT1_CONTA = CT2_CREDIT" + STR_PULA
		cQuery3 += "		LEFT JOIN CTT010 CTT ON CTT.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "		          AND CTT_CUSTO = CT2_CCC" + STR_PULA
		cQuery3 += "		LEFT JOIN CTD010 CTD ON CTD.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "		          AND CTD_ITEM = CT2_ITEMC" + STR_PULA
		cQuery3 += "		WHERE CT2_DATA BETWEEN '20240401' AND '20240431' " + STR_PULA
		cQuery3 += "			  AND CT2_CREDIT  BETWEEN '413020010001'  AND '513020010001'" + STR_PULA
		cQuery3 += "AND TRIM(CT2_CCC)+TRIM(CT2_ITEMC) IN ("+_cCCITEM+") " + STR_PULA
		cQuery3 += "			  AND CT1.D_E_L_E_T_ <> '*'" + STR_PULA
		cQuery3 += "	GROUP BY CT2_CREDIT, CT1_DESC01" + STR_PULA
		cQuery3 += ") AS TAB2" + STR_PULA
		cQuery3 += "GROUP BY CONTA, DESCTA" + STR_PULA

Else

		cQuery3 += "UNION ALL" + STR_PULA

		cQuery3 += "SELECT " + STR_PULA
		cQuery3 += "SUM(VALOR) VALOR," + STR_PULA
		cQuery3 += "CONTA," + STR_PULA
		cQuery3 += "DESCTA," + STR_PULA
		cQuery3 += "'"+QRYZA4->ZA4_OPERAC+"' AS OPER " + STR_PULA
		cQuery3 += "FROM (" + STR_PULA
		cQuery3 += "SELECT SUM(CT2_VALOR) AS VALOR, " + STR_PULA
		cQuery3 += "   CT2_DEBITO AS CONTA," + STR_PULA
		cQuery3 += "           CT1_DESC01 AS DESCTA" + STR_PULA
		cQuery3 += "FROM CT2010 CT2 " + STR_PULA
		cQuery3 += "LEFT JOIN CT1010 CT1 ON CT1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "          AND CT1_CONTA = CT2_DEBITO" + STR_PULA
		cQuery3 += "LEFT JOIN CTT010 CTT ON CTT.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "          AND CTT_CUSTO = CT2_CCD" + STR_PULA
		cQuery3 += "LEFT JOIN CTD010 CTD ON CTD.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "          AND CTD_ITEM = CT2_ITEMD" + STR_PULA
		cQuery3 += "WHERE CT2_DATA BETWEEN '20240401' AND '20240431' " + STR_PULA
		cQuery3 += "	  AND CT2_DEBITO BETWEEN '413020010001'  AND '513020010001' " + STR_PULA
		cQuery3 += "AND TRIM(CT2_CCD)+TRIM(CT2_ITEMD) IN ("+_cCCITEM+") " + STR_PULA
		cQuery3 += "	  AND CT2.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "GROUP BY CT2_DEBITO, CT1_DESC01, CT2_CCD, CTT_DESC01, CT2_ITEMD, CTD_DESC01" + STR_PULA

		cQuery3 += "UNION ALL" + STR_PULA

		cQuery3 += "	SELECT SUM(CT2_VALOR)*-1 AS VALOR, " + STR_PULA
		cQuery3 += "       CT2_CREDIT AS CONTA, " + STR_PULA
		cQuery3 += "	   CT1_DESC01 AS DESCTA" + STR_PULA
		cQuery3 += "	FROM CT2010 CT2 " + STR_PULA
		cQuery3 += "		LEFT JOIN CT1010 CT1 ON CT1.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "		          AND CT1_CONTA = CT2_CREDIT" + STR_PULA
		cQuery3 += "		LEFT JOIN CTT010 CTT ON CTT.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "		          AND CTT_CUSTO = CT2_CCC" + STR_PULA
		cQuery3 += "		LEFT JOIN CTD010 CTD ON CTD.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery3 += "		          AND CTD_ITEM = CT2_ITEMC" + STR_PULA
		cQuery3 += "		WHERE CT2_DATA BETWEEN '20240401' AND '20240431' " + STR_PULA
		cQuery3 += "			  AND CT2_CREDIT  BETWEEN '413020010001'  AND '513020010001'" + STR_PULA
		cQuery3 += "AND TRIM(CT2_CCC)+TRIM(CT2_ITEMC) IN ("+_cCCITEM+") " + STR_PULA
		cQuery3 += "			  AND CT1.D_E_L_E_T_ <> '*'" + STR_PULA
		cQuery3 += "	GROUP BY CT2_CREDIT, CT1_DESC01" + STR_PULA
		cQuery3 += ") AS TAB2" + STR_PULA
		cQuery3 += "GROUP BY CONTA, DESCTA" + STR_PULA

	EndIf
	

	Iif(Select("QRYZA4B")>0,QRYZA4B->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery3),"QRYZA4B",.F.,.T.)
	QRYZA4B->(dbGoTop())

	While !(QRYZA4B->(EoF()))

		nPos := aScan(aColunas, {|x| AllTrim(Upper(x[2])) == Alltrim(QRYZA4B->OPER)})

		For Nx := 1 to Len(aColunas)

			If aColunas[Nx] == nPos
				cVivoL := QRYZA4B->VALOR
				cVivoM := 0
				cVivoAo := 0
			ElseIf Alltrim(QRYZA4B->OPER) == Alltrim(QRYZA4->ZA4_OPERAC)
				cVivoM := QRYZA4B->VALOR
				cVivoL := 0
				cVivoAo := 0
			ElseIf Alltrim(QRYZA4B->OPER) == Alltrim(QRYZA4->ZA4_OPERAC)
				cVivoAo := QRYZA4B->VALOR
				cVivoL := 0
				cVivoM := 0
			EndIf

		Next Nx++

		oFWMsExcel:AddRow("Direto","Por item Contábil",{;
			QRYZA4B->CONTA,;
			cVivoL,;
			cVivoM,;
			cVivoAo;
			})

		//Pulando Registro
		QRYZA4B->(DbSkip())
	EndDo

	//Pulando Registro
	QRYZA4->(DbSkip())
EndDo

/*
	cQuery := " SELECT                                                                          " + STR_PULA
	cQuery += " CONTA,                                                                          " + STR_PULA
	cQuery += " DESCTA,                                                                         " + STR_PULA
	cQuery += " CCUSTO,                                                                         " + STR_PULA
	cQuery += " DESCC,                                                                          " + STR_PULA
	cQuery += " SUM(VALOR) AS VALOR                                                             " + STR_PULA
	cQuery += " FROM (                                                                          " + STR_PULA
	cQuery += " 		SELECT SUM(CT2_VALOR) AS VALOR,                                         " + STR_PULA
	cQuery += "				   CT2_DEBITO AS CONTA,                                             " + STR_PULA
	cQuery += "				   CT1_DESC01 AS DESCTA,                                            " + STR_PULA
	cQuery += "				   CT2_CCD AS CCUSTO,                                               " + STR_PULA
	cQuery += "				   CTT_DESC01 AS DESCC                                              " + STR_PULA
	cQuery += " 			FROM CT2010 CT2                                                     " + STR_PULA
	cQuery += " 			LEFT JOIN CT1010 CT1 ON CT1.D_E_L_E_T_ <> '*'                       " + STR_PULA
	cQuery += "                       AND CT1_CONTA = CT2_DEBITO                                " + STR_PULA
	cQuery += " 			LEFT JOIN CTT010 CTT ON CTT.D_E_L_E_T_ <> '*'                       " + STR_PULA
	cQuery += "                       AND CTT_CUSTO = CT2_CCD                                   " + STR_PULA
	cQuery += " 			WHERE CT2_DATA BETWEEN '20240401' AND '20240431'                    " + STR_PULA
	cQuery += " 				  AND CT2_DEBITO BETWEEN '413020010001'  AND '513020010001'     " + STR_PULA
	cQuery += " 				  AND CT2_CCD BETWEEN  ' ' AND 'ZZZZZZZ'                        " + STR_PULA
	cQuery += " 				  AND CT2.D_E_L_E_T_ <> '*'                                     " + STR_PULA
	cQuery += " 		GROUP BY CT2_DEBITO, CT1_DESC01, CT2_CCD, CTT_DESC01                    " + STR_PULA
	cQuery += "                                                                                 " + STR_PULA
	cQuery += " 		UNION ALL                                                               " + STR_PULA
	cQuery += "                                                                                 " + STR_PULA
	cQuery += " 		SELECT SUM(CT2_VALOR)*-1 AS VALOR,                                      " + STR_PULA
	cQuery += "                CT2_CREDIT AS CONTA,                                             " + STR_PULA
	cQuery += "				   CT1_DESC01 AS DESCTA,                                            " + STR_PULA
	cQuery += "				   CT2_CCC AS CCUSTO,                                               " + STR_PULA
	cQuery += "				   CTT_DESC01 AS DESCC                                              " + STR_PULA
	cQuery += " 			FROM CT2010 CT2                                                     " + STR_PULA
	cQuery += " 			LEFT JOIN CT1010 CT1 ON CT1.D_E_L_E_T_ <> '*'                       " + STR_PULA
	cQuery += "                       AND CT1_CONTA = CT2_CREDIT                                " + STR_PULA
	cQuery += " 			LEFT JOIN CTT010 CTT ON CTT.D_E_L_E_T_ <> '*'                       " + STR_PULA
	cQuery += "                       AND CTT_CUSTO = CT2_CCC                                   " + STR_PULA
	cQuery += " 			WHERE CT2_DATA BETWEEN '20240401' AND '20240431'                    " + STR_PULA
	cQuery += " 				  AND CT2_CREDIT  BETWEEN '413020010001'  AND '513020010001'    " + STR_PULA
	cQuery += " 				  AND CT2_CCC BETWEEN  ' ' AND 'ZZZZZZZ'                        " + STR_PULA
	cQuery += " 				  AND CT1.D_E_L_E_T_ <> '*'                                     " + STR_PULA
	cQuery += " 		GROUP BY CT2_CREDIT, CT1_DESC01,CT2_CCC, CTT_DESC01                     " + STR_PULA
	cQuery += "       ) AS TABCTB                                                               " + STR_PULA
	cQuery += " GROUP BY CONTA, DESCTA, CCUSTO, DESCC                                           " + STR_PULA
	cQuery += " ORDER BY CONTA, CCUSTO                                                          " + STR_PULA

	Iif(Select("QRYCC")>0,QRYCC->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYCC",.F.,.T.)
	QRYCC->(dbGoTop())

	//Criando o objeto que irá gerar o conteúdo do Excel
	oFWMsExcel := FWMSExcel():New()

	//Aba 01 - CENTRO DE CUSTO
	oFWMsExcel:AddworkSheet("Movimentos CTB CC") //Não utilizar número junto com sinal de menos. Ex.: 1-
	//Criando a Tabela
	oFWMsExcel:AddTable("Movimentos CTB CC","Por Centro de Custo")
	//Criando Colunas
	oFWMsExcel:AddColumn("Movimentos CTB CC","Por Centro de Custo","Conta Contabil",1) //1 = Modo Texto
	oFWMsExcel:AddColumn("Movimentos CTB CC","Por Centro de Custo","Descricao Conta",1) //2 = Valor sem R$
	oFWMsExcel:AddColumn("Movimentos CTB CC","Por Centro de Custo","Centro Custo",1) //3 = Valor com R$
	oFWMsExcel:AddColumn("Movimentos CTB CC","Por Centro de Custo","Descricao Centro de Custo",1)
	oFWMsExcel:AddColumn("Movimentos CTB CC","Por Centro de Custo","valor",3,3)

	While !(QRYCC->(EoF()))
		oFWMsExcel:AddRow("Movimentos CTB CC","Por Centro de Custo",{;
			QRYCC->CONTA,;
			QRYCC->DESCTA,;
			QRYCC->CCUSTO,;
			QRYCC->DESCC,;
			QRYCC->VALOR;
			})

		//Pulando Registro
		QRYCC->(DbSkip())
	EndDo

	cQueryA := " SELECT                                                                                " + STR_PULA
	cQueryA += " CONTA,                                                                                " + STR_PULA
	cQueryA += " DESCTA,                                                                               " + STR_PULA
	cQueryA += " CCUSTO,                                                                               " + STR_PULA
	cQueryA += " DESCC,                                                                                " + STR_PULA
	cQueryA += " ITEMCTB,                                                                              " + STR_PULA
	cQueryA += " DESCITEM,                                                                             " + STR_PULA
	cQueryA += " CCITEM,																			   " + STR_PULA
	cQueryA += " SUM(VALOR) AS VALOR                                                                   " + STR_PULA
	cQueryA += " FROM (                                                                                " + STR_PULA
	cQueryA += " 		SELECT SUM(CT2_VALOR) AS VALOR,                                                " + STR_PULA
	cQueryA += " 		       CT2_DEBITO AS CONTA,                                                    " + STR_PULA
	cQueryA += " 			   CT1_DESC01 AS DESCTA,                                                   " + STR_PULA
	cQueryA += " 			   CT2_CCD AS CCUSTO,                                                      " + STR_PULA
	cQueryA += " 			   CTT_DESC01 AS DESCC,                                                    " + STR_PULA
	cQueryA += " 			   CT2_ITEMD AS ITEMCTB,                                                   " + STR_PULA
	cQueryA += " 			   CTD_DESC01 AS DESCITEM,                                                 " + STR_PULA
	cQueryA += " 			   TRIM(CT2_CCD)+CT2_ITEMD AS CCITEM                                       " + STR_PULA
	cQueryA += " 			FROM CT2010 CT2                                                            " + STR_PULA
	cQueryA += " 			LEFT JOIN CT1010 CT1 ON CT1.D_E_L_E_T_ <> '*'                              " + STR_PULA
	cQueryA += " 			          AND CT1_CONTA = CT2_DEBITO                                       " + STR_PULA
	cQueryA += " 			LEFT JOIN CTT010 CTT ON CTT.D_E_L_E_T_ <> '*'                              " + STR_PULA
	cQueryA += " 			          AND CTT_CUSTO = CT2_CCD                                          " + STR_PULA
	cQueryA += " 			LEFT JOIN CTD010 CTD ON CTD.D_E_L_E_T_ <> '*'                              " + STR_PULA
	cQueryA += " 			          AND CTD_ITEM = CT2_ITEMD                                         " + STR_PULA
	cQueryA += " 			WHERE CT2_DATA BETWEEN '20240401' AND '20240431'                           " + STR_PULA
	cQueryA += " 				  AND CT2_DEBITO BETWEEN '413020010001'  AND '513020010001'            " + STR_PULA
	cQueryA += " 				  AND CT2_CCD BETWEEN  ' ' AND 'ZZZZZZZ'                               " + STR_PULA
	cQueryA += " 				  AND CT2.D_E_L_E_T_ <> '*'                                            " + STR_PULA
	cQueryA += " 		GROUP BY CT2_DEBITO, CT1_DESC01, CT2_CCD, CTT_DESC01, CT2_ITEMD, CTD_DESC01    " + STR_PULA
	cQueryA += "                                                                                       " + STR_PULA
	cQueryA += " 		UNION ALL                                                                      " + STR_PULA
	cQueryA += "                                                                                       " + STR_PULA
	cQueryA += " 		SELECT SUM(CT2_VALOR)*-1 AS VALOR,                                             " + STR_PULA
	cQueryA += " 		       CT2_CREDIT AS CONTA,                                                    " + STR_PULA
	cQueryA += " 			   CT1_DESC01 AS DESCTA,                                                   " + STR_PULA
	cQueryA += " 			   CT2_CCC AS CCUSTO,                                                      " + STR_PULA
	cQueryA += " 			   CTT_DESC01 AS DESCC,                                                    " + STR_PULA
	cQueryA += " 			   CT2_ITEMC AS ITEMCTB,                                                   " + STR_PULA
	cQueryA += " 			   CTD_DESC01 AS DESCITEM,                                                 " + STR_PULA
	cQueryA += " 			   TRIM(CT2_CCC)+CT2_ITEMC AS CCITEM                                       " + STR_PULA
	cQueryA += " 			FROM CT2010 CT2                                                            " + STR_PULA
	cQueryA += " 			LEFT JOIN CT1010 CT1 ON CT1.D_E_L_E_T_ <> '*'                              " + STR_PULA
	cQueryA += " 			          AND CT1_CONTA = CT2_CREDIT                                       " + STR_PULA
	cQueryA += " 			LEFT JOIN CTT010 CTT ON CTT.D_E_L_E_T_ <> '*'                              " + STR_PULA
	cQueryA += " 			          AND CTT_CUSTO = CT2_CCC                                          " + STR_PULA
	cQueryA += " 			LEFT JOIN CTD010 CTD ON CTD.D_E_L_E_T_ <> '*'                              " + STR_PULA
	cQueryA += " 			          AND CTD_ITEM = CT2_ITEMC                                         " + STR_PULA
	cQueryA += " 			WHERE CT2_DATA BETWEEN '20240401' AND '20240431'                           " + STR_PULA
	cQueryA += " 				  AND CT2_CREDIT  BETWEEN '413020010001'  AND '513020010001'           " + STR_PULA
	cQueryA += " 				  AND CT2_CCC BETWEEN  ' ' AND 'ZZZZZZZ'                               " + STR_PULA
	cQueryA += " 				  AND CT1.D_E_L_E_T_ <> '*'                                            " + STR_PULA
	cQueryA += " 		GROUP BY CT2_CREDIT, CT1_DESC01,CT2_CCC, CTT_DESC01, CT2_ITEMC, CTD_DESC01     " + STR_PULA
	cQueryA += "       ) AS TABCTB                                                                     " + STR_PULA
	cQueryA += " GROUP BY CONTA, DESCTA, CCUSTO, DESCC, ITEMCTB, DESCITEM, CCITEM                      " + STR_PULA
	cQueryA += " ORDER BY CONTA, CCUSTO, ITEMCTB                                                       " + STR_PULA

	Iif(Select("QRYITEM")>0,QRYITEM->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryA),"QRYITEM",.F.,.T.)
	QRYITEM->(dbGoTop())

	//Aba 02 - Saídas SC
	oFWMsExcel:AddworkSheet("Movimentos CTB Item")
	//Criando a Tabela
	oFWMsExcel:AddTable("Movimentos CTB Item","Por item Contábil")
	oFWMsExcel:AddColumn("Movimentos CTB Item","Por item Contábil","Conta Contabil",1) //1 = Modo Texto
	oFWMsExcel:AddColumn("Movimentos CTB Item","Por item Contábil","Descricao Conta",1) //2 = Valor sem R$
	oFWMsExcel:AddColumn("Movimentos CTB Item","Por item Contábil","Centro de Custo",1) //3 = Valor com R$
	oFWMsExcel:AddColumn("Movimentos CTB Item","Por item Contábil","Descricao Centro de Custo",1)
	oFWMsExcel:AddColumn("Movimentos CTB Item","Por item Contábil","Item Contabil",1)
	oFWMsExcel:AddColumn("Movimentos CTB Item","Por item Contábil","Descricao Item Contabil",1)
	oFWMsExcel:AddColumn("Movimentos CTB Item","Por item Contábil","CCusto+ItemCtb",1)
	oFWMsExcel:AddColumn("Movimentos CTB Item","Por item Contábil","Valor",3,3)

	While !(QRYITEM->(EoF()))
		oFWMsExcel:AddRow("Movimentos CTB Item","Por item Contábil",{;
			QRYITEM->CONTA,;
			QRYITEM->DESCTA,;
			QRYITEM->CCUSTO,;
			QRYITEM->DESCC,;
			QRYITEM->ITEMCTB,;
			QRYITEM->DESCITEM,;
			QRYITEM->CCITEM,;
			QRYITEM->VALOR;
			})

		//Pulando Registro
		QRYITEM->(DbSkip())
	EndDo

//Ativando o arquivo e gerando o xml
oFWMsExcel:Activate()
oFWMsExcel:GetXMLFile(cArquivo)

//Abrindo o excel e abrindo o arquivo xml
oExcel := MsExcel():New()             //Abre uma nova conexão com Excel
oExcel:WorkBooks:Open(cArquivo)     //Abre uma planilha
oExcel:SetVisible(.T.)                 //Visualiza a planilha
oExcel:Destroy()                        //Encerra o processo do gerenciador de tarefas

//EndIf

RestArea(aArea)

Return

*/
