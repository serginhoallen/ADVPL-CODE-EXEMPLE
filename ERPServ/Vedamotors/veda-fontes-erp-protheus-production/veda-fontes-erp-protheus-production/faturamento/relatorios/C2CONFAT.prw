#include "protheus.ch"
#include "topconn.ch"

/* Relatorio de conferencia de faturamento
Data: 09/11/2012
Autora: Crele Cristina da Costa
*/
User Function C2CONFAT()

Local oReport
Local cPerg	:= 'C2CONFAT'

//If TRepInUse()	//verifica se relatorios personalizaveis esta disponivel

	CriaSx1(cPerg)
	Pergunte(cPerg,.F.)

	oReport := ReportDef()	
	oReport:PrintDialog()  
//EndIf
Return

Static Function ReportDef()
Local oReport
Local oSection1
Local oSection2
oReport := TReport():New("C2CONFAT","Relatorio de Conferencia de Faturamento por Vendedor","C2CONFAT",{|oReport| PrintReport(oReport)},"Este relatorio ira imprimir a relacao das notas fiscais por vendedor conforme os parametros solicitados.")
oReport:nFontBody	:= 9 // Define o tamanho da fonte.
oReport:nLineHeight	:= 50 // Define a altura da linha.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sessao 1 (oSection1)                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1 := TRSection():New(oReport,/*Descricao da Sessão*/,{"TRB"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)	
oSection1:SetLineStyle() //Define a impressao da secao em linha
oSection1:SetReadOnly()

TRCell():New(oSection1,"cVend"			,"TRB","Vendedor",/*Picture*/					,60			,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cReg"			,"TRB","Regiao"  ,/*Picture*/					,15			,.F.,/*{|| code-block de impressao }*/)

//oSection1:Cell("cReg"  ):SetCellBreak()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sessao 2 (oSection2)                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection2 := TRSection():New(oSection1,/*Descricao da Sessao*/,{"TRB"},/*Ordem*/)
oSection2:SetHeaderBreak()
oSection2:SetReadOnly()

TRCell():New(oSection2,"dEmi"			,"TRB","Emissao"   			,/*Picture*/,10,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"cNota"			,"TRB","Nr.NF."			   	,/*Picture*/,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"cCli"			,"TRB","Cod.Cli."		   	,/*Picture*/,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"cNome"			,"TRB","Nome Cliente"	   	,/*Picture*/,30,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"cUf"			,"TRB","UF"				   	,/*Picture*/,4,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"cPed"			,"TRB","Pedido"			   	,/*Picture*/,8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"nCom"			,"TRB","Comissao"		   	,'@E 999.99',8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"nDes1"			,"TRB","Desc.1"			   	,'@E 999.99',8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"nDes2"			,"TRB","Desc.2"			   	,'@E 999.99',8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"nDes3"			,"TRB","Desc.3"			   	,'@E 999.99',8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"nDes4"			,"TRB","Desc.4"			   	,'@E 999.99',8,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"nDesAV"			,"TRB","Desc.Av."		   	,'@E 999.99',8,.F.,/*{|| code-block de impressao }*/)
Return oReport

Static Function PrintReport(oReport)
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)


cQuery := ""
cQuery += " SELECT DISTINCT F2_VEND1, A3_NOME, A1_REGIAO, F2_EMISSAO, F2_DOC, F2_CLIENTE, A1_NOME, F2_EST, D2_PEDIDO,"
cQuery += " C5_COMIS1, C5_DESC1, C5_DESC2, C5_DESC3, C5_DESC4, C5_DESCAV"
cQuery += " FROM "+RetSqlName("SF2")+" F2"
cQuery += " INNER JOIN "+RetSqlName("SA3")+" A3 ON A3.D_E_L_E_T_ <> '*' AND A3_FILIAL = '"+xFILIAL('SA3')+"' AND F2_VEND1 = A3_COD"
cQuery += " INNER JOIN "+RetSqlName("SA1")+" A1 ON A1.D_E_L_E_T_ <> '*' AND A1_FILIAL = '"+xFILIAL('SA1')+"' AND F2_CLIENTE = A1_COD AND F2_LOJA = A1_LOJA"
cQuery += " INNER JOIN "+RetSqlName("SD2")+" D2 ON D2.D_E_L_E_T_ <> '*' AND D2_FILIAL = '"+xFILIAL('SD2')+"' AND F2_DOC = D2_DOC AND F2_SERIE = D2_SERIE"
cQuery += " INNER JOIN "+RetSqlName("SC5")+" C5 ON C5.D_E_L_E_T_ <> '*' AND C5_FILIAL = '"+xFILIAL('SC5')+"' AND D2_PEDIDO = C5_NUM"
cQuery += " INNER JOIN "+RetSqlName("SF4")+" F4 ON F4.D_E_L_E_T_ <> '*' AND F4_FILIAL = '"+xFILIAL('SF4')+"' AND D2_TES = F4_CODIGO AND F4_DUPLIC = 'S'"
cQuery += " WHERE F2.D_E_L_E_T_ <> '*' AND F2_FILIAL = '"+xFILIAL('SF2')+"'"
cQuery += " AND F2_EMISSAO BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
cQuery += " AND F2_VEND1 BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
cQuery += " ORDER BY F2_VEND1, A1_REGIAO, F2_EMISSAO"

If Select("TRB") > 0
	dbSelectARea("TRB")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "TRB"
TCSetField("TRB","F2_EMISSAO","D",08,0)
TCSetField("TRB","C5_COMIS1","N",tamSx3('C5_COMIS1')[1],tamSx3('C5_COMIS1')[2])
TCSetField("TRB","C5_DESC1","N",tamSx3('C5_DESC1')[1],tamSx3('C5_DESC1')[2])
TCSetField("TRB","C5_DESC2","N",tamSx3('C5_DESC2')[1],tamSx3('C5_DESC2')[2])
TCSetField("TRB","C5_DESC3","N",tamSx3('C5_DESC3')[1],tamSx3('C5_DESC3')[2])
TCSetField("TRB","C5_DESC4","N",tamSx3('C5_DESC4')[1],tamSx3('C5_DESC4')[2])
TCSetField("TRB","C5_DESCAV","N",tamSx3('C5_DESCAV')[1],tamSx3('C5_DESCAV')[2])


cQuebra := ''
DbSelectArea("TRB");dbGotop()
//cQuebra := TRB->F2_VEND1+TRB->A1_REGIAO

oReport:SetMeter(RecCount())
While !Eof()
	
	If oReport:Cancel()
			Exit	
	EndIf		
	
	cQuebra := TRB->F2_VEND1+TRB->A1_REGIAO
	
	oSection1:Init()	
	oSection1:Cell("cVend"):SetValue("["+TRB->F2_VEND1+"] "+alltrim(TRB->A3_NOME))
	oSection1:Cell("cReg"):SetValue("["+TRB->A1_REGIAO+"]")

	oSection1:PrintLine()		
	
	dbSelectArea("TRB")	
	oSection2:Init()		
	While ( !Eof() .And. cQuebra == TRB->F2_VEND1+TRB->A1_REGIAO )				

		oSection2:Cell("dEmi"):SetValue(dtoc(TRB->F2_EMISSAO))
		oSection2:Cell("cNota"):SetValue(TRB->F2_DOC)
		oSection2:Cell("cCli"):SetValue(TRB->F2_CLIENTE)
		oSection2:Cell("cNome"):SetValue(TRB->A1_NOME)
		oSection2:Cell("cUf"):SetValue(TRB->F2_EST)
		oSection2:Cell("cPed"):SetValue(TRB->D2_PEDIDO)
		oSection2:Cell("nCom"):SetValue(TRB->C5_COMIS1)
		oSection2:Cell("nDes1"):SetValue(TRB->C5_DESC1)
		oSection2:Cell("nDes2"):SetValue(TRB->C5_DESC2)
		oSection2:Cell("nDes3"):SetValue(TRB->C5_DESC3)
		oSection2:Cell("nDes4"):SetValue(TRB->C5_DESC4)
		oSection2:Cell("nDesAV"):SetValue(TRB->C5_DESCAV)

		oSection2:PrintLine()		
		dbSelectArea("TRB")		
		dbSkip()	
	End		
	oSection2:Finish()		

	oSection1:Finish()		
	oReport:IncMeter()
	loop
End
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaSX1   º Autor ³ FABIO SPESSOTTO    º Data ³  08/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Objetivo desta funcao e verificar se existe o grupo de      º±±
±±º          ³perguntas, se nao existir a funcao ira cria-lo.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³cPerg -> Nome com  grupo de perguntas em questão.           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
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
Aadd(aRegs,{cPerg,"02","Vendedor até?"		,"","","mv_ch2","C",06,0,0,"G","" ,"MV_PAR02","","" ,"","","","","" ,"" ,"","","","","","","","","","","","","","","","","SA3","","",""})
Aadd(aRegs,{cPerg,"03","Data Emissao de?"	,"","","mv_ch3","D",08,0,0,"G","" ,"MV_PAR03","",""	,"","","","","" ,"" ,"","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"04","Data Emissao até?"	,"","","mv_ch4","D",08,0,0,"G","" ,"MV_PAR04","",""	,"","","","","" ,"" ,"","","","","","","","","","","","","","","","","","","",""})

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