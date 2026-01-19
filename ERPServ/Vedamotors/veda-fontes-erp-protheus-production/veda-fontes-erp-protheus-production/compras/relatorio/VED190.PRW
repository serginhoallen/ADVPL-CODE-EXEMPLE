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

User Function VED190()
**********************
Local oReport
Local cPerg	:= 'VED190'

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
Local oSection1
Local oSection2
oReport := TReport():New('VED190',"Relatorio de pedidos de compras pendentes de entrega ",'VED190',{|oReport| PrintReport(oReport)},"Relatorio de Pedidos de compras Pendentes")
oSection2 := TRSection():New(oReport,/*Descricao da Sessao*/,{"QRY"},/*Ordem*/)
oSection2:SetHeaderBreak()
oSection2:SetReadOnly()

TRCell():New(oSection2,"C7_DATPRF"		,"QRY"		,/*Descricao*/,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"C7_NUM"			,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"A2_NOME"		,"QRY"		,/*Descricao*/,/*Picture*/,35,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"C7_PRODUTO"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"B1_DESC"		,"QRY"		,/*Descricao*/,/*Picture*/,35,.F.,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"C7_QUANT"		,"QRY"		,"Quantidade",/*Picture*/,12,.F.,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"C7_QUJE"		,"QRY"		,"Q.Entregue",/*Picture*/,12,.F.,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"SALDO"			,"QRY"		,"Saldo","@E 999,999.99",12,.F.,{|| QRY->(C7_QUANT-C7_QUJE) },,,,,,.F.)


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
cQuery += " SELECT C7_NUM,C7_FORNECE, A2_NOME, C7_PRODUTO, B1_DESC, C7_QUANT, C7_QUJE , C7_DATPRF  "
cQuery += " FROM "+RetSqlTab("SC7")+", "+RetSqlTab("SA2")+", "+RetSqlTab("SB1")+"  "
cQuery += " WHERE "
cQuery += " C7_FILIAL='"+xFilial("SC7")+"' AND "
cQuery += " A2_FILIAL='"+xFilial("SA2")+"' AND "
cQuery += " B1_FILIAL='"+xFilial("SB1")+"' AND "
cQuery += " B1_COD=C7_PRODUTO AND "
cQuery += " A2_COD=C7_FORNECE AND "
cQuery += " A2_LOJA=C7_LOJA AND "
cQuery += " SC7.D_E_L_E_T_<>'*' AND "
cQuery += " SA2.D_E_L_E_T_<>'*' AND "
cQuery += " SB1.D_E_L_E_T_<>'*' AND "
cQuery += " C7_DATPRF BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' AND "
cQuery += " C7_FORNECE BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' AND "
cQuery += " C7_PRODUTO BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' AND "
cQuery += " C7_QUJE<C7_QUANT AND C7_RESIDUO=' ' "
cQuery += " ORDER BY C7_DATPRF, A2_NOME, C7_PRODUTO "

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"

TCSetField("QRY","C7_DATPRF","D",08,0)

cQuebra := ''

oReport:SetMeter(RecCount())

cQuebra := ""
DbSelectArea("QRY")

oSection2:Init()

cFornece:=QRY->A2_NOME

While QRY->(!Eof())

	If oReport:Cancel()
		Exit
	EndIf

	
	oSection2:PrintLine()
	
	QRY->(dbSkip())

	If cFornece<>QRY->A2_NOME
		oReport:SkipLine()
		cFornece:=QRY->A2_NOME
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

U_XPutSx1(cPerg,"01","Entrega De"			,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Entrega De"},{""},{""})
U_XPutSx1(cPerg,"02","Entrega Ate"			,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Entrega Ate"},{""},{""})
U_XPutSx1(cPerg,"03","Fornecedor de"	   		,"","","mv_ch3","C",6,0,1,"G","","SA2","","","mv_par03","","","","","","","","","","","","","","","","",{"Fornecedor de"},{""},{""})
U_XPutSx1(cPerg,"04","Fornecedor Ate"	   		,"","","mv_ch4","C",6,0,1,"G","","SA2","","","mv_par04","","","","","","","","","","","","","","","","",{"Fornecedor Ate"},{""},{""})
U_XPutSx1(cPerg,"05","Produto de    "	   	,"","","mv_ch5","C",15,0,1,"G","","SB1","","","mv_par05","","","","","","","","","","","","","","","","",{"Produto de"},{""},{""})
U_XPutSx1(cPerg,"06","Produto Ate    "	   	,"","","mv_ch6","C",15,0,1,"G","","SB1","","","mv_par06","","","","","","","","","","","","","","","","",{"Produto Ate"},{""},{""})


Return
