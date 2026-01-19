#include "protheus.ch"
#include "topconn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED192    บAutor ณFabricio Cargnin     บ Data ณ  11/09/2019 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relat๓rio de diverg๊ncias de integra็ใo SERVITEC x Veda    บฑฑ
ฑฑบ          ณ **** RELATORIO DESENVOLVIDO PARA USO TEMPORมRIO *******    บฑฑ
ฑฑบ          ณ **** COM TABELAS E PARAMETROS FIXOS DAS EMPRESAS 99 E 01***บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED300()
**********************
Local oReport
Local cPerg	:= 'VED300'


fAjusteSx1(cPerg)

Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED183    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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
oReport := TReport():New('VED300',"Relatorio de diverg๊ncias NFs SERVITEC x VedaMotors",'VED300',{|oReport| PrintReport(oReport)},"Relatorio Calculo ICMS ST")
oReport:SetLandscape()	
oReport:SetTotalInLine(.F.)
oSection2 := TRSection():New(oReport,/*Descricao da Sessao*/,{"QRY"},/*Ordem*/)
oSection2:SetHeaderBreak()
oSection2:SetReadOnly()

TRCell():New(oSection2,"TR_TIPO"		,"QRY","Tipo NF"	   		    	,,15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F1_DOC"			,"QRY","Nota Fiscal"	   			,,6,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F1_SERIE"		,"QRY","Serie"	   		         	,,4,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F1_EMISSAO"		,"QRY","Dat.Emissao"	   		    ,,6,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"F1_DTDIGIT"		,"QRY","Dat.Digita็ใo"	   		    ,,6,.F.,/*{|| code-block de impressao }*/)


Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED183    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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
                                     
/////  **** RELATORIO DESENVOLVIDO PARA USO TEMPORมRIO *******    บฑฑ
////// **** COM TABELAS E PARAMETROS FIXOS DAS EMPRESAS 99 E 01***บฑฑ


cQuery := ""
cQuery += " SELECT DISTINCT 'Entrada VedaMotors' AS TR_TIPO,F1_DOC,
cQuery += "                 F1_SERIE,
cQuery += "                 F1_EMISSAO,
cQuery += "                 F1_DTDIGIT 
cQuery += " FROM SF1010 SF1
cQuery += " INNER JOIN SD1010 SD1 ON D1_FILIAL=F1_FILIAL AND D1_DOC=F1_DOC  AND D1_SERIE=F1_SERIE AND D1_FORNECE=F1_FORNECE " 
cQuery += " 			AND D1_SERIE=F1_SERIE AND SD1.D_E_L_E_T_<>'*'
cQuery += " INNER JOIN SF4010 SF4 ON F4_FILIAL=' ' AND F4_CODIGO=D1_TES AND SF4.D_E_L_E_T_<>'*' AND F4_PODER3='D' "
cQuery += " WHERE F1_FILIAL='01'   AND F1_FORNECE='005720'   AND SF1.D_E_L_E_T_<>'*' " 
cQuery += "   AND F1_EMISSAO BETWEEN '"+Dtos(MV_PAR01)+"' AND '"+Dtos(MV_PAR02)+"' "
cQuery += "     AND NOT EXISTS (SELECT F2_DOC      FROM SF2990 SF2      "
cQuery += "     					WHERE F2_FILIAL='01' AND F2_DOC=F1_DOC  AND F2_SERIE=F1_SERIE  AND SF2.D_E_L_E_T_<>'*') "
cQuery += " UNION ALL "
cQuery += " SELECT DISTINCT 'Saida VedaMotors' AS TR_TIPO, F2_DOC, F2_SERIE, F2_EMISSAO, F2_EMISSAO " 
cQuery += " FROM SB6010  "
cQuery += " INNER JOIN SF2010 SF2 ON F2_FILIAL=B6_FILIAL AND F2_DOC=B6_DOC AND F2_SERIE=B6_SERIE AND F2_CLIENTE=B6_CLIFOR AND F2_LOJA=B6_LOJA AND SF2.D_E_L_E_T_<>'*'  " 
cQuery += " INNER JOIN SD2010 SD2 ON D2_FILIAL=B6_FILIAL AND D2_DOC=B6_DOC AND D2_SERIE=B6_SERIE AND D2_CLIENTE=B6_CLIFOR AND D2_LOJA=B6_LOJA AND D2_IDENTB6=B6_IDENT AND SD2.D_E_L_E_T_<>'*'  " 
cQuery += " WHERE  " 
cQuery += "  B6_FILIAL='01' AND B6_CLIFOR='005720' AND B6_SALDO>0 AND B6_PODER3='R' AND SB6010.D_E_L_E_T_<>'*'  "  
cQuery += "  AND F2_EMISSAO BETWEEN '"+Dtos(MV_PAR01)+"' AND '"+Dtos(MV_PAR02)+"' "
cQuery += "  AND NOT EXISTS (SELECT F1_DOC FROM SF1990 SF1 WHERE F1_FILIAL='01' AND F1_DOC=B6_DOC AND F1_SERIE=B6_SERIE AND F1_FORNECE=B6_CLIFOR AND F1_LOJA=B6_LOJA AND SF1.D_E_L_E_T_<>'*')  " 

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"

TCSetField("QRY","F1_EMISSAO","D")
TCSetField("QRY","F1_DTDIGIT","D")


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
ฑฑบPrograma  ณVED300    บAutor  ณFabricio Cargnin    บ Data ณ  11/09/2019 บฑฑ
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

U_XPutSx1(cPerg,"01","Data De"	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Digitacao De"},{""},{""})
U_XPutSx1(cPerg,"02","Data Ate"	,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Digitacao Ate"},{""},{""})


Return
