#include "protheus.ch"
#include "topconn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED187    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relat๓rio de acompanhamento de entregas                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED187()
**********************
Local oReport
Local cPerg	:= 'VED187'


fAjusteSx1(cPerg)

Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED187    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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
oReport := TReport():New('VED187',"Relatorio de OPS em aberto",'VED187',{|oReport| PrintReport(oReport)},"Relatorio de OPs em aberto")
oSection2 := TRSection():New(oReport,/*Descricao da Sessao*/,{"QRY"},/*Ordem*/)
oSection2:SetHeaderBreak()
oSection2:SetReadOnly()

TRCell():New(oSection2,"TR_OP"			,"QRY","OP"	,/*Picture*/,13,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"C2_PRODUTO"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"TR_NOMECLI"		,""			,"Nome Cliente","@!"/*Picture*/,15,/*lPixel*/,{|| cNomeCli },,,,,,.F.)
TRCell():New(oSection2,"C2_EMISSAO"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"C2_QUANT"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"C2_QUJE"		,"QRY"		,"Qtd.Entregue",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"G2_OPERAC"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"G2_RECURSO"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"H6_QTDPROD"		,"QRY"		,"Qtd.Operacao",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"H6_QTDPERD"		,"QRY"		,"Perda Operacao",/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"D4_QUANT"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)


Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED187    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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
cQuery += " SELECT C2_NUM+C2_ITEM+C2_SEQUEN TR_OP, C2_PRODUTO, C2_QUANT, C2_QUJE, C2_EMISSAO, G2_OPERAC, C2_DATRF, G2_RECURSO, C2_PEDIDO, C2_CLIENTE, C2_CLIENT2,  "
cQuery += " 	ISNULL(( SELECT SUM(H6_QTDPROD) FROM "+RetSqlName("SH6")+" WHERE H6_FILIAL=C2_FILIAL AND H6_OP=C2_NUM+C2_ITEM+C2_SEQUEN AND H6_OPERAC=G2_OPERAC AND SH6010.D_E_L_E_T_<>'*'),0) H6_QTDPROD,"
cQuery += " 	ISNULL(( SELECT SUM(H6_QTDPERD) FROM "+RetSqlName("SH6")+" WHERE H6_FILIAL=C2_FILIAL AND H6_OP=C2_NUM+C2_ITEM+C2_SEQUEN AND H6_OPERAC=G2_OPERAC AND SH6010.D_E_L_E_T_<>'*'),0) H6_QTDPERD,"
cQuery += " 	ISNULL(( SELECT SUM(D4_QUANT) FROM "+RetSqlName("SD4")+" WHERE D4_FILIAL=C2_FILIAL AND D4_OP=C2_NUM+C2_ITEM+C2_SEQUEN AND SD4010.D_E_L_E_T_<>'*'),0) D4_QUANT "
cQuery += " FROM "+RetSqlName("SC2")
cQuery += "		INNER JOIN "+RetSqlName("SB1")+" ON B1_FILIAL='"+xFilial("SB1")+"' AND B1_COD=C2_PRODUTO AND SB1010.D_E_L_E_T_<>'*' "
cQuery += "		INNER JOIN "+RetSqlName("SG2")+" ON G2_FILIAL='"+xFilial("SG2")+"' AND G2_PRODUTO=B1_COD AND G2_CODIGO=(CASE WHEN C2_ROTEIRO=' ' THEN '01' ELSE C2_ROTEIRO END) AND SG2010.D_E_L_E_T_<>'*' "
cQuery += " WHERE
cQuery += " 	C2_FILIAL='"+xFilial("SC2")+"' AND C2_DATRF=' ' AND "
cQuery += " 	C2_NUM BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' AND "
cQuery += " 	C2_NUM+C2_ITEM+C2_SEQUEN BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' AND "
cQuery += " 	C2_EMISSAO BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' AND "
cQuery += " 	C2_DATPRF BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' AND "
cQuery += " 	SC2010.D_E_L_E_T_<>'*' " 
cQuery += " ORDER BY C2_NUM, C2_ITEM, C2_SEQUEN  "

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"

TCSetField("QRY","C2_EMISSAO","D")
TCSetField("QRY","C2_DATRF","D")

cQuebra := ''

oReport:SetMeter(RecCount())

cQuebra := ""
DbSelectArea("QRY")

oSection2:Init()

While QRY->(!Eof())

	cNomeCli:=""
	If oReport:Cancel()
		Exit
	EndIf

	If !Empty(QRY->C2_CLIENTE)  //// Cliente indicado na OP
	     SA1->(DBSetOrder(1))
	     If SA1->(DBSeek(xFilial("SA1")+QRY->(C2_CLIENTE+C2_LOJA))) 
				cNomeCli:=SA1->A1_NOME
	     Endif
	ElseIf !Empty(QRY->C2_CLIENT2)  //// Cliente indicado na OP
	     SA1->(DBSetOrder(1))
	     If SA1->(DBSeek(xFilial("SA1")+QRY->C2_CLIENT2)) 
				cNomeCli:=SA1->A1_NOME
	     Endif
	ElseIf !Empty(QRY->C2_PEDIDO) /// Cliente do pedido
	     SA1->(DBSetOrder(1))
	     SC5->(DBSetOrder(1))
	     If SC5->(DBSeek(xFilial("SC5")+QRY->C2_PEDIDO))
		     If SA1->(DBSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI))
				cNomeCli:=SA1->A1_NOME
		     Endif
	     Endif
	Endif
	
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
ฑฑบPrograma  ณVED187    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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

U_XPutSx1(cPerg,"01","Emissao De"	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Emissao De"},{""},{""})
U_XPutSx1(cPerg,"02","Emissao Ate"	,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Emissao De"},{""},{""})
U_XPutSx1(cPerg,"03","Entrega De"	,"","","mv_ch3","D",8,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Emissao De"},{""},{""})
U_XPutSx1(cPerg,"04","Entrega Ate"	,"","","mv_ch4","D",8,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Emissao De"},{""},{""})
U_XPutSx1(cPerg,"05","OP de"		,"","","mv_ch5","C",13,0,1,"G","","SC2","","","mv_par05","","","","","","","","","","","","","","","","",{"Cliente De"},{""},{""})
U_XPutSx1(cPerg,"06","OP ate"		,"","","mv_ch6","C",13,0,1,"G","","SC2","","","mv_par06","","","","","","","","","","","","","","","","",{"Cliente De"},{""},{""})


Return
