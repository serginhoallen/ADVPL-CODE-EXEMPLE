#include "protheus.ch"
#include "topconn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED140    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relat๓rio de acompanhamento de produ็ใo                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED140()
**********************
Local oReport
Local cPerg	:= 'VED140'


fAjusteSx1(cPerg)

Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED140    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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
oReport := TReport():New('VED140',"Relatorio de acompanhamento de produ็ใo",'VED140',{|oReport| PrintReport(oReport)},"Relatorio de acompanhamento de produ็ใo")
//oReport:nFontBody	:= 9 // Define o tamanho da fonte.
///oReport:nLineHeight	:= 50 // Define a altura da linha.
///oReport:nOrientation:=2 //SetPortrait() //SetLansCape()
//รรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรยฟ
//ยณ Sessao 1 (oSection1)                                         ยณ
//ร€รรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรร
oSection1 := TRSection():New(oReport,/*Descricao da Sessรฃo*/,{"QRY"},/*{Array com as ordens do relatรณrio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oSection1:SetLineStyle() //Define a impressao da secao em linha
oSection1:SetReadOnly()

TRCell():New(oSection1,"cRecurso"			,"QRY","Recurso",/*Picture*/					,10			,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cNomeRec"			,"QRY","Nome Recurso"  ,/*Picture*/					,15			,.F.,/*{|| code-block de impressao }*/)

//oSection1:Cell("cReg"  ):SetCellBreak()

//รรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรยฟ
//ยณ Sessao 2 (oSection2)                                         ยณ
//ร€รรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรรร
oSection2 := TRSection():New(oSection1,/*Descricao da Sessao*/,{"QRY"},/*Ordem*/)
oSection2:SetHeaderBreak()
oSection2:SetReadOnly()

///TRCell():New(oSection1, "B1_FILIAL"	, "QRY", 'FILIAL'	,PesqPict('SB1',"B1_FILIAL"),TamSX3("B1_FILIAL")[1]+1,/*lPixel*/,/*{|| code-block de impressao }*/)

TRCell():New(oSection2,"C2_NUM"			,"QRY","OP"	   			,/*Picture*/,15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"C2_PRODUTO"		,"QRY","Produto"	   	,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"C2_QUANT"		,"QRY","Quantidade"	   	,'@E 999,999.99',20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"C2_QUJE"		,"QRY","Qtd.Entregue"  	,'@E 999,999.99',20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"C2_UM"			,"QRY","UM"	   			,/*Picture*/,4,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"C2_EMISSAO"		,"QRY","Emissao"	   	,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"C2_NOMCLI"		,"QRY","Cliente"	   	,/*Picture*/,15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"C2_SIT"			,"QRY","SIT"	   		,/*Picture*/,6,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"B2_QATU"		,"QRY","Saldo.Est."	   	,'@E 99,999,999.99',15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"DISPONIVEL"		,"QRY","Disponivel"	   	,'@E 99,999,999.99',15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"G2_OPERAC"		,"QRY","Oper."	   		,/*Picture*/,4,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"B1_EMIN"		,"QRY","Pto.Pedido"	   	,'@E 999,999.99',15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"B1_CODCART"		,"QRY","Cod.Cartela"	,/*Picture*/,15,.F.,/*{|| code-block de impressao }*/)

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED140    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)


cQuery := "SELECT * FROM ("
cQuery += " SELECT C2_NUM, C2_PRODUTO, C2_QUANT, C2_UM, C2_EMISSAO, C2_DATRF, C2_QUJE, C2_DTPRO, C2_NOMCLI, C2_PEDV2, C2_SIT,   G2_RECURSO,     B1_EMIN, B1_CODCART,    H1_DESCRI, G2_OPERAC,  "  
cQuery += "  SUM(B2_QATU) B2_QATU , SUM(B2_QEMP) B2_QEMP, SUM(B2_RESERVA) B2_RESERVA , SUM(B2_QPEDVEN) B2_QPEDVEN "    
cQuery += " FROM "+RetSqlTab("SC2")
cQuery += " 	INNER JOIN "+RetSqlTab("SG2")+" ON  G2_FILIAL = '"+xFilial("SG2")+"' AND     G2_PRODUTO=C2_PRODUTO  AND G2_CODIGO=(CASE WHEN C2_ROTEIRO=' ' THEN '01' ELSE C2_ROTEIRO END) AND SG2.D_E_L_E_T_<>'*' "/// Corre็ใo Fabricio 21/11/2017
cQuery += "     INNER JOIN "+RetSqlTab("SB1")+" ON  B1_FILIAL = '"+xFilial("SB1")+"' AND     B1_COD=C2_PRODUTO  AND     C2_LOCAL = B1_LOCPAD AND SB1.D_E_L_E_T_<>'*' " /// Corre็ใo Fabricio 21/11/2017

If mv_par05==1
	cQuery += "     INNER JOIN "+RetSqlTab("SB2")+" ON  B2_FILIAL IN ('01','03') AND     B2_COD=C2_PRODUTO AND B2_LOCAL = C2_LOCAL AND SB2.D_E_L_E_T_<>'*' "/// Corre็ใo Fabricio 21/11/2017
Else
	cQuery += "     INNER JOIN "+RetSqlTab("SB2")+" ON  B2_FILIAL ='"+xFilial("SB2")+"' AND     B2_COD=C2_PRODUTO AND B2_LOCAL = C2_LOCAL AND SB2.D_E_L_E_T_<>'*' "/// Corre็ใo Fabricio 21/11/2017
Endif

cQuery += "     INNER JOIN "+RetSqlTab("SH1")+" ON  H1_FILIAL = '"+xFilial("SH1")+"' AND     H1_CODIGO=G2_RECURSO  AND SH1.D_E_L_E_T_<>'*' " /// Corre็ใo Fabricio 21/11/2017
cQuery += " WHERE "

If mv_par05==1
	cQuery += " 	C2_FILIAL IN ('01','03')  AND  "
Else
	cQuery += " 	C2_FILIAL='"+xFilial("SC2")+"' AND  "
Endif

cQuery += " 	C2_DATRF=' '  AND C2_NUM BETWEEN '"+Subs(mv_par01,1,6)+"' AND '"+Subs(mv_par02,1,6)+"' AND "
cQuery += " 	C2_ITEM BETWEEN '"+Subs(mv_par01,7,2)+"' AND '"+Subs(mv_par02,7,2)+"' AND "
cQuery += " 	C2_SEQUEN BETWEEN '"+Subs(mv_par01,9,3)+"' AND '"+Subs(mv_par02,9,3)+"' AND "
cQuery += " 	SC2.D_E_L_E_T_<>'*' AND "
cQuery += " 	H1_CODIGO BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' " 
cQuery += " GROUP BY C2_NUM, C2_PRODUTO, C2_QUANT, C2_UM, C2_EMISSAO, C2_DATRF, C2_QUJE, C2_DTPRO, C2_NOMCLI, C2_PEDV2, C2_SIT,   G2_RECURSO,     B1_EMIN, B1_CODCART,    H1_DESCRI, G2_OPERAC) AS TAB " 
cQuery += " ORDER BY     G2_RECURSO ASC,   ( B2_QATU- B2_QEMP- B2_RESERVA- B2_QPEDVEN ) , C2_DTPRO ASC,    C2_NOMCLI ASC "


If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"

TCSetField("QRY","C2_EMISSAO","D")

cQuebra := ''

oReport:SetMeter(RecCount())

cQuebra := ""
DbSelectArea("QRY")

While QRY->(!Eof())
	
	If oReport:Cancel()
		Exit
	EndIf
	
	If cQuebra <> QRY->G2_RECURSO

	    If !Empty(cQuebra)
			oSection2:Finish()		
        Endif

		oReport:EndPage() 

		oSection1:Init()
		oSection1:Cell("cRecurso"):SetValue(QRY->G2_RECURSO)
		oSection1:Cell("cNomeRec"):SetValue(QRY->H1_DESCRI)
		oSection1:PrintLine()
		oSection1:Finish()		
		
		cQuebra := QRY->G2_RECURSO
	Endif

	oSection2:Init()
	
	oSection2:Cell("DISPONIVEL"):SetValue(QRY->( B2_QATU- B2_QEMP- B2_RESERVA- B2_QPEDVEN ))
	
	oSection2:PrintLine()
	
	QRY->(dbSkip())
	
	
End

oSection2:Finish()

oSection1:Finish()
oReport:IncMeter()


Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED140    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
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
PutSx1(cPerg,"03","Recurso de","","","mv_ch3","C",15,0,1,"G","","SB1","","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o C๓digo Inicial do Recurso"},{""},{""})
PutSx1(cPerg,"04","Recurso  Ate","","","mv_ch4","C",15,0,1,"G","","SB1","","","mv_par04","","","","","","","","","","","","","","","","",{"Informe o C๓digo Final do Recurso"},{""},{""})
U_XPutSx1(cPerg,"05","Aglutina Filiais 01 e 03?","","","mv_ch4","N",1,0,1,"C","","","","","mv_par04","Sim","","","","Nao","","","","","","","","","","","",{"Define se o relat๓rio deve aglutinar as filiais 01 e 03"},{""},{""})

Return
