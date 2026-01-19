#include "protheus.ch"
#include "topconn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED188    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relat๓rio de tabela de pre็os de compras                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED188()
**********************
Local oReport
Local cPerg	:= 'VED188'


fAjusteSx1(cPerg)

Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED188    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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
oReport := TReport():New('VED188',"Relatorio de tabela de pre็os de compras",'VED188',{|oReport| PrintReport(oReport)},"Relatorio de Tabela de Pre็os")
oSection2 := TRSection():New(oReport,/*Descricao da Sessao*/,{"QRY"},/*Ordem*/)
oSection2:SetHeaderBreak()
oSection2:SetReadOnly()

TRCell():New(oSection2,"AIA_CODTAB"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"AIA_DESCRI"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"AIA_DATDE"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"AIA_DATATE"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

TRCell():New(oSection2,"AIB_CODPRO"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"B1_DESC"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"B1_GRUPO"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"AIB_QTDLOT"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oSection2,"AIB_PRCCOM"		,"QRY"		,/*Descricao*/,/*Picture*/,/*nTAM*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)

////AIA_CODTAB, AIA_DATDE,AIA_DATATE, AIA_DESCRI, AIB_CODPRO, B1_DESC,B1_GRUPO, AIB_QTDLOT,AIB_PRCCOM

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED188    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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
cQuery += " SELECT AIA_CODTAB, AIA_DATDE,AIA_DATATE, AIA_DESCRI, AIB_CODPRO, B1_DESC,B1_GRUPO, AIB_QTDLOT,AIB_PRCCOM  "
cQuery += " FROM "+RetSqlName("AIA")+" AIA "
cQuery += "		INNER JOIN "+RetSqlName("AIB")+" AIB ON AIB_FILIAL='"+xFilial("AIB")+"' AND AIA_FILIAL=AIB_FILIAL AND AIA_CODTAB=AIB_CODTAB AND AIA_CODFOR=AIB_CODFOR AND AIA_LOJFOR=AIB_LOJFOR AND AIB.D_E_L_E_T_<>'*' "
cQuery += "		INNER JOIN "+RetSqlName("SB1")+" SB1 ON B1_FILIAL='"+xFilial("SB1")+"' AND B1_COD=AIB_CODPRO AND SB1.D_E_L_E_T_<>'*' "
cQuery += " WHERE
cQuery += " 	AIA_FILIAL='"+xFilial("AIA")+"'  AND AIB.D_E_L_E_T_<>'*' AND "
cQuery += " 	AIA_DATDE BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' AND "
cQuery += " 	AIA_DATATE BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' AND "
cQuery += " 	AIA_CODTAB BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' AND "
cQuery += " 	AIA_CODFOR BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' AND "
cQuery += " 	AIB_CODPRO BETWEEN '"+mv_par09+"' AND '"+mv_par10+"'  "
cQuery += " ORDER BY AIA_CODFOR, AIA_LOJFOR, AIA_CODTAB, AIB_ITEM  "

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"

TCSetField("QRY","AIA_DATDE","D")
TCSetField("QRY","AIA_DATATE","D")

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
ฑฑบPrograma  ณVED188    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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

U_XPutSx1(cPerg,"01","Vigencia Inicial De"	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Vigencia Inicial De"},{""},{""})
U_XPutSx1(cPerg,"02","Vigencia Inicial Ate"	,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Vigencia Inicial Ate"},{""},{""})
U_XPutSx1(cPerg,"03","Vigencia Final De"	,"","","mv_ch3","D",8,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Vigencia Final De"},{""},{""})
U_XPutSx1(cPerg,"04","Vigencia Final Ate"	,"","","mv_ch4","D",8,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Vigencia Final Ate"},{""},{""})
U_XPutSx1(cPerg,"05","Tabela de"			,"","","mv_ch5","C",6,0,1,"G","","AIA","","","mv_par05","","","","","","","","","","","","","","","","",{"Tabela De"},{""},{""})
U_XPutSx1(cPerg,"06","Tabela ate"	   		,"","","mv_ch6","C",6,0,1,"G","","AIA","","","mv_par06","","","","","","","","","","","","","","","","",{"Tabela Ate"},{""},{""})
U_XPutSx1(cPerg,"07","Fornecedor de"	   	,"","","mv_ch7","C",6,0,1,"G","","SA2","","","mv_par07","","","","","","","","","","","","","","","","",{"Tabela Ate"},{""},{""})
U_XPutSx1(cPerg,"08","Fornecedor Ate"	   	,"","","mv_ch8","C",6,0,1,"G","","SA2","","","mv_par08","","","","","","","","","","","","","","","","",{"Tabela Ate"},{""},{""})
U_XPutSx1(cPerg,"09","Produto de    "	   	,"","","mv_ch9","C",15,0,1,"G","","SB1","","","mv_par09","","","","","","","","","","","","","","","","",{"Tabela Ate"},{""},{""})
U_XPutSx1(cPerg,"10","Produto Ate    "	   	,"","","mv_cha","C",15,0,1,"G","","SB1","","","mv_par10","","","","","","","","","","","","","","","","",{"Tabela Ate"},{""},{""})


Return
