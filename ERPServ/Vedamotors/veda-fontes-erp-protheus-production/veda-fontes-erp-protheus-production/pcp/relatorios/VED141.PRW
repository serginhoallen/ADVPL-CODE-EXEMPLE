#include "protheus.ch"
#include "topconn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED141    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relat๓rio de acompanhamento de produ็ใo                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED141()
**********************
Local oReport
Local cPerg	:= 'VED141'


fAjusteSx1(cPerg)

Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED141    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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
oReport := TReport():New('VED141',"Relatorio de acompanhamento de produ็ใo",'VED141',{|oReport| PrintReport(oReport)},"Relatorio de acompanhamento de produ็ใo")
//oReport:nFontBody	:= 6 // Define o tamanho da fonte.
//oReport:nLineHeight	:= 50 // Define a altura da linha.
///oReport:nOrientation:=2 //SetPortrait() //SetLansCape()
//รรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรยฟ
//ยณ Sessao 1 (oSection1)                                         ยณ
//ร€รรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรร

//oSection1 := TRSection():New(oReport,/*Descricao da Sessรฃo*/,{"QRY"},/*{Array com as ordens do relatรณrio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
//oSection1:SetLineStyle() //Define a impressao da secao em linha
//oSection1:SetReadOnly()

//TRCell():New(oSection1,"cRecurso"			,"QRY","Recurso",/*Picture*/					,10			,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"cNomeRec"			,"QRY","Nome Recurso"  ,/*Picture*/					,15			,.F.,/*{|| code-block de impressao }*/)

//oSection1:Cell("cReg"  ):SetCellBreak()

//รรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรยฟ
//ยณ Sessao 2 (oSection2)                                         ยณ
//ร€รรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรร
oSection2 := TRSection():New(oReport,/*Descricao da Sessao*/,{"QRY"},/*Ordem*/)
oSection2:SetHeaderBreak()
oSection2:SetReadOnly()

TRCell():New(oSection2,"TR_OP"			,"QRY","OP"	   			,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"C2_PRODUTO"		,"QRY","Cod.Produto"	   	,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"B1_DESC"		,"QRY","Produto"	   	,'@!',20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"C2_QUANT"		,"QRY","Quantidade"	   	,'@E 999,999.99',15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"C2_QUJE"		,"QRY","Qtd.Entregue"  	,'@E 999,999.99',15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"TR_STATUS"		,"QRY","Status"	   			,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"QTD_EMP"		,"QRY","Sld.Empenho"	   	,'@E 999,999.99',15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"QTD_ORI"		,"QRY","Qtd.Empenho"	   	,'@E 999,999.99',15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"C2_EMISSAO"		,"QRY","Emissao"	   	,''/*Picture*/,10,.F.,/*{|| code-block de impressao }*/)


Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED141    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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
cQuery += " SELECT C2_NUM, C2_ITEM, C2_SEQUEN, C2_PRODUTO, B1_DESC, C2_DATRF, C2_EMISSAO, C2_QUANT, C2_QUJE, "
cQuery += " (SELECT SUM(D4_QUANT) FROM "+RetSqlName("SD4")+" WHERE D4_FILIAL=C2_FILIAL AND D4_OP=C2_NUM+C2_ITEM+C2_SEQUEN AND SD4010.D_E_L_E_T_<>'*') QTD_EMP, "
cQuery += " (SELECT SUM(D4_QTDEORI) FROM "+RetSqlName("SD4")+" WHERE D4_FILIAL=C2_FILIAL AND D4_OP=C2_NUM+C2_ITEM+C2_SEQUEN AND SD4010.D_E_L_E_T_<>'*') QTD_ORI, "     
cQuery += " (SELECT COUNT(H6_OP) FROM "+RetSqlName("SH6")+" SH6 WHERE H6_FILIAL='"+xFilial("SH6")+"' AND H6_OP=C2_NUM+C2_ITEM+C2_SEQUEN AND SH6.D_E_L_E_T_<>'*' AND H6_HORAFIN=' ' ) OP_INI "
cQuery += " FROM "+RetSqlName("SC2")+", "+RetSqlName("SB1")
cQuery += " WHERE "
cQuery += " C2_FILIAL='"+xFilial("SC2")+"' AND C2_DATRF=' ' AND "
cQuery += " C2_NUM+C2_ITEM+C2_SEQUEN BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' AND "
cQuery += " C2_EMISSAO BETWEEN '"+dtos(mv_par05)+"' AND '"+dtos(mv_par06)+"' AND "
cQuery += " C2_PRODUTO BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' AND "
cQuery += " B1_FILIAL='"+xFilial("SB1")+"' AND B1_COD=C2_PRODUTO AND "
cQuery += " 	 ( EXISTS (SELECT H6_OP FROM "+RetSqlName("SH6")+" SH6 WHERE H6_FILIAL='"+xFilial("SH6")+"' AND H6_OP=C2_NUM+C2_ITEM+C2_SEQUEN AND SH6.D_E_L_E_T_<>'*') OR
cQuery += " 	 EXISTS (SELECT D3_OP FROM "+RetSqlName("SD3")+" SD3 WHERE D3_FILIAL='"+xFilial("SD3")+"' AND D3_OP=C2_NUM+C2_ITEM+C2_SEQUEN AND SD3.D_E_L_E_T_<>'*') ) AND 
cQuery += " SC2010.D_E_L_E_T_<>'*' AND "
cQuery += " SB1010.D_E_L_E_T_<>'*' "

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"

TCSetField("QRY","C2_DATRF","D")
TCSetField("QRY","C2_EMISSAO","D")

cQuebra := ''

oReport:SetMeter(RecCount())

cQuebra := ""
DbSelectArea("QRY")

oSection2:Init()

While QRY->(!Eof())

	
	If oReport:Cancel()
		Exit
	EndIf
	
	oSection2:Cell("TR_OP"):SetValue(QRY->(C2_NUM+C2_ITEM+C2_SEQUEN))

	If QRY->OP_INI>0
		oSection2:Cell("TR_STATUS"):SetValue("0-OP Iniciada Portal ")
	ElseIf QRY->C2_QUJE<QRY->C2_QUANT
		oSection2:Cell("TR_STATUS"):SetValue("1-Pend.Produ็ใo ")
	ElseIf QRY->QTD_ORI==QRY->QTD_EMP
		oSection2:Cell("TR_STATUS"):SetValue("2-Pend. Baixa de MP ")
	ElseIf (QRY->QTD_ORI)*(0.9)<QRY->QTD_EMP
		oSection2:Cell("TR_STATUS"):SetValue("3-MP Baixada parcial")
	Else
		oSection2:Cell("TR_STATUS"):SetValue("4-Aguardando encerramento")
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
ฑฑบPrograma  ณVED141    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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

PutSx1(cPerg,"01","OP de","","","mv_ch1","C",11,0,1,"G","","SC2","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a OP Incial"},{""},{""})
PutSx1(cPerg,"02","OP Ate","","","mv_ch2","C",11,0,1,"G","","SC2","","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a OP Final"},{""},{""})
PutSx1(cPerg,"03","Produto de","","","mv_ch3","C",15,0,1,"G","","SB1","","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o C๓digo Inicial do Produto"},{""},{""})
PutSx1(cPerg,"04","Produto  Ate","","","mv_ch4","C",15,0,1,"G","","SB1","","","mv_par04","","","","","","","","","","","","","","","","",{"Informe o C๓digo Final do Produto"},{""},{""})
PutSx1(cPerg,"05","Emissao de","","","mv_ch5","D",08,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"Data de Emissao de"},{""},{""})
PutSx1(cPerg,"06","Emissao  Ate","","","mv_ch6","D",08,0,1,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"Data de Emissao ate"},{""},{""})


Return
