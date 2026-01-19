#include "protheus.ch"
#include "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED303 บ Autor ณ Willian Wamser Rosaบ Data ณ      16/09/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relat๓rio copiado do C2CONFAT, foi feito altera็๕es        บฑฑ
ฑฑบ          ณ de total pegando do campo C6_TOTAL da tabela SC6.          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿/*/

User Function VED303()

Local oReport
Local cPerg	:= 'VED303'

CriaSx1(cPerg)

if Pergunte(cPerg,.T.)
	oReport:= ReportDef()
	oReport:PrintDialog()
Endif
//EndIf
Return

Static Function ReportDef()
Local oReport

Local oSection1
oReport := TReport():New("VED303","Relatorio de Conferencia de Faturamento","VED303",{|oReport| PrintReport(oReport)},"Este relatorio ira imprimir a relacao das notas fiscais conforme os parametros solicitados.")
oReport:nFontBody	:= 9 // Define o tamanho da fonte.
oReport:nLineHeight	:= 50 // Define a altura da linha.

oSection1 := TRSection():New(oReport,"Faturamentos",{"TRB"},/*{Array com as ordens do relat๓rio}*/,/*Campos do SX3*/,/*Campos do SIX*/)	
oSection1:SetHeaderBreak()
oSection1:SetReadOnly()

TRCell():New(oSection1,"cCodVend"		,"TRB","C๓d. Vend."  		,/*Picture*/,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cNomeVend"		,"TRB","Nome Vendedor"  	,/*Picture*/,40,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"dEmi"			,"TRB","Emissao"   			,/*Picture*/,10,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cNota"			,"TRB","Nr.NF."			   	,/*Picture*/,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cCli"			,"TRB","Cod.Cli."		   	,/*Picture*/,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cNome"			,"TRB","Nome Cliente"	   	,/*Picture*/,40,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cUf"			,"TRB","UF"				   	,/*Picture*/,4,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cPed"			,"TRB","Pedido"			   	,/*Picture*/,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cTabPre"		,"TRB","Tab. Pre็o"		   	,/*Picture*/,9,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nCom"			,"TRB","Comissao"		   	,,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nDes1"			,"TRB","Desc.1"			   	,,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nDes2"			,"TRB","Desc.2"			   	,,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nDes3"			,"TRB","Desc.3"			   	,,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nDes4"			,"TRB","Desc.4"			   	,,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nDesAV"			,"TRB","Desc.Av."		   	,,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nDescGeren"		,"TRB","Desc. Gerencial"	,,15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nTotItens"		,"TRB","Valor Total"	   	,'@E 999,999.99',15,.F.,/*{|| code-block de impressao }*/)

Return oReport

Static Function PrintReport(oReport)
Local oSection1 := oReport:Section(1)

cQuery := ""
cQuery += " SELECT DISTINCT F2_VEND1, A3_NOME, A1_REGIAO, F2_EMISSAO, F2_DOC, F2_CLIENTE, A1_NOME, F2_EST, D2_PEDIDO,"
cQuery += " C5_COMIS1, C5_DESC1, C5_DESC2, C5_DESC3, C5_DESC4, C5_DESCAV,C5_TABELA,"

/*cQuery += "("
cQuery += "    SELECT"
cQuery += "      SUM(C6.C6_VALOR)"
cQuery += "    FROM"
cQuery += "      "+RetSqlName("SC6")+" C6"
cQuery += "    WHERE"
cQuery += "      C6.C6_NUM = C5.C5_NUM"
cQuery += "      AND C6.C6_FILIAL = C5.C5_FILIAL"
cQuery += "      AND C6.C6_CLI = C5.C5_CLIENT"
cQuery += "      AND C6.C6_LOJA = C5.C5_LOJACLI"
cQuery += "      AND C6.D_E_L_E_T_<>'*'
cQuery += ") TOTAL_ITENS,"*/

cQuery += "("
cQuery += "SELECT "
cQuery += "      SUM(D2.D2_TOTAL) "
cQuery += "    FROM "
cQuery += "      SD2010 D2 "
cQuery += "    WHERE "
cQuery += "      D2.D2_PEDIDO = C5.C5_NUM "
cQuery += "      AND D2.D2_FILIAL = C5.C5_FILIAL "
cQuery += "      AND D2.D2_CLIENTE = C5.C5_CLIENT "
cQuery += "      AND D2.D2_LOJA = C5.C5_LOJACLI "
cQuery += "      AND D2.D_E_L_E_T_ <> '*' "
cQuery += "      AND D2.D2_DOC = F2_DOC"
cQuery += ") TOTAL_ITENS, "

cQuery += "("
cQuery += "   SELECT
cQuery += "        		ROUND((SUM(C6.C6_VDDESGR)/COUNT(C6.C6_ITEM)),2)
cQuery += "      		  FROM
cQuery += "        		SC6010 C6
cQuery += "      		  WHERE
cQuery += "        		C6.C6_NUM = C5.C5_NUM
cQuery += "        		AND C6.C6_FILIAL = C5.C5_FILIAL
cQuery += "        		AND C6.C6_CLI = C5.C5_CLIENT
cQuery += "		        AND C6.C6_LOJA = C5.C5_LOJACLI
cQuery += "        		AND C6.D_E_L_E_T_ <> '*'
cQuery += ") MEDIA_DESC_GR"

cQuery += " FROM "+RetSqlName("SF2")+" F2"
cQuery += " INNER JOIN "+RetSqlName("SA3")+" A3 ON A3.D_E_L_E_T_ <> '*' AND A3_FILIAL = '"+xFILIAL('SA3')+"' AND F2_VEND1 = A3_COD"
cQuery += " INNER JOIN "+RetSqlName("SA1")+" A1 ON A1.D_E_L_E_T_ <> '*' AND A1_FILIAL = '"+xFILIAL('SA1')+"' AND F2_CLIENTE = A1_COD AND F2_LOJA = A1_LOJA"
cQuery += " INNER JOIN "+RetSqlName("SD2")+" D2 ON D2.D_E_L_E_T_ <> '*' AND D2_FILIAL = '"+xFILIAL('SD2')+"' AND F2_DOC = D2_DOC AND F2_SERIE = D2_SERIE"
cQuery += " INNER JOIN "+RetSqlName("SC5")+" C5 ON C5.D_E_L_E_T_ <> '*' AND C5_FILIAL = '"+xFILIAL('SC5')+"' AND D2_PEDIDO = C5_NUM"
cQuery += " INNER JOIN "+RetSqlName("SF4")+" F4 ON F4.D_E_L_E_T_ <> '*' AND F4_FILIAL = '"+xFILIAL('SF4')+"' AND D2_TES = F4_CODIGO AND F4_DUPLIC = 'S'"

cQuery += " WHERE F2.D_E_L_E_T_ <> '*' AND F2_FILIAL = '"+xFILIAL('SF2')+"'"
cQuery += " AND F2_EMISSAO BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
cQuery += " AND F2_VEND1 BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
cQuery += " ORDER BY F2_VEND1, F2_EMISSAO"

If Select("TRB") > 0
	dbSelectARea("TRB")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "TRB"

TCSetField("TRB","F2_VEND1","C",tamSx3('F2_VEND1')[1],tamSx3('F2_VEND1')[2])
TCSetField("TRB","A3_NOME","C",tamSx3('A3_NOME')[1],tamSx3('A3_NOME')[2])
TCSetField("TRB","F2_EMISSAO","D",08,0)
TCSetField("TRB","C5_COMIS1","N",tamSx3('C5_COMIS1')[1],tamSx3('C5_COMIS1')[2])
TCSetField("TRB","C5_DESC1","N",tamSx3('C5_DESC1')[1],tamSx3('C5_DESC1')[2])
TCSetField("TRB","C5_DESC2","N",tamSx3('C5_DESC2')[1],tamSx3('C5_DESC2')[2])
TCSetField("TRB","C5_DESC3","N",tamSx3('C5_DESC3')[1],tamSx3('C5_DESC3')[2])
TCSetField("TRB","C5_DESC4","N",tamSx3('C5_DESC4')[1],tamSx3('C5_DESC4')[2])
TCSetField("TRB","C5_DESCAV","N",tamSx3('C5_DESCAV')[1],tamSx3('C5_DESCAV')[2])
TCSetField("TRB","MEDIA_DESC_GR","N",15,2)
TCSetField("TRB","TOTAL_ITENS","N",15,2)

cQuebra := ''
DbSelectArea("TRB");dbGotop()



oReport:SetMeter(RecCount())
While !Eof()
	
	If oReport:Cancel()
			Exit	
	EndIf		
	
	dbSelectArea("TRB")	
	oSection1:Init()		
	
    oSection1:Cell("cCodVend"):SetValue(TRB->F2_VEND1)
    oSection1:Cell("cNomeVend"):SetValue(TRB->A3_NOME)
    oSection1:Cell("dEmi"):SetValue(dtoc(TRB->F2_EMISSAO))
    oSection1:Cell("cNota"):SetValue(TRB->F2_DOC)
    oSection1:Cell("cCli"):SetValue(TRB->F2_CLIENTE)
    oSection1:Cell("cNome"):SetValue(TRB->A1_NOME)
    oSection1:Cell("cUf"):SetValue(TRB->F2_EST)
    oSection1:Cell("cPed"):SetValue(TRB->D2_PEDIDO)
	oSection1:Cell("cTabPre"):SetValue(TRB->C5_TABELA)
    oSection1:Cell("nCom"):SetValue(StrTran(cValToChar(TRB->C5_COMIS1)+"%",".",","))
    oSection1:Cell("nDes1"):SetValue(StrTran(cValToChar(TRB->C5_DESC1)+"%",".",","))
    oSection1:Cell("nDes2"):SetValue(StrTran(cValToChar(TRB->C5_DESC2)+"%",".",","))
    oSection1:Cell("nDes3"):SetValue(StrTran(cValToChar(TRB->C5_DESC3)+"%",".",","))
    oSection1:Cell("nDes4"):SetValue(StrTran(cValToChar(TRB->C5_DESC4)+"%",".",","))
    oSection1:Cell("nDesAV"):SetValue(StrTran(cValToChar(TRB->C5_DESCAV)+"%",".",","))
	oSection1:Cell("nDescGeren"):SetValue(StrTran(cValToChar(TRB->MEDIA_DESC_GR)+"%",".",","))
	oSection1:Cell("nTotItens"):SetValue(TRB->TOTAL_ITENS)
	
    oSection1:PrintLine()		
    dbSkip()	
EndDo
oSection1:Finish()				
oReport:IncMeter()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaSX1   บ Autor ณ FABIO SPESSOTTO    บ Data ณ  08/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณObjetivo desta funcao e verificar se existe o grupo de      บฑฑ
ฑฑบ          ณperguntas, se nao existir a funcao ira cria-lo.             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณcPerg -> Nome com  grupo de perguntas em questใo.           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿/*/
Static Function CriaSx1(cPerg)

Local aRegs
Local aHelp			:= Array(2,1)
Local aRegs 		:= {}
Local nI 			:= 0
Local nJ 			:= 0                    
Local nH			:= 0

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,Len(SX1->X1_GRUPO))

Aadd(aRegs,{cPerg,"01","Vendedor de?"		,"","","mv_ch1","C",06,0,0,"G","" ,"MV_PAR01","","" ,"","","","","" ,"" ,"","","","","","","","","","","","","","","","","SA3","","",""})
Aadd(aRegs,{cPerg,"02","Vendedor at้?"		,"","","mv_ch2","C",06,0,0,"G","" ,"MV_PAR02","","" ,"","","","","" ,"" ,"","","","","","","","","","","","","","","","","SA3","","",""})
Aadd(aRegs,{cPerg,"03","Data Emissao de?"	,"","","mv_ch3","D",08,0,0,"G","" ,"MV_PAR03","",""	,"","","","","" ,"" ,"","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"04","Data Emissao at้?"	,"","","mv_ch4","D",08,0,0,"G","" ,"MV_PAR04","",""	,"","","","","" ,"" ,"","","","","","","","","","","","","","","","","","","",""})

For nI:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[nI,2])
		RecLock("SX1",.T.)
		For nJ:=1 to FCount()
			If nJ <= Len(aRegs[nI])
				FieldPut(nJ,aRegs[nI,nJ])
			Endif
		Next
		MsUnlock()
	Endif
Next

Return Nil
