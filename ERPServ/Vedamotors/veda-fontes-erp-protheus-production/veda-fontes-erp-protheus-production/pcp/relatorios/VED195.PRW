#include "protheus.ch"
#include "topconn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED190    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relat๓rio de tabela de pedidos pendentes de produ็ใo       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED195()
**********************
Local oReport
Local cPerg	:= 'VED195'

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
ฑฑบPrograma  ณVED190    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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
//Local oSection1
Local oSection2
oReport := TReport():New('VED190',"Relat๓rio Confer๊ncia Inventแrio Cํclico",'VED195',{|oReport| PrintReport(oReport)},"Relatorio Conferencia Inventario Ciclico")
oSection2 := TRSection():New(oReport,/*Descricao da Sessao*/,{"QRY"},/*Ordem*/)
oSection2:SetHeaderBreak()
oSection2:SetReadOnly()

//TRCell():New(oSection2,"C7_DATPRF"		,"QRY"		,/*Descricao*/,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"B1_COD"			,"QRY"		,/*Descricao*/,/*Picture*/,19,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"B1_DESC"		,"QRY"		,/*Descricao*/,/*Picture*/,45,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"B2_QATU"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"B2_RESERVA"		,"QRY"		,/*Descricao*/,/*Picture*/,6,.F.,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"QTD_SEPARADO"		,"QRY"		,"Qtd. Bipado",/*Picture*/,12,.F.,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"B2_LOCAL"		,"QRY"		,"Armazem",/*Picture*/,4,.F.,/*{|| code-block de impressao }*/,,,,,,.F.) 
TRCell():New(oSection2,"cPedido"		,""		,"Pedidos Saldo Reserva","@!"/*Picture*/,100,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"cPedLib"		,""		,"Pedidos em Separa็ใo","@!"/*Picture*/,100,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection2,"cPedido2"		,""		,"Pedidos Reservado","@!"/*Picture*/,100,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection2,"SALDO"			,"QRY"		,"Saldo","@E 999,999.99",12,.F.,{|| QRY->(C7_QUANT-C7_QUJE) },,,,,,.F.)


Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED190    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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


cQuery := "" 

cQuery += "SELECT     B1_COD,"
cQuery += "           B1_DESC," 
cQuery += "   (SELECT SUM(Z06_QTLIB) FROM "+RetSqlTab("Z06")+""
cQuery += "           WHERE Z06_NF = ' '"
cQuery += "           AND Z06.D_E_L_E_T_ =' '"
cQuery += "           AND Z06_FILIAL = '"+xFilial("Z06")+"'" 
cQuery += "		   AND B1_COD = Z06_PRODUT"
cQuery += "		   GROUP BY Z06_PRODUT)AS QTD_SEPARADO,"
cQuery += "SUM(B2_QATU) AS B2_QATU, SUM(B2_RESERVA) AS B2_RESERVA, B2_LOCAL "

cQuery += "FROM  "+RetSqlTab("SB1")+", "+RetSqlTab("SB2")+" " 
cQuery += "WHERE " 
cQuery += " B1_FILIAL='"+xFilial("SB1")+"' AND B2_FILIAL='"+xFilial("SB2")+"' AND SB1.D_E_L_E_T_ = ' ' AND SB2.D_E_L_E_T_ =' ' AND B1_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
cQuery += " AND B1_TIPO IN ('PA','ME') AND B2_QATU >0 AND B2_COD = B1_COD AND B1_LOCPAD = B2_LOCAL  " 
cQuery += " GROUP BY B2_COD,B1_DESC, B1_COD, B2_LOCAL" 

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

///cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"

//TCSetField("QRY","B1_COD","D",08,0)

cQuebra := ''

oReport:SetMeter(RecCount())

cQuebra := ""
DbSelectArea("QRY")

oSection2:Init()

cFornece:=QRY->B1_COD

While QRY->(!Eof())

	If oReport:Cancel()
		Exit
	EndIf

	cQuery := "      SELECT DISTINCT C9_PEDIDO 
	cQuery += "           FROM " +RetSqlTab("SC9")
	cQuery += "           WHERE  C9_FILIAL = '"+xFilial("SC9")+"'  AND C9_NFISCAL = ' ' "
	cQuery += "           AND D_E_L_E_T_ =' ' AND C9_BLEST=' '  "
	cQuery += "           AND C9_PRODUTO ='"+QRY->B1_COD+"'  "       

	If Select("QRY2") > 0
		dbSelectARea("QRY2")
		dbCloseArea()
	Endif

	TCQUERY cQuery NEW ALIAS "QRY2"

	cPedAux:=""

	While QRY2->(!Eof()) 
	    cPedAux+=QRY2->C9_PEDIDO+","   
		QRY2->(DBSkip())
	End

	oSection2:Cell("cPedido"):SetValue(cPedAux)
	///cQuery := ChangeQuery(cQuery)

	cQuery := "      SELECT DISTINCT C9_PEDIDO 
	cQuery += "           FROM " +RetSqlTab("SC9")
	cQuery += "           WHERE  C9_FILIAL = '"+xFilial("SC9")+"'  AND C9_NFISCAL = ' ' "
	cQuery += "           AND D_E_L_E_T_ =' ' AND C9_BLEST=' '  "
	cQuery += "           AND C9_PRODUTO ='"+QRY->B1_COD+"'  "       
	cQuery += "           AND EXISTS (SELECT TOP 1 Z06_PRODUT FROM  " +RetSqlTab("Z06")+" WHERE "+RetSqlCond("Z06")+" AND Z06_PRODUT=C9_PRODUTO AND Z06_PEDIDO=C9_PEDIDO)"
	

	If Select("QRY2") > 0
		dbSelectARea("QRY2")
		dbCloseArea()
	Endif

	TCQUERY cQuery NEW ALIAS "QRY2"

	cPedAux2:=""

	While QRY2->(!Eof()) 
        cPedAux2+=QRY2->C9_PEDIDO+","   
		QRY2->(DBSkip())
	End                           +

	oSection2:Cell("cPedLib"):SetValue(cPedAux2)
	
	oSection2:PrintLine()
	
	QRY->(dbSkip())

	If cFornece<>QRY->B1_COD
		oReport:SkipLine()
		cFornece:=QRY->B1_COD
	Endif	

End

oSection2:Finish()

oReport:IncMeter()


Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED190    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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

//U_XPutSx1(cPerg,"01","Entrega De"			,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Entrega De"},{""},{""})
//U_XPutSx1(cPerg,"02","Entrega Ate"			,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Entrega Ate"},{""},{""})
//U_XPutSx1(cPerg,"03","Fornecedor de"	   		,"","","mv_ch3","C",6,0,1,"G","","SA2","","","mv_par03","","","","","","","","","","","","","","","","",{"Fornecedor de"},{""},{""})
//U_XPutSx1(cPerg,"04","Fornecedor Ate"	   		,"","","mv_ch4","C",6,0,1,"G","","SA2","","","mv_par04","","","","","","","","","","","","","","","","",{"Fornecedor Ate"},{""},{""})
U_XPutSx1(cPerg,"01","Produto de    "	   	,"","","mv_ch1","C",15,0,1,"G","","SB1","","","mv_par05","","","","","","","","","","","","","","","","",{"Produto de"},{""},{""})
U_XPutSx1(cPerg,"02","Produto Ate    "	   	,"","","mv_ch2","C",15,0,1,"G","","SB1","","","mv_par06","","","","","","","","","","","","","","","","",{"Produto Ate"},{""},{""})


Return
