#include "protheus.ch"
#include "topconn.ch"

/* Relatorio de fechamento mensal
Data: 09/11/2012
Autora: Crele Cristina da Costa
*/
User Function C2FECMEN()

Local oReport
Local cPerg	:= 'C2FECMEN'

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
oReport := TReport():New("C2FECMEN","Relatorio de Fechamento Mensal por Vendedor","C2FECMEN",{|oReport| PrintReport(oReport)},"Este relatorio ira imprimir o fechamento mensal por vendedor conforme os parametros solicitados.")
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

TRCell():New(oSection2,"cNome"			,"TRB","Nome Cliente"	   	,/*Picture*/,80,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"nVlPr"			,"TRB","Vlr.Produtos"	   	,'@E 999,999.99',14,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"nCom"			,"TRB","% Comis."		   	,/*Picture*/,15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"nVlCom"			,"TRB","Vlr.Comis."		   	,'@E 999,999.99',14,.F.,/*{|| code-block de impressao }*/)
Return oReport

Static Function PrintReport(oReport)
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)


cQuery := ""
cQuery += " SELECT DISTINCT F2_VEND1, A3_NOME, A1_REGIAO, F2_CLIENTE, A1_NOME, D2_DOC, D2_PEDIDO, C5_COMIS1, F2_VALMERC VALOR"
cQuery += " FROM "+RetSqlName("SF2")+" F2"
cQuery += " INNER JOIN "+RetSqlName("SA3")+" A3 ON A3.D_E_L_E_T_ <> '*' AND A3_FILIAL = '"+xFILIAL('SA3')+"' AND F2_VEND1 = A3_COD"
cQuery += " INNER JOIN "+RetSqlName("SA1")+" A1 ON A1.D_E_L_E_T_ <> '*' AND A1_FILIAL = '"+xFILIAL('SA1')+"' AND F2_CLIENTE = A1_COD AND F2_LOJA = A1_LOJA"
cQuery += " INNER JOIN "+RetSqlName("SD2")+" D2 ON D2.D_E_L_E_T_ <> '*' AND D2_FILIAL = '"+xFILIAL('SD2')+"' AND F2_DOC = D2_DOC AND F2_SERIE = D2_SERIE"
cQuery += " INNER JOIN "+RetSqlName("SC5")+" C5 ON C5.D_E_L_E_T_ <> '*' AND C5_FILIAL = '"+xFILIAL('SC5')+"' AND D2_PEDIDO = C5_NUM"
cQuery += " INNER JOIN "+RetSqlName("SF4")+" F4 ON F4.D_E_L_E_T_ <> '*' AND F4_FILIAL = '"+xFILIAL('SF4')+"' AND D2_TES = F4_CODIGO AND F4_DUPLIC = 'S'"
cQuery += " WHERE F2.D_E_L_E_T_ <> '*' AND F2_FILIAL = '"+xFILIAL('SF2')+"'"
cQuery += " AND F2_EMISSAO BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
cQuery += " AND F2_VEND1 BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
//cQuery += " UNION ALL "
cQuery += " ORDER BY F2_VEND1, A3_NOME, A1_REGIAO, A1_NOME, D2_DOC, D2_PEDIDO"

If Select("TRB") > 0
	dbSelectARea("TRB")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "TRB"
TCSetField("TRB","C5_COMIS1","N",tamSx3('C5_COMIS1')[1],tamSx3('C5_COMIS1')[2])
//TCSetField("TRB","F2_VALMERC","N",tamSx3('F2_VALMERC')[1],tamSx3('F2_VALMERC')[2])
TCSetField("TRB","VALOR","N",tamSx3('F2_VALMERC')[1],tamSx3('F2_VALMERC')[2])

nGVal := 0
nGCom := 0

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
	


	cQuery := " SELECT F2_VEND1, A3_NOME, A1_REGIAO, F2_CLIENTE, A1_NOME, C5_COMIS1, SUM(D1_TOTAL-D1_VALDESC)*(-1) VALOR"
	cQuery += " FROM "+RetSqlName("SD1")+" D1"
	cQuery += " INNER JOIN "+RetSqlName("SF2")+" F2 ON F2.D_E_L_E_T_ <> '*' AND F2_DOC = D1_NFORI AND F2_SERIE = D1_SERIORI"
	cQuery += " AND F2_VEND1 = '"+TRB->F2_VEND1+"'"
	cQuery += " INNER JOIN "+RetSqlName("SA3")+" A3 ON A3.D_E_L_E_T_ <> '*' AND F2_VEND1 = A3_COD"
	cQuery += " INNER JOIN "+RetSqlName("SA1")+" A1 ON A1.D_E_L_E_T_ <> '*' AND F2_CLIENTE = A1_COD AND F2_LOJA = A1_LOJA AND A1_REGIAO = '"+TRB->A1_REGIAO+"'"
	cQuery += " INNER JOIN "+RetSqlName("SD2")+" D2 ON D2.D_E_L_E_T_ <> '*' AND D1_NFORI = D2_DOC AND D1_SERIORI = D2_SERIE AND D2_ITEM = D1_ITEMORI"
	cQuery += " INNER JOIN "+RetSqlName("SC5")+" C5 ON C5.D_E_L_E_T_ <> '*' AND D2_PEDIDO = C5_NUM"
	cQuery += " WHERE D1.D_E_L_E_T_ <> '*' AND D1_TIPO = 'D'"
	cQuery += " AND D1_DTDIGIT BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
	//cQuery += " AND D1_FORNECE = '"+TRB->F2_CLIENTE+"'"
	cQuery += " GROUP BY F2_VEND1, A3_NOME, A1_REGIAO, F2_CLIENTE, A1_NOME, C5_COMIS1"
	
	If Select("TRB2") > 0
		dbSelectARea("TRB2")
		dbCloseArea()
	Endif
	
	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "TRB2"
	TCSetField("TRB2","C5_COMIS1","N",tamSx3('C5_COMIS1')[1],tamSx3('C5_COMIS1')[2])
	TCSetField("TRB2","VALOR","N",tamSx3('F2_VALMERC')[1],tamSx3('F2_VALMERC')[2])
	


	nVal := 0
	nCom := 0
	dbSelectArea("TRB")	
	oSection2:Init()
	While ( !Eof() .And. cQuebra == TRB->F2_VEND1+TRB->A1_REGIAO )				
	
		nValProd := 0
		dbSelectArea('SD2');dbSetorder(8)
		dbSeek(xFilial('SD2')+TRB->D2_PEDIDO,.T.)
		while !eof() .and. SD2->D2_FILIAL == xFIlial('SD2') .and. SD2->D2_PEDIDO == TRB->D2_PEDIDO
			if TRB->D2_PEDIDO == SD2->D2_PEDIDO .and. SD2->D2_DOC == TRB->D2_DOC
				nValProd += SD2->D2_TOTAL
			endif
			dbSelectArea('SD2')
			dbskip()
		end
		dbSelectArea("TRB")	
		

		oSection2:Cell("cNome"):SetValue(TRB->A1_NOME)
		//oSection2:Cell("nVlPr"):SetValue(TRB->F2_VALMERC)
		//oSection2:Cell("nVlPr"):SetValue(TRB->VALOR)
		oSection2:Cell("nVlPr"):SetValue(nValProd)
		oSection2:Cell("nCom"):SetValue(transform(TRB->C5_COMIS1,"@E 999.99"))
		//oSection2:Cell("nVlCom"):SetValue( TRB->F2_VALMERC * (TRB->C5_COMIS1/100) )
		//oSection2:Cell("nVlCom"):SetValue( TRB->VALOR * (TRB->C5_COMIS1/100) )
		oSection2:Cell("nVlCom"):SetValue( nValProd * (TRB->C5_COMIS1/100) )
		
		//nVal += TRB->F2_VALMERC
		//nCom += TRB->F2_VALMERC * (TRB->C5_COMIS1/100)

		//nGVal += TRB->F2_VALMERC
		//nGCom += TRB->F2_VALMERC * (TRB->C5_COMIS1/100)
		
		/*
		nVal += TRB->VALOR
		nCom += TRB->VALOR * (TRB->C5_COMIS1/100)

		nGVal += TRB->VALOR
		nGCom += TRB->VALOR * (TRB->C5_COMIS1/100)
		*/

		nVal += nValProd
		nCom += nValProd * (TRB->C5_COMIS1/100)

		nGVal += nValProd
		nGCom += nValProd * (TRB->C5_COMIS1/100)
		
		oSection2:PrintLine()		

		dbSelectArea("TRB")		
		dbSkip()	
	End		 

		//devolucoes
		dbSelectArea("TRB2");dbGotop()
		While !eof()
		
			oSection2:Cell("cNome"):SetValue(TRB2->A1_NOME)
			oSection2:Cell("nVlPr"):SetValue(TRB2->VALOR)
			oSection2:Cell("nCom"):SetValue(transform(TRB2->C5_COMIS1,"@E 999.99"))
			oSection2:Cell("nVlCom"):SetValue( TRB2->VALOR * (TRB2->C5_COMIS1/100) )

			nVal += TRB2->VALOR
			nCom += TRB2->VALOR * (TRB2->C5_COMIS1/100)
	
			nGVal += TRB2->VALOR
			nGCom += TRB2->VALOR * (TRB2->C5_COMIS1/100)

			oSection2:PrintLine()		
			dbSelectArea("TRB2")		
			dbSkip()	
		end
	dbSelectArea("TRB")		
		


	oReport:ThinLine()

	oReport:PrintText("T O T A I S : ",oReport:Row())
	&& Limpar celulas
	oSection2:Cell("cNome"):SetValue('')
	oSection2:Cell("nVlPr"):SetValue(nVal)
	oSection2:Cell("nCom"):SetValue('')
	oSection2:Cell("nVlCom"):SetValue(nCom)
	oSection2:PrintLine()
	
	//se fim de arquivo, imprime total geral
	if TRB->(eof())
		oReport:ThinLine()
	
		oReport:PrintText("T O T A L   G E R A L : ",oReport:Row())
		&& Limpar celulas
		oSection2:Cell("cNome"):SetValue('')
		oSection2:Cell("nVlPr"):SetValue(nGVal)
		oSection2:Cell("nCom"):SetValue('')
		oSection2:Cell("nVlCom"):SetValue(nGCom)
		oSection2:PrintLine()
	endif
	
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