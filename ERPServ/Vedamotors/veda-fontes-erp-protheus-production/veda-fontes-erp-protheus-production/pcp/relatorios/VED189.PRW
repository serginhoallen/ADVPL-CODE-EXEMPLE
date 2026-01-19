#include "protheus.ch"
#include "topconn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED189    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relat๓rio de tabela de pedidos pendentes de produ็ใo       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED189()

	Local oReport
	Local cPerg	:= 'VED189'

	'
	fAjusteSx1(cPerg)

	Pergunte(cPerg,.F.)

	oReport := ReportDef()
	oReport:PrintDialog()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED189    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReportDef()
	Local oReport
	Local oSection1
	Local oSection2
	oReport := TReport():New('VED189',"Relatorio de tabela de pedidos pendentes de produ็ใo",'VED189',{|oReport| PrintReport(oReport)},"Relatorio de Pedidos Pendentes da Produ็ใo")
	oSection2 := TRSection():New(oReport,/*Descricao da Sessao*/,{"QRY"},/*Ordem*/)
	oSection2:SetHeaderBreak()
	oSection2:SetReadOnly()

	TRCell():New(oSection2,"C9_PRODUTO"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"B1_DESC"		,"QRY"		,/*Descricao*/,/*Picture*/,50,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,"B1_GRUPO"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,"C9_QTDLIB"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,"B2_QATU"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,"B2_RESERVA"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,"DISPONIVEL"		,"QRY"		,"Saldo Disponivel",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,"PRODUZIR"		,"QRY"		,"Saldo Produzir",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,"COD_RECURSO"	,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,"RECURSO"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED189    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera relat๓rio                                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PrintReport(oReport)
	Local oSection2 := oReport:Section(1)
	
	cQuery := " WITH saldo_stagging AS ( "
	cQuery += " 	SELECT "
	cQuery += " 		LTRIM(RTRIM(B2_COD)) AS B2_COD "
	cQuery += " 		, COALESCE(B2_QATU, 0) B2_QATU "
	cQuery += " 	FROM "+RetSqlName("SB2")+" "
	cQuery += " 	WHERE B2_LOCAL = '11' "
	cQuery += " 	AND D_E_L_E_T_ <> '*' "
	cQuery += " ) "

	cQuery += " , calculo_padrao AS ( "
	cQuery += " 	SELECT "
	cQuery += " 		C9_PRODUTO "
	cQuery += " 		,B1_DESC "
	cQuery += " 		,B1_GRUPO "
	cQuery += " 		,SUM(C9_QTDLIB) C9_QTDLIB "
	cQuery += " 		,B2_QATU  "
	cQuery += " 		,B2_RESERVA "
	cQuery += " 		, CASE WHEN B1_TIPO <> 'ME' THEN (SELECT TOP 1 H1_CODIGO FROM "+RetSqlName("SG2")+" G2 (NOLOCK) INNER JOIN SH1010 H1 ON H1_CODIGO=G2_RECURSO WHERE G2.D_E_L_E_T_ = ' ' AND H1.D_E_L_E_T_ = ' ' AND G2_OPERAC LIKE 'X%' AND G2.G2_PRODUTO=C9_PRODUTO AND G2_CODIGO = B1_OPERPAD GROUP BY H1_CODIGO) WHEN B1_TIPO = 'ME' THEN 'ME' END COD_RECURSO "
	cQuery += " 		, CASE WHEN B1_TIPO <> 'ME' THEN (SELECT TOP 1 H1_DESCRI FROM "+RetSqlName("SG2")+" G2 (NOLOCK) INNER JOIN SH1010 H1 ON H1_CODIGO=G2_RECURSO WHERE G2.D_E_L_E_T_ = ' ' AND H1.D_E_L_E_T_ = ' ' AND G2_OPERAC LIKE 'X%' AND G2.G2_PRODUTO=C9_PRODUTO AND G2_CODIGO = B1_OPERPAD  GROUP BY H1_DESCRI)WHEN B1_TIPO  = 'ME' THEN 'PRODUTO ME' ELSE  'VER' END RECURSO "
	cQuery += " FROM "+RetSqlName("SC9")+"  (NOLOCK) "
	cQuery += " INNER JOIN "+RetSqlName("SB2")+" SB2 (NOLOCK) "
	cQuery += " 	ON B2_FILIAL=C9_FILIAL  "
	cQuery += " 	AND B2_COD=C9_PRODUTO  "
	cQuery += " 	AND B2_LOCAL=C9_LOCAL  "
	cQuery += " 	AND SB2.D_E_L_E_T_<>'*'  "
	cQuery += " INNER JOIN "+RetSqlName("SC6")+" SC6 (NOLOCK) "
	cQuery += " 	ON C6_FILIAL=C9_FILIAL  "
	cQuery += " 	AND C6_NUM=C9_PEDIDO  "
	cQuery += " 	AND C6_ITEM=C9_ITEM  "
	cQuery += " 	AND SC6.D_E_L_E_T_<>'*'  	 "
	cQuery += " INNER JOIN "+RetSqlName("SF4")+" SF4 (NOLOCK)   "
	cQuery += " 	ON F4_FILIAL = '  '  "
	cQuery += " 	AND F4_CODIGO=C6_TES  "
	cQuery += " 	AND F4_ESTOQUE='S'  "
	cQuery += " 	AND SF4.D_E_L_E_T_<>'*'   	 "
	cQuery += " INNER JOIN "+RetSqlName("SB1")+" SB1 (NOLOCK)   "
	cQuery += " 	ON B1_FILIAL='  '  "
	cQuery += " 	AND B1_COD=C9_PRODUTO  "
	cQuery += " 	AND SB1.D_E_L_E_T_<>'*'  "
	cQuery += " INNER JOIN "+RetSqlName("SC5")+" SC5 (NOLOCK) "
	cQuery += " 	ON C5_FILIAL=C9_FILIAL  "
	cQuery += " 	AND C5_NUM=C9_PEDIDO   "
	cQuery += " 	AND SC5.D_E_L_E_T_<>'*'  "
	cQuery += " INNER JOIN "+RetSqlName("SA1")+" SA1 (NOLOCK) "
	cQuery += " 	ON A1_FILIAL='  '  "
	cQuery += " 	AND A1_COD=C5_CLIENTE  "
	cQuery += " 	AND A1_LOJA=C5_LOJACLI  "
	cQuery += " 	AND SA1.D_E_L_E_T_<>'*'   "
	cQuery += " INNER JOIN "+RetSqlName("SX5")+" SX5 (NOLOCK)  "
	cQuery += " 	ON X5_FILIAL='01'   "
	cQuery += " 	AND X5_TABELA='ZY'  "
	cQuery += " 	AND X5_DESCSPA=A1_CTAREC  "
	cQuery += " 	AND X5_CHAVE BETWEEN '"+mv_par08+"' AND '"+mv_par09+"'  "
	cQuery += " 	AND SX5.D_E_L_E_T_<>'*'   "
	cQuery += " WHERE C9_FILIAL='01'  "
	cQuery += " 	AND C9_BLEST<>' '  "
	cQuery += " 	AND C9_NFISCAL=' '  "
	cQuery += " 	AND C9_BLCRED=' '  "
	cQuery += " 	AND C6_ENTREG BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'  "
	cQuery += " 	AND C6_CLI BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'  "
	cQuery += " 	AND C6_PRODUTO BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'  "
	cQuery += " 	AND SC9010.D_E_L_E_T_<>'*'      "
	cQuery += " 	GROUP BY  "
	cQuery += " 		C9_PRODUTO "
	cQuery += " 		, B1_DESC "
	cQuery += " 		, B2_QATU "
	cQuery += " 		, B2_RESERVA "
	cQuery += " 		, B2_SALPEDI "
	cQuery += " 		, B1_OPERPAD "
	cQuery += " 		, B1_TIPO "
	cQuery += " 		, B1_GRUPO "
	cQuery += " ) "

	cQuery += " SELECT "
	cQuery += " 	LTRIM(RTRIM(calculo_padrao.C9_PRODUTO)) AS C9_PRODUTO "
	cQuery += " 	, LTRIM(RTRIM(calculo_padrao.B1_DESC)) AS B1_DESC "
	cQuery += " 	, calculo_padrao.B1_GRUPO AS B1_GRUPO "
	cQuery += " 	, calculo_padrao.C9_QTDLIB AS C9_QTDLIB "
	cQuery += " 	, calculo_padrao.B2_RESERVA AS B2_RESERVA "
	cQuery += " 	, (SUM(calculo_padrao.B2_QATU) + SUM(COALESCE(saldo_stagging.B2_QATU, 0))) B2_QATU "
	cQuery += " 	, ((SUM(calculo_padrao.B2_QATU) + SUM(COALESCE(saldo_stagging.B2_QATU, 0))) - B2_RESERVA) AS DISPONIVEL "
	cQuery += " 	, ((SUM(calculo_padrao.B2_QATU) + SUM(COALESCE(saldo_stagging.B2_QATU, 0))) - B2_RESERVA) - (SUM(C9_QTDLIB)) AS PRODUZIR "
	cQuery += " 	, calculo_padrao.COD_RECURSO "
	cQuery += " 	, calculo_padrao.RECURSO "
	cQuery += " FROM calculo_padrao "
	cQuery += " LEFT JOIN saldo_stagging "
	cQuery += " 	ON calculo_padrao.C9_PRODUTO = saldo_stagging.B2_COD "
	cQuery += " GROUP BY  "
	cQuery += " 	calculo_padrao.C9_PRODUTO "
	cQuery += " 	, calculo_padrao.B1_DESC "
	cQuery += " 	, calculo_padrao.B1_GRUPO "
	cQuery += " 	, calculo_padrao.C9_QTDLIB "
	cQuery += " 	, calculo_padrao.B2_RESERVA "
	cQuery += " 	, calculo_padrao.COD_RECURSO "
	cQuery += " 	, calculo_padrao.RECURSO "
	cQuery += " HAVING ((SUM(calculo_padrao.B2_QATU) + SUM(COALESCE(saldo_stagging.B2_QATU, 0))) - B2_RESERVA) - (SUM(C9_QTDLIB)) < 0 "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	TCQUERY cQuery NEW ALIAS "QRY"

	cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRY")

	oSection2:Init()

	While QRY->(!Eof())

		If oReport:Cancel()
			Exit
		EndIf


		oSection2:PrintLine()

		QRY->(dbSkip())

	End

	oSection2:Finish()

	oReport:IncMeter()


Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED189    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConfigura็ใo das perguntas do relat๓rio                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fAjusteSx1(cPerg)
	**********************************

	U_XPutSx1(cPerg,"01","Entrega De"			,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Entrega De"},{""},{""})
	U_XPutSx1(cPerg,"02","Entrega Ate"			,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Entrega Ate"},{""},{""})
	U_XPutSx1(cPerg,"03","Cliente de"	   		,"","","mv_ch3","C",6,0,1,"G","","SA1","","","mv_par03","","","","","","","","","","","","","","","","",{"Cliente de"},{""},{""})
	U_XPutSx1(cPerg,"04","Cliente Ate"	   		,"","","mv_ch4","C",6,0,1,"G","","SA1","","","mv_par04","","","","","","","","","","","","","","","","",{"Cliente Ate"},{""},{""})
	U_XPutSx1(cPerg,"05","Produto de    "	   	,"","","mv_ch5","C",15,0,1,"G","","SB1","","","mv_par05","","","","","","","","","","","","","","","","",{"Produto de"},{""},{""})
	U_XPutSx1(cPerg,"06","Produto Ate    "	   	,"","","mv_ch6","C",15,0,1,"G","","SB1","","","mv_par06","","","","","","","","","","","","","","","","",{"Produto Ate"},{""},{""})
	U_xPutSx1(cPerg,"07","Filtro Saldo"			,"","","mv_ch1","N",01,0,1,"C","",""	,"","","mv_par07","Sem Saldo","","","","Sem Saldo e sem OP","","","Sem Filtro (Todos)","","","","","","","","",{"Define se lista pedidos com"},{"produtos importados"},{"Sem Filtro=Mostra TODOS os pedidos"})
	U_xPutSx1(cPerg,"08","Mercado de Venda De"	,"","","mv_ch8","C",06,0,1,"G","","ZY","","","mv_par08","","","","","","","","","","","","","","","","",{"Informe o Mercado Inicial "},{""},{""})
	U_xPutSx1(cPerg,"09","Mercado de Venda Ate"	,"","","mv_ch9","C",06,0,1,"G","","ZY","","","mv_par09","","","","","","","","","","","","","","","","",{"Informe o Mercado Final"},{""},{""})


Return
