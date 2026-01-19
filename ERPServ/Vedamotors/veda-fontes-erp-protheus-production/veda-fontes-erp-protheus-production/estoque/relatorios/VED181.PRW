#INCLUDE "Topconn.ch"
#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma   VED181   บAutor  ณ Fabricio Cargnin    บ Data ณ 13/19/2018  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relat๓rio de anแlise de OPs em aberto                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function VED181()  
**********************
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDeclaracao de variaveis                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private oReport  := Nil
Private oSection1	 := Nil
Private cPerg 	 := PadR ("VED181", Len (SX1->X1_GRUPO))
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriacao e apresentacao das perguntas      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

u_xPutSx1(cPerg,"01","Data de?"    ,'','',"mv_ch1","D",08,0,,"G","","","","","mv_par01","","","","","","","","","","","","","","","","")
u_xPutSx1(cPerg,"02","Data ate?"   ,'','',"mv_ch2","D",08,0,,"G","","","","","mv_par02","","","","","","","","","","","","","","","","")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefinicoes/preparacao para impressao      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ReportDef()
oReport:PrintDialog()

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED181    บAutor  ณMicrosiga           บ Data ณ  09/20/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReportDef()
***************************

oReport := TReport():New(cPerg,"Analise de OPs em aberto",cPerg,{|oReport| PrintReport(oReport)},"Analise de OPs em aberto")
oReport:SetLandscape(.T.)

oSection1 := TRSection():New( oReport , "Analise de OPs em aberto", {} )     
TRCell():New( oSection1, "H6_FILIAL"     ,"QRY", 'FILIAL'	   	,PesqPict('SH6',"H6_FILIAL"),TamSX3("H6_FILIAL")[1]+1,,,"LEFT",,"LEFT")
TRCell():New( oSection1, "H6_OP"         ,"QRY", 'OP'	       	,PesqPict('SH6',"H6_OP"),TamSX3("H6_OP")[1]+1,,,"LEFT",,"LEFT")
TRCell():New( oSection1, "G2_OPERAC"     ,"QRY", 'OPERACAO'	   	,PesqPict('SG2',"G2_OPERAC"),TamSX3("G2_OPERAC")[1]+1,,,"LEFT",,"LEFT")
TRCell():New( oSection1, "QTD_PROD"      ,"QRY", 'QTD_PROD'	   	,PesqPict('SC2',"C2_QUANT"),TamSX3("C2_QUANT")[1]+1,,,"RIGHT",,"RIGHT")
TRCell():New( oSection1, "DTA_INI"    	 ,"QRY", 'DT INICIO.'  	,PesqPict('SH6',"H6_DATAINI"),TamSX3("H6_DATAINI")[1]+1,,,"LEFT",,"LEFT")
TRCell():New( oSection1, "DTA_FIM"    	 ,"QRY", 'DT FIM'  		,PesqPict('SH6',"H6_DATAINI"),TamSX3("H6_DATAINI")[1]+1,,,"LEFT",,"LEFT")
TRCell():New( oSection1, "C2_QUANT"      ,"QRY", 'QTD.OP'	   	,PesqPict('SC2',"C2_QUANT"),TamSX3("C2_QUANT")[1]+1,,,"RIGHT",,"RIGHT")
TRCell():New( oSection1, "C2_QUJE"       ,"QRY", 'QTD.ENTREGUE' 	,PesqPict('SC2',"C2_QUJE"),TamSX3("C2_QUJE")[1]+1,,,"RIGHT",,"RIGHT")

TRCell():New( oSection1, "SLD_EMP"       ,"QRY", 'SLD.EMPENHO' 	,PesqPict('SC2',"C2_QUJE"),TamSX3("C2_QUJE")[1]+1,,,"RIGHT",,"RIGHT")
TRCell():New( oSection1, "VLR_EMP"       ,"QRY", 'VLR.EMP.TOTAL' 	,PesqPict('SC2',"C2_QUJE"),TamSX3("C2_QUJE")[1]+1,,,"RIGHT",,"RIGHT")
TRCell():New( oSection1, "VLR_REQ"       ,"QRY", 'VLR.REQUISITADO' 	,PesqPict('SC2',"C2_QUJE"),TamSX3("C2_QUJE")[1]+1,,,"RIGHT",,"RIGHT")


////TRFunction():New(oSection1:Cell("D1_DOC"),,"COUNT",,"Total Registros",/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.) 
////oReport:SetTotalText("TOTAL REGISTROS") 
oReport:SetTotalInLine(.F.)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED181    บAutor  ณMicrosiga           บ Data ณ  09/20/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PrintReport(oReport)
************************************

Local cQuery     := ""

Pergunte(cPerg,.F.)

cQuery += " SELECT H6_FILIAL, H6_OP, H6_PRODUTO, G2_OPERAC, C2_QUANT, C2_QUJE, MIN(H6_DATAINI) DTA_INI, MAX(H6_DATAFIN) DTA_FIM, "
cQuery += " SUM(CASE WHEN H6_OPERAC=G2_OPERAC THEN H6_QTDPROD ELSE 0 END) QTD_PROD,   "
cQuery += " ISNULL((SELECT SUM(D3_CUSTO1) FROM "+RetSqlTab("SD3")+" WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_COD NOT LIKE 'MOD%' AND D3_CF LIKE 'RE%' AND SD3.D_E_L_E_T_<>'*'),0) VLR_REQ,"
cQuery += " ISNULL((SELECT SUM(D4_QTDEORI*B2_CM1) FROM "+RetSqlTab("SD4")+", "+RetSqlTab("SB2")+" WHERE D4_FILIAL=H6_FILIAL AND D4_OP=H6_OP AND D4_COD NOT LIKE 'MOD%' AND  SD4.D_E_L_E_T_<>'*' AND "
cQuery += " 					B2_FILIAL=H6_FILIAL AND B2_COD=D4_COD AND B2_LOCAL=D4_LOCAL AND SD4.D_E_L_E_T_<>'*'),0) VLR_EMP,"
cQuery += " ISNULL((SELECT SUM(D4_QUANT) FROM "+RetSqlTab("SD4")+" WHERE D4_FILIAL=H6_FILIAL AND D4_OP=H6_OP AND D4_COD NOT LIKE 'MOD%' AND  SD4.D_E_L_E_T_<>'*' ),0) SLD_EMP "
cQuery += " FROM "+RetSqlTab("SH6")
cQuery += " INNER JOIN  "+RetSqlTab("SC2")+" ON C2_FILIAL=H6_FILIAL AND C2_NUM=SUBSTRING(H6_OP,1,6) AND "
cQuery += " 					C2_ITEM=SUBSTRING(H6_OP,7,2) AND C2_SEQUEN=SUBSTRING(H6_OP,9,3) AND "
cQuery += " 					C2_DATRF=' ' AND SC2.D_E_L_E_T_<>'*' "
cQuery += " RIGHT JOIN  "+RetSqlTab("SG2")+" ON G2_FILIAL='"+xFilial("SG2")+"' AND G2_PRODUTO=H6_PRODUTO AND  "
cQuery += " 					G2_CODIGO=C2_ROTEIRO AND SG2.D_E_L_E_T_<>'*' "
cQuery += " WHERE "
cQuery += " H6_FILIAL IN ('01','03') AND "
cQuery += " EXISTS (SELECT H6_DTAPONT FROM "+RetSqlName("SH6")+" H62 WHERE H62.H6_FILIAL=SH6.H6_FILIAL AND "
cQuery += " 												H62.H6_OP=SH6.H6_OP AND "
cQuery += " 												H62.H6_DTAPONT BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' AND "
cQuery += " 												H62.D_E_L_E_T_<>'*' ) AND SH6.D_E_L_E_T_<>'*' "
cQuery += " GROUP BY H6_FILIAL, H6_OP, H6_PRODUTO, G2_OPERAC, C2_QUANT, C2_QUJE "
cQuery += " ORDER BY H6_OP, H6_PRODUTO, G2_OPERAC "

If Select("QRY") > 0
	Dbselectarea("QRY")
	QRY->(DbClosearea())
EndIf

dbUseArea(.T.,"TOPCONN",TCGenQRY(,,cQuery),"QRY",.F.,.T.)

TCSetField("QRY","DTA_INI","D")
TCSetField("QRY","DTA_FIM","D")
 
Count to nRec

QRY->(DbGoTop())	

oReport:SetMeter(nRec)
	
oSection1:Init()

cOPAnt:=""

DbSelectArea("QRY")

While QRY->(!Eof())

	oSection1:PrintLine()
	oReport:IncMeter()
	
	QRY->(DbSkip())
   	
   	If cOPAnt<>QRY->H6_OP
	   	cOPAnt:=QRY->H6_OP
   		oReport:SkipLine()
   	Endif

End
oSection1:Finish()
Return Nil
