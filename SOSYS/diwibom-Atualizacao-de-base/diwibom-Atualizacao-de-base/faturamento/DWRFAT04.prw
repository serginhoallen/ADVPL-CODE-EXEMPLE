#Include "Protheus.ch"
#Include "TopConn.ch"   
#Define ENTER        Chr(13)+Chr(10)

User Function DWRFAT04()
	Local oReport
	Local cPara		:= ""
	Private cPerg   := Padr("DWRFAT04",Len(SX1->X1_GRUPO))
	_ValidPerg()

	Pergunte(cPerg,.F.)

	oReport := fReportDef()

	oReport:PrintDialog()

Return

/*-------------------------------------------------------------------------------*
| Func:  fReportDef                                                             |
| Desc:  Função que monta a definição do relatório                              |
*-------------------------------------------------------------------------------*/

Static Function fReportDef()
	Local oReport
	Local oSectDad := Nil
	Local oBreak := Nil

	//Criação do componente de impressão
	oReport := TReport():New(    "DWRFAT04",;        //Nome do Relatório
	"Log de Canhotos",;        //Título
	cPerg,;        //Pergunte ... Se eu defino a pergunta aqui, será impresso uma página com os parâmetros, conforme privilégio 101
	{|oReport| fRepPrint(oReport)},;        //Bloco de código que será executado na confirmação da impressão
	)        //Descrição
	oReport:SetTotalInLine(.F.)
	oReport:lParamPage := .F.
	oReport:oPage:SetPaperSize(9) //Folha A4
	oReport:SetPortrait()

	//Criando a seção de dados
	oSectDad := TRSection():New(    oReport,;        //Objeto TReport que a seção pertence
	"Dados",;        //Descrição da seção
	{"QRY_AUX"})        //Tabelas utilizadas, a primeira será considerada como principal da seção
	oSectDad:SetTotalInLine(.F.)  //Define se os totalizadores serão impressos em linha ou coluna. .F.=Coluna; .T.=Linha

	//Colunas do relatório
	TRCell():New(oSectDad, "ZZZ_TPNF", "QRY_AUX", "Tipo NF", /*Picture*/, 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "ZZZ_NF", "QRY_AUX", "Nota Fiscal", /*Picture*/, 14, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "ZZZ_SERIE", "QRY_AUX", "Serie NF", /*Picture*/, 3, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "ZZZ_CAMPO", "QRY_AUX", "Campo", /*Picture*/, 20, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "ZZZ_DATA", "QRY_AUX", "Data Altera", /*Picture*/, 18, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "ZZZ_VANT", "QRY_AUX", "Valor Anterior", /*Picture*/, 60, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "ZZZ_VATU", "QRY_AUX", "Valor Atual", /*Picture*/, 60, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "ZZZ_NOMUSR", "QRY_AUX", "Nome Usuario", /*Picture*/, 40, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)

	//Definindo a quebra
	oBreak := TRBreak():New(oSectDad,{|| QRY_AUX->(ZZZ_NF) },{|| "SEPARACAO DO RELATORIO" })
	oSectDad:SetHeaderBreak(.T.)
Return oReport

/*-------------------------------------------------------------------------------*
| Func:  fRepPrint                                                              |
| Desc:  Função que imprime o relatório                                         |
*-------------------------------------------------------------------------------*/

Static Function fRepPrint(oReport)
	Local aArea    := GetArea()
	Local cQryAux  := ""
	Local oSectDad := Nil
	Local nAtual   := 0
	Local nTotal   := 0

	//Pegando as seções do relatório
	oSectDad := oReport:Section(1)

	//Montando consulta de dados
	cQryAux := ""
	cQryAux += "SELECT CASE ZZZ_TPNF "        + ENTER
	cQryAux += "  WHEN '1' THEN 'SAIDA' "        + ENTER
	cQryAux += "  WHEN '2' THEN 'ENTRADA'  "        + ENTER
	cQryAux += "  WHEN '3' THEN 'DEV.SAIDA' "        + ENTER
	cQryAux += "  WHEN '4' THEN 'DEV.ENTRADA' "        + ENTER
	cQryAux += "END  ZZZ_TPNF, ZZZ_NF, ZZZ_SERIE, ZZZ_CAMPO, ZZZ_DATA, 
	cQryAux += "CASE ZZZ_VANT " + ENTER
	cQryAux += "  WHEN '1' THEN 'RECEBIDO' " + ENTER
	cQryAux += "  WHEN '2' THEN 'SEM CANHOTO' " + ENTER
	cQryAux += "  WHEN '3' THEN 'TROCA NF' " + ENTER
	cQryAux += "  WHEN '4' THEN 'REIMPRESSO' " + ENTER
	cQryAux += "  WHEN '5' THEN 'DEVOLUCAO' " + ENTER	
	cQryAux += "  ELSE ZZZ_VANT " + ENTER
	cQryAux += "END  ZZZ_VANT, " + ENTER
	cQryAux += "CASE ZZZ_VATU  " + ENTER
  	cQryAux += "WHEN '1' THEN 'RECEBIDO' " + ENTER 
  	cQryAux += "WHEN '2' THEN 'SEM CANHOTO'   " + ENTER
  	cQryAux += "WHEN '3' THEN 'TROCA NF'  " + ENTER
  	cQryAux += "WHEN '4' THEN 'REIMPRESSO' " + ENTER
  	cQryAux += "WHEN '5' THEN 'DEVOLUCAO' " + ENTER  	
  	cQryAux += "ELSE ZZZ_VATU   " + ENTER
	cQryAux += "END  ZZZ_VATU,   ZZZ_NOMUSR"        + ENTER
	//cQryAux += "FROM " + RetSQLName("ZZZ") + " "        + ENTER
	cQryAux += "FROM " + RetSQLTab("ZZZ") + " LEFT JOIN " + RetSQLTab("SF2") + " ON F2_SERIE = ZZZ_SERIE " + ENTER
	cQryAux += " AND F2_DOC = ZZZ_NF " + ENTER
	//cQryAux += "WHERE D_E_L_E_T_ = ''"        + ENTER
	cQryAux += "WHERE ZZZ.D_E_L_E_T_ = '' AND SF2.D_E_L_E_T_ = '' "        + ENTER
	If mv_par06 == 1
		cQryAux += "AND ZZZ_CAMPO = 'CANHOTO'"
	ElseIf mv_par06 == 2
		cQryAux += "AND ZZZ_CAMPO = 'OBSERVACAO'"
	ElseIf mv_par06 == 3
		cQryAux += "AND ZZZ_CAMPO = 'RECEBIMENTO'"
	EndIf	
	If mv_par05 == 1
		cQryAux += "AND ZZZ_TPNF IN ('2','3')"
	ElseIf mv_par05 == 2
		cQryAux += "AND ZZZ_TPNF IN ('1','4')"
	Endif
	If !Empty(mv_par01)
		cQryAux += "AND ZZZ_NF BETWEEN '" + (mv_par01) + "' AND '" + (mv_par02) + "' " + ENTER
	EndIf
	If !Empty(mv_par03)
		//cQryAux += "AND ZZZ_DATA BETWEEN '" + DToS(mv_par03) + "' AND '" + DToS(mv_par04) + "' " + ENTER 
		cQryAux += "AND F2_EMISSAO BETWEEN '" + DToS(mv_par03) + "' AND '" + DToS(mv_par04) + "' " + ENTER
	EndIf
	cQryAux := ChangeQuery(cQryAux)

	//Executando consulta e setando o total da régua
	TCQuery cQryAux New Alias "QRY_AUX"
	Count to nTotal
	oReport:SetMeter(nTotal)
	TCSetField("QRY_AUX", "ZZZ_DATA", "D")

	//Enquanto houver dados
	oSectDad:Init()
	QRY_AUX->(DbGoTop())
	While ! QRY_AUX->(Eof())
		//Incrementando a régua
		nAtual++
		oReport:SetMsgPrint("Imprimindo registro "+cValToChar(nAtual)+" de "+cValToChar(nTotal)+"...")
		oReport:IncMeter()

		//Imprimindo a linha atual
		oSectDad:PrintLine()

		QRY_AUX->(DbSkip())
	EndDo
	oSectDad:Finish()
	QRY_AUX->(DbCloseArea())

	RestArea(aArea)
Return

// --------------------------------------------------------------------------
Static Function _Validperg ()
	Local _aRegsPerg  := {}

	aadd (_aRegsPerg, {01, "Nota de             ?", "C", 09, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {02, "Nota ate            ?", "C", 09, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {03, "Data de				?", "D", 08, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {04, "Data ate         	?", "D", 08, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {05, "Tipo				:", "C", 30, 0,  "",   "   ", {"Entrada", "Saída", "Ambos"},""})
	aadd (_aRegsPerg, {06, "Campo				:", "C", 30, 0,  "",   "   ", {"Canhoto", "Observacao", "Recebimento","Ambos"},""})

	U_ValPerg (cPerg, _aRegsPerg)

Return