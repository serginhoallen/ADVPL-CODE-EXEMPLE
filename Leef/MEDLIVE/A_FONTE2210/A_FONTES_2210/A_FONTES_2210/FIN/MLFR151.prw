#Include 'Protheus.ch'
#Include 'TopConn.ch'

/*/{Protheus.doc} MLFR151 u_MLFR151()
Relatorio - Posicao de Titulos a Pagar
@author Jan Ravier
@since 27/05/19
@obs Funcao gerada pelo geraRelatorio()
/*/

User Function MLFR151()

	Local aArea   := getArea()
	Local oReport

	Private cPerg := 'MLFR151'

	criaSx1(cPerg)

	Pergunte(cPerg,.F.)

	oReport := fReportDef()

	oReport:PrintDialog()

	restArea(aArea)

Return

/*/{Protheus.doc} fReportDef
(Funcao monta dialogo para definicao do relatorio)
@type function
@author Jan Ravier
@since 27/05/2019
@return ${return}, ${return_description}
/*/
Static Function fReportDef

	Local oReport
	Local oSectDad := Nil
	Local oFunTot1 := Nil

	/*         tReport():New(  cReport,                      cTitle,uParam,                       bAction,cDescription,lLandscape,uTotalText,lTotalInLine,cPageTText,lPageTInLine,lTPageBreak,nColSpace)*/
	oReport := tReport():New('MLFR151','Posicao de Titulos a Pagar', cPerg,{|oReport| fRepPrint(oReport)},            ,          ,          ,            ,          ,            ,           ,         )
	oReport:SetTotalInLine(.F.)
	oReport:lParamPage := .F.
	oReport:oPage:SetPaperSize(9) //Folha A4
	oReport:SetLandscape()

	oSectDad := TRSection():New(oReport,'Dados',{'QRY_AUX','SE2','SF1','SA2'})
	oSectDad:SetTotalInLine(.F.)  //Define se os totalizadores serao impressos em linha ou coluna. .F.=Coluna; .T.=Linha

	/*Colunas do relatorio*/
	TRCell():New(oSectDad, 'FORNECE'   , 'QRY_AUX', 'Fornecedor'  , /*Picture*/, 30, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, 'E2_PREFIXO', 'QRY_AUX', 'Prefixo'     , /*Picture*/, 03, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, 'E2_NUM'    , 'QRY_AUX', 'No. Titulo'  , /*Picture*/, 09, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, 'E2_PARCELA', 'QRY_AUX', 'Parcela'     , /*Picture*/, 02, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, 'E2_TIPO'   , 'QRY_AUX', 'Tipo'        , /*Picture*/, 03, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, 'E2_NATUREZ', 'QRY_AUX', 'Natureza'    , /*Picture*/, 10, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, 'E2_EMISSAO', 'QRY_AUX', 'DT Emissao'  , /*Picture*/, 08, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, 'F1_DTDIGIT', 'QRY_AUX', 'Dt.Digitacao', /*Picture*/, 08, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, 'E2_VALOR'  , 'QRY_AUX', 'Vlr.Titulo'  , /*Picture*/, 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, 'E2_MOEDA'  , 'QRY_AUX', 'Moeda'       , /*Picture*/, 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, 'E2_PORTADO', 'QRY_AUX', 'Portador'    , /*Picture*/, 03, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, 'E2_NUMBCO' , 'QRY_AUX', 'Nº do Cheque', /*Picture*/, 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)

	//TRPosition():New(oSectDad,'SA2',1,{|| xFilial('SA2') + SE2->E2_FORNECE + SE2->E2_LOJA })

	oFunTot1 := TRFunction():New(oSectDad:Cell('E2_VALOR'),,'SUM',,,/*cPicture*/)
	oFunTot1:SetEndReport(.F.)

Return oReport

/*/{Protheus.doc} fRepPrint
(Funcao executa query e monta linha do relatorio)
@type function
@author Jan Ravier
@since 27/05/2019
@param oReport, objeto, (Descrição do parâmetro)
@return ${return}, ${return_description}
/*/
Static Function fRepPrint(oReport)

	Local aArea    := getArea()
	Local cQryAux  := ''
	Local oSectDad := Nil
	Local nAtual   := 0
	Local nTotal   := 0

	Pergunte(cPerg,.F.)

	//Pegando as secoes do relatorio
	oSectDad := oReport:Section(1)

	cQryAux := ""
	cQryAux += "SELECT E2_FORNECE + '-' + E2_LOJA + '-' + LEFT(A2_NOME,20) FORNECE "
	cQryAux += "     , E2_PREFIXO"
	cQryAux += "     , E2_NUM"
	cQryAux += "     , E2_PARCELA"
	cQryAux += "     , E2_TIPO"
	cQryAux += "     , E2_NATUREZ"
	cQryAux += "     , E2_EMISSAO"
	cQryAux += "     , F1_DTDIGIT"
	cQryAux += "     , E2_VALOR"
	cQryAux += "     , E2_MOEDA"
	cQryAux += "     , E2_PORTADO"
	cQryAux += "     , E2_NUMBCO"
	cQryAux += "     , SE2.R_E_C_N_O_ RECSE2 "
	cQryAux += "     , SA2.R_E_C_N_O_ RECSA2 "
	cQryAux += "     , SF1.R_E_C_N_O_ RECSF1 "
	cQryAux += "  FROM " + retSqlName('SE2') + " SE2"
    cQryAux += "  INNER JOIN " + retSqlName('SA2') + " SA2 ON (A2_COD = E2_FORNECE AND A2_LOJA = E2_LOJA AND SA2.D_E_L_E_T_ =' ')"
	cQryAux += "  INNER JOIN " + retSqlName('SF1') + " SF1 ON (E2_FILIAL=F1_FILIAL AND F1_DOC = E2_NUM AND F1_SERIE = E2_PREFIXO "
	cQryAux += "       AND F1_FORNECE = E2_FORNECE AND F1_LOJA = E2_LOJA AND SF1.D_E_L_E_T_ =' ')"
	cQryAux += " WHERE SE2.D_E_L_E_T_ <> '*'"
	cQryAux += "       AND E2_NUM BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	cQryAux += "       AND E2_PREFIXO BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	cQryAux += "       AND E2_NATUREZ BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
	cQryAux += "       AND E2_VENCREA BETWEEN '" + dToS(MV_PAR07) + "' AND '" + dToS(MV_PAR08) + "'"
	cQryAux += "       AND E2_PORTADO BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "'"
	cQryAux += "       AND E2_FORNECE BETWEEN '" + MV_PAR11 + "' AND '" + MV_PAR12 + "'"
	cQryAux += "       AND E2_LOJA BETWEEN '" + MV_PAR13 + "' AND '" + MV_PAR14 + "'"
	cQryAux += "       AND E2_EMISSAO BETWEEN '" + dToS(MV_PAR15) + "' AND '" + dToS(MV_PAR16) + "'"
	cQryAux += "       AND E2_MOEDA = '1'"
	cQryAux += "       AND F1_DTDIGIT BETWEEN '" + dToS(MV_PAR17) + "' AND '" + dToS(MV_PAR18) + "'"
	cQryAux += "       AND E2_TIPO BETWEEN '" + MV_PAR19 + "' AND '" + MV_PAR20 + "'"   

	cQryAux := ChangeQuery(cQryAux)

	memoWrit("c:/temp/" + cPerg + ".txt",cQryAux)

	dbUseArea(.T.,'TOPCONN',tcGenQry(,,cQryAux),'QRY_AUX',.T.,.T.)

	dbSelectArea('QRY_AUX')

	Count to nTotal

	oReport:SetMeter(nTotal)

	tcSetField('QRY_AUX','E2_EMISSAO','D')
	tcSetField('QRY_AUX','F1_DTDIGIT','D')

	// Enquanto houver dados
	oSectDad:Init()

	dbSelectArea('QRY_AUX')
	dbGoTop()

	While ! QRY_AUX->(Eof())

		// Incrementando a regua
		nAtual++

		oReport:SetMsgPrint('Imprimindo registro ' + cValToChar(nAtual) + ' de ' + cValToChar(nTotal) + '...')
		oReport:IncMeter()

		dbSelectArea('SA2')
		dbGoTo(QRY_AUX->RECSA2)

		dbSelectArea('SF1')
		dbGoTo(QRY_AUX->RECSF1)

		//Imprimindo a linha atual
		oSectDad:PrintLine()

		dbSelectArea('QRY_AUX')
		dbSkip()

	EndDo

	oSectDad:Finish()

	dbSelectArea('QRY_AUX')
	dbCloseArea()

	restArea(aArea)

Return


/*/{Protheus.doc} criaSx1
(Cria as perguntas para configurar a impressao das listas)
@type function
@author Jan Ravier
@since 07/05/2019
@param cPerg, character, (Descrição do parâmetro)
@return ${return}, ${return_description}
/*/
Static Function criaSx1(cPerg)

	Local aHelp01 := {}

	aAdd(aHelp01,{''})

	/*          cGrupo,cOrdem,                cPergunt,cPerSpa,cPerEng,     cVar,cTipo,nTamanho,nDecimal,nPresel,cGSC,cValid,  cF3,cGrpSxg,cPyme,    cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)*/
	u_xPutSx1( cPerg,  '01','Do Titulo?'            ,     '',     '','mv_ch01',  'C',       9,       0,      0, 'G',    '',   '',     '',  'S','mv_par01',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '02','Ate o Titulo?'         ,     '',     '','mv_ch02',  'C',       9,       0,      0, 'G',    '',   '',     '',  'S','mv_par02',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '03','Do Prefixo?'           ,     '',     '','mv_ch03',  'C',       3,       0,      0, 'G',    '',   '',     '',  'S','mv_par03',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '04','Ate o Prefixo?'        ,     '',     '','mv_ch04',  'C',       3,       0,      0, 'G',    '',   '',     '',  'S','mv_par04',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '05','Da Natureza?'          ,     '',     '','mv_ch05',  'C',      10,       0,      0, 'G',    '',   '',     '',  'S','mv_par05',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '06','Ate a Natureza?'       ,     '',     '','mv_ch06',  'C',      10,       0,      0, 'G',    '',   '',     '',  'S','mv_par06',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '07','Do Vencimento?'        ,     '',     '','mv_ch07',  'D',      10,       0,      0, 'G',    '',   '',     '',  'S','mv_par07',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '08','Ate o Vencimento?'     ,     '',     '','mv_ch08',  'D',      10,       0,      0, 'G',    '',   '',     '',  'S','mv_par08',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '09','Do Banco?'             ,     '',     '','mv_ch09',  'C',       3,       0,      0, 'G',    '',   '',     '',  'S','mv_par09',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '10','Ate o Banco?'          ,     '',     '','mv_ch10',  'C',       3,       0,      0, 'G',    '',   '',     '',  'S','mv_par10',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '11','Do Fornecedor?'        ,     '',     '','mv_ch11',  'C',       6,       0,      0, 'G',    '',   '',     '',  'S','mv_par11',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '12','Ate o Fornecedor?'     ,     '',     '','mv_ch12',  'C',       6,       0,      0, 'G',    '',   '',     '',  'S','mv_par12',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '13','Da Loja?'              ,     '',     '','mv_ch13',  'C',       2,       0,      0, 'G',    '',   '',     '',  'S','mv_par13',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '14','Ate a Loja?'           ,     '',     '','mv_ch14',  'C',       2,       0,      0, 'G',    '',   '',     '',  'S','mv_par14',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '15','Da Emissão?'           ,     '',     '','mv_ch15',  'D',      10,       0,      0, 'G',    '',   '',     '',  'S','mv_par15',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '16','Ate a Emissão?'        ,     '',     '','mv_ch16',  'D',      10,       0,      0, 'G',    '',   '',     '',  'S','mv_par16',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '17','Da Data Digitacao?'    ,     '',     '','mv_ch17',  'D',      10,       0,      0, 'G',    '',   '',     '',  'S','mv_par17',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '18','Ate a Data Digitacao?' ,     '',     '','mv_ch18',  'D',      10,       0,      0, 'G',    '',   '',     '',  'S','mv_par18',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	//  Assis 11/06/19 - 11:22 - START
	u_xPutSx1( cPerg,  '19','Do Tipo'    			,     '',     '','mv_ch19',  'C',       3,       0,      0, 'G',    '',   '',     '',  'S','mv_par19',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	u_xPutSx1( cPerg,  '20','Ate o Tipo' 			,     '',     '','mv_ch20',  'C',       3,       0,      0, 'G',    '',   '',     '',  'S','mv_par20',    '',      '',      '',    '',    '',      '',      '',    '',      '',      '',    '',      '',      '',    '',      '',      '',        ,        ,        ,   '')
	//  Assis 11/06/19 - 11:22 - END

Return