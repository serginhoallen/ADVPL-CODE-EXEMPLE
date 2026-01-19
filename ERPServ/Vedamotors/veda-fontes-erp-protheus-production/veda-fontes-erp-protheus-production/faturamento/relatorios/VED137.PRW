#include "rwmake.ch"
#include "topconn.ch"
#INCLUDE "protheus.CH"
#INCLUDE "FWPrintSetup.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED137    บAutor  ณFabricio Cargnin    บ Data ณ  11/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio de simulacao de rentabilidade por produto         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
USer function VED137
********************
Local cSavCur1:=""
Local cSavRow1:=""
Local cSavCol1:=""
Local cSavCor1:=""
Local cSavScr1:=""
Local CbTxt:=""
Local CbCont:=""
Local wnrel:=""
Local nOrdem:=0
Local cDesc1 :="Este relatorio emite a relacao de produtos com simulacao de rentabilidade conforme parโmetros"
Local CDesc2 :=""
Local cDesc3 :=""
Local cString:="SC5"

Private titulo 	:="Relatorio de Or็amento de Vendas "
Private nomeprog:="VED137"
Private tamanho	:="G"  //M=132 colunas, P=80 colunas, G=220 colunas

Private cPerg		:="VED137"

Private nLastKey:= 0
Private aReturn:={ "Especial", 1,"Administracao", 1, 2, 1, "",1 }

Private oFont08 := TFont():New("Arial",08,08,,.F.,,,,.F.,.F.)
Private aHeader		:= {}
Private aCols		:= {}
Private oDLG
Private MBPro

AjustaSX1(cPerg)

cbText   := space(10)
cbCont   := 0

wnrel    	:= "VED137"

m_pag		:= 1

Pergunte(cPerg,.T.)

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,"",.F.,"",,Tamanho)

If LastKey() == 27 .or. nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If LastKey() == 27 .OR. nLastKey == 27
	Return
Endif

titulo 	:= "Or็amento de Venda"

RptStatus({|| GeraRel(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,Tamanho,nomeprog) })

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  11/24/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GeraRel(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,Tamanho,nomeprog)
**********************************************************************************
Local cabec1:=""
Local cabec2:=""
Local cabec3:=""
Local nFatorEX:=SuperGetMV("VD_FT135EX",.F.,20.45)      //// Markup Exporta็ใo
Local nFatorMI:=SuperGetMV("VD_FT135MI",.F.,18.45) 		//// Markup Mercado Interno
Local aExcel:={}
Local aExcel2:={}
Local aExcel3:={}
Local aExcel4:={}
Local cQuery
Local nDemAtu:=0
Local nValorMOD2:=0
Local nValorMOD3:=0

Local lVarIMP:="#IMP"
Local lVarNac:="#NAC"
Local aTPMP:={"#MPI","#MPN","#PIN","#PII","#PAN","#PAI","#MEI","#PSN","#PSI","#MC "}
Local lVarEMB:="#EMB"
Local lVarMOD:="#MOD"
Local lVarMOD2:="#BN "
Local lVarFER:="#MF "

Local cProdIn:="''"
Local cCotacao:=""
Local i,c

Private cPlanilha	:=Alltrim(mv_par25)
Private aPlan	:={}
Private lin   	:= 80
Private cMoedaSTR :=" (R$)"

If mv_par01==1
	cProIn:=fSelItens()
Endif

cQuery:=" SELECT B1_COD, B1_DESC, B1_UM, B1_TIPO, B1_QE, B1_IPI, (CASE B1_PCOFINS WHEN 0 THEN 0.65 ELSE B1_PCOFINS END) B1_PCOFINS, (CASE B1_PPIS WHEN 0 THEN 3 ELSE B1_PPIS END) B1_PPIS, B1_GRTRIB "
cQuery+=" FROM "+RetSqlTab("SB1")
cQuery+=" WHERE "
cQuery+=" 	"+RetSqlFil("SB1")

If mv_par01==1
	cQuery+=" AND B1_COD IN ("+cProIn+")"
Else
	cQuery+=" 	AND B1_COD BETWEEN '"+mv_par04+"' AND '"+mv_par05+"'"
	cQuery+=" 	AND B1_GRVENDA BETWEEN'"+mv_par02+"' AND '"+mv_par03+"'"
	cQuery+=" 	AND B1_GRUPO   BETWEEN '"+mv_par06+"' AND '"+mv_par07+"'"
	cQuery+=" 	AND B1_TIPO   BETWEEN '"+mv_par34+"' AND '"+mv_par35+"'"
Endif

cQuery+=" 	AND "+RetSqlDel("SB1")
cQuery+=" 	ORDER BY B1_COD "

If Select("QSB1") <> 0
	dbSelectArea("QSB1")
	dbCloseArea("QSB1")
Endif

TCQUERY cQuery NEW ALIAS "QSB1"

If mv_par27==2
	cMoedaSTR:=" (US$)"
ElseIf mv_par27==3
	cMoedaSTR:=" (EURO)"
Endif

If mv_par32==1
	aExcelCab1:={"COTACAO        ","CODIGO         ","PRODUTO             ","UM","IMPORT %","M.PRIMA","M.OBRA","EMBAL.","FERR.","TOTAL","           ","ICMS","PIS","COFINS","COMISSAO","OUTROS","TOTAL"}
Else
	aExcelCab1:={"COTACAO        ","CODIGO         ","PRODUTO             ","UM","IMPORT %","           ","ICMS","PIS","COFINS","COMISSAO","OUTROS","TOTAL"}
Endif

aExcelCab2:={"COTACAO        ","CODIGO         ","PRODUTO             ","UM",("LUCRO "+Transf(mv_par08,"@E 99.99")+" %"+cMoedaSTR) ,("LUCRO "+Transf(mv_par09,"@E 99.99")+" %"+cMoedaSTR),;
("LUCRO "+Transf(mv_par10,"@E 99.99")+" %"+cMoedaSTR),("LUCRO "+Transf(mv_par11,"@E 99.99")+" %"+cMoedaSTR),;
("LUCRO "+Transf(mv_par12,"@E 99.99")+" %"+cMoedaSTR),("LUCRO "+Transf(mv_par13,"@E 99.99")+" %"+cMoedaSTR),"IMPORT %",;
Replicate(" ",14),"QTDE EMBALAGEM","DEMANDA","IPI %"}
aExcelCab3:={"COTACAO        ","CODIGO         ","PRODUTO             ","UM","LOTE",("LUCROS "+Transf(mv_par08,"@E 99.99")+" %"+cMoedaSTR),"VARIACAO %"}

nFator:=If(cPlanilha=="AFTER",mv_par30,1)

nTaxa:=If(mv_par27==1,1,mv_par28)

nDesconto:=1

While QSB1->(!EOF())
	
	If mv_par01==1
		cCotacao:=MBPro:Acols[ASCAN(MBPro:Acols,{ |x| x[1]== QSB1->B1_COD})][2]
	Else
		cCotacao:=mv_par20
	Endif
	
	nDemAtu:=0
	///	nValorMOD1:=0
	nValorMOD2:=0
	nValorMOD3:=0
	
	DBSelectArea("SB1")
	SB1->(DBSetOrder(1))
	SB1->(DBSeek(xFilial("SB1")+QSB1->B1_COD))
	
	MsgRun("Aguarde....", "Calculando Custo do produto "+QSB1->B1_COD,{||aPlan:=VDMaPrcPla(QSB1->B1_COD,cPlanilha,"VED137")} )
	
	SB1->(DBSetOrder(1))
	SB1->(DBSeek(xFilial("SB1")+QSB1->B1_COD))
	
	aRoteiros:=fCalcMOD()
	
	nRound:=4
	
	If len(aRoteiros)>0
		nDemAtu:=aRoteiros[1][2]
		For i:=1 to len(aRoteiros)
			If SB1->(DBSeek(xFilial("SB1")+Padr("MOD"+aRoteiros[i][1],15)))
				//		        nValorMOD1+=Round(SB1->B1_CUSTD*(((aRoteiros[i][3]/aRoteiros[i][2]))+(aRoteiros[i][4]/aRoteiros[i][2]))*aRoteiros[i][5],nRound)
				nValorMOD2+=Round(SB1->B1_CUSTD*(((aRoteiros[i][3]/aRoteiros[i][2]))+(aRoteiros[i][4]/Max(mv_par23,aRoteiros[i][2])))*aRoteiros[i][5],nRound)
				nValorMOD3+=Round(SB1->B1_CUSTD*(((aRoteiros[i][3]/aRoteiros[i][2]))+(aRoteiros[i][4]/Max(mv_par24,aRoteiros[i][2])))*aRoteiros[i][5],nRound)
			Endif
		Next i
		SB1->(DBSeek(xFilial("SB1")+QSB1->B1_COD))
	Else
		nDemAtu:=0
		nValorMOD2:=0
		nValorMOD3:=0
	Endif
	
	nLin	:=ASCAN(aPlan,{ |x| Substring(x[3],1,4)==lVarIMP }) /// Busca na planilha de forma็ใo o percentual de importado
	nPImp:=If(nLin<>0,aPlan[nLin][7],0)
	
	nLin	:=ASCAN(aPlan,{ |x| Substring(x[3],1,4)==lVarNAC }) /// Busca na planilha de forma็ใo o percentual de nacional
	nPNac	:=If(nLin<>0,aPlan[nLin][7],0)
	
	nTOTMP	:=0
	
	For i:=1 to len(aTPMP)
		
		nLin	:=ASCAN(aPlan,{ |x| Substring(x[3],1,4)==aTPMP[i] }) /// Busca na planilha todos os tipos correspondentes a MP
		nTOTMP	+=If(nLin<>0,aPlan[nLin][6],0)
		
	Next i
	
	nLin	:=ASCAN(aPlan,{ |x| Substring(x[3],1,4)==lVarMOD }) /// Busca na planilha de forma็ใo o valor em MOD
	nTOTMOD :=If(nLin<>0,aPlan[nLin][6],0)
	
	nLin	:=ASCAN(aPlan,{ |x| Substring(x[3],1,4)==lVarMOD2 }) /// Busca na planilha de forma็ใo o valor em MOD2 (BENEFICIAMENTO)
	nTOTMOD +=If(nLin<>0,aPlan[nLin][6],0)
	
	nLin	:=ASCAN(aPlan,{ |x| Substring(x[3],1,4)==lVarFER }) /// Busca na planilha de forma็ใo o valor em MATERIAL DE FERRAMENTARIA
	nTOTFER :=If(nLin<>0,aPlan[nLin][6],0)
	
	nLin	:=ASCAN(aPlan,{ |x| Substring(x[3],1,4)==lVarEMB }) /// Busca na planilha de forma็ใo o valor em MATERIAL DE EMBALAGEM
	nTOTEMB :=If(nLin<>0,aPlan[nLin][6],0)
	
	nTotal:=nTOTMP+nTOTMOD+nTOTFER+nTOTEMB
	nTotal2:=nTOTMP+nValorMOD2+nTOTFER+nTOTEMB
	nTotal3:=nTOTMP+nValorMOD3+nTOTFER+nTOTEMB
	
	
	If nPImp>mv_par26 //// Rever
		lImportado:=.T.
		nFator:=If(cPlanilha=="AFTER",mv_par30,1)
	Else
		lImportado:=.F.
		nFator:=If(cPlanilha=="AFTER",mv_par31,1)
	Endif
	
	If mv_par29==1  /// Desconta impostos da ZONA FRANCA
		nDesconto:=1-((If(mv_par27==1,QSB1->B1_PPIS+QSB1->B1_PCOFINS+If(lImportado,mv_par17,If(cPlanilha=="AFTER",17,mv_par16)),0))/100)  /// Solicitado por Ralf que nos casos de AFTER nใo importado fixar ICMS de 17%
	Endif
	
	nDespesas:=(mv_par14+mv_par15+If(mv_par27==1,QSB1->B1_PPIS+QSB1->B1_PCOFINS+If(lImportado,mv_par17,If(cPlanilha=="AFTER",17,mv_par16)),0))/100
	nFatLucro:= 1-(nDespesas+((mv_par14+mv_par15)/100))
	
	If mv_par32==1
		aadd(aExcel,{cCotacao,QSB1->B1_COD,Subs(QSB1->B1_DESC,1,20),QSB1->B1_UM,nPImp,nTOTMP ,nTOTMOD ,nTOTEMB ,nTOTFER ,nTotal,;
		" ",If(mv_par27==1,If(lImportado,mv_par17,If(cPlanilha=="AFTER",17,mv_par16)),0),If(mv_par27==1,QSB1->B1_PPIS,0),	If(mv_par27==1,QSB1->B1_PCOFINS,0),	mv_par15,mv_par14,;
		nDespesas*100})
	Else
		aadd(aExcel,{cCotacao,QSB1->B1_COD,Subs(QSB1->B1_DESC,1,20),QSB1->B1_UM,nPImp,;
		" ",If(mv_par27==1,If(lImportado,mv_par17,If(cPlanilha=="AFTER",17,mv_par16)),0),If(mv_par27==1,QSB1->B1_PPIS,0),	If(mv_par27==1,QSB1->B1_PCOFINS,0),	mv_par15,mv_par14,;
		nDespesas*100})
	Endif
	aadd(aExcel2,{cCotacao,QSB1->B1_COD,Subs(QSB1->B1_DESC,1,20),QSB1->B1_UM,;
	(nTotal/(1-(nDespesas+(mv_par08/100))))*nDesconto/nTaxa*nFator,;
	(nTotal/(1-(nDespesas+(mv_par09/100))))*nDesconto/nTaxa*nFator,;
	(nTotal/(1-(nDespesas+(mv_par10/100))))*nDesconto/nTaxa*nFator,;
	(nTotal/(1-(nDespesas+(mv_par11/100))))*nDesconto/nTaxa*nFator,;
	(nTotal/(1-(nDespesas+(mv_par12/100))))*nDesconto/nTaxa*nFator,;
	(nTotal/(1-(nDespesas+(mv_par13/100))))*nDesconto/nTaxa*nFator,;
	nPImp,;
	"",;
	QSB1->B1_QE,;
	nDemAtu,;
	QSB1->B1_IPI})                                                             
	
	aadd(aExcel3,{cCotacao,QSB1->B1_COD,QSB1->B1_DESC,QSB1->B1_UM,mv_par23,;
	(nTotal2/(1-(nDespesas+(mv_par08/100))))*nDesconto/nTaxa*nFator,;
	(((nTotal2/(1-(nDespesas+(mv_par08/100))))*nDesconto/nTaxa*nFator)/((nTotal/(1-(nDespesas+(mv_par08/100))))*nDesconto/nTaxa*nFator)-1)*100})        
	
	aadd(aExcel4,{cCotacao,QSB1->B1_COD,QSB1->B1_DESC,QSB1->B1_UM,mv_par24,;
	(nTotal3/(1-(nDespesas+(mv_par08/100))))*nDesconto/nTaxa*nFator,;
	(((nTotal3/(1-(nDespesas+(mv_par08/100))))*nDesconto/nTaxa*nFator)/((nTotal/(1-(nDespesas+(mv_par08/100))))*nDesconto/nTaxa*nFator)-1)*100})        
	
	
	QSB1->(dbSkip())
End

SA1->(DBSetOrder(1))
If SA1->(DBSeek(xFilial("SA1")+mv_par21+mv_par22))
	cTitExcel:="COTACAO DE PREวOS PLANILHA "+cPlanilha+" - Cliente : "+Alltrim(SA1->A1_NOME)+" Municipio: "+Alltrim(SA1->A1_MUN)+" ("+SA1->A1_EST+")"
Else
	cTitExcel:="COTACAO DE PREวOS PLANILHA "+cPlanilha
Endif

If mv_par18==1	/// Exporta para Excel
	
	If mv_par19==2
		
		aadd(aExcel,{})
		aadd(aExcel,{})
		
		
		aadd(aExcel,aExcelCab2)
		
		For c:=1 to len(aExcel2)
			aadd(aExcel,aExcel2[c])
		Next c
		
		If mv_par33==1   /// Imprime Demandas
			
			aadd(aExcel,{})
			aadd(aExcel,{"COTACAO","CODIGO","PRODUTO","UM","LOTE",("LUCROS "+Transf(mv_par08,"@E 99.99")+" %"+cMoedaSTR)})
			
			For c:=1 to len(aExcel3)
				aadd(aExcel,aExcel3[c])
			Next c
			
			aadd(aExcel,{})
			aadd(aExcel,{"COTACAO","CODIGO","PRODUTO","UM","LOTE",("LUCROS "+Transf(mv_par08,"@E 99.99")+" %"+cMoedaSTR)})
			
			For c:=1 to len(aExcel4)
				aadd(aExcel,aExcel4[c])
			Next c
			
		Endif
		
		MsgRun("Aguarde....", "Exportando para o Excel",{||DlgToExcel({{"ARRAY",cTitExcel,aExcelCab1,aExcel}})} )
	Else
		MsgRun("Aguarde....", "Exportando para o Excel",{||fFormatExc(cTitExcel,aExcelCab1,aExcel,aExcelCab2,aExcel2,aExcelCab3,aExcel3,aExcelCab3,aExcel4)} )
	Endif
Else
	
	If len(aExcel)>0
		
		If lin > 60
			cabec(titulo," "," ",nomeprog,tamanho)
			lin := 6
		Endif
		
		
		fImprime(cTitExcel,aExcelCab1,aExcel,11)
		
		If cPlanilha=="IND"  			/// Tํtulos do relat๓rio alterados conforme solicitado por Sr Ralf.
			
			cTitExcel:="ANALISE DE LUCRO  "+cMoedaSTR+" / INDUSTRIA "
			If mv_par16==7
				cTitExcel+="Regiao Norte Nordeste Centro Oeste (+ES)"
			ElseIf mv_par16==12
				cTitExcel+="Regiใo Sul e Sudeste (-SC -ES)"
			ElseIf mv_par16==17
				cTitExcel+="Regiใo Santa Catarina"
			Endif
			
		ElseIf cPlanilha=="AFTER"
			
			cTitExcel:="ANALISE DE LUCRO  "+cMoedaSTR+" / AFTER "
			If mv_par16==7
				cTitExcel+="Regiao Norte Nordeste Centro Oeste (+ES)"
			ElseIf mv_par16==12
				cTitExcel+="Regiใo Sul e Sudeste (-SC -ES)"
			ElseIf mv_par16==17
				cTitExcel+="Regiใo Santa Catarina"
			Endif
			
		ElseIf cPlanilha=="EXP"
			cTitExcel:=	"ANALISE DE LUCRO  "+cMoedaSTR+" / EXPORTACAO "
		Else
			cTitExcel:="ANALISE DE LUCRO "+cMoedaSTR
		Endif
		
		fImprime(cTitExcel,aExcelCab2,aExcel2,14)
		
		If mv_par33==1
			cTitExcel:="ANALISE DEMANDA 2 "+cMoedaSTR
			fImprime(cTitExcel,aExcelCab3,aExcel3,14)
			
			
			cTitExcel:="ANALISE DEMANDA 3 "+cMoedaSTR
			fImprime(cTitExcel,aExcelCab3,aExcel4,14)
		Endif
		
		Roda(0,"",tamanho)
		
	Endif
	
	
	If aReturn[5] == 1
		Set Printer TO
		dbCommitall()
		ourspool(wnrel)
	Endif
	MS_FLUSH()
	
Endif

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED137    บAutor  ณMicrosiga           บ Data ณ  07/26/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo generica de impressใo dos dados em arrays            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fImprime(cTitExcel,aExcelCab1,aExcel,nLenNum)
*************************************************************
Local i,j
@ lin, 000 pSay cTitExcel
lin++
lin++

cCabec0:=""
cCabec1:=""
cCabec2:=""

For i:=1 to len(aExcelCab1)
	If i<=4
		cCabec0+=Replicate("-",Len(aExcelCab1[i])+1)
		cCabec1+=aExcelCab1[i]+"|"
		cCabec2+=Replicate("-",Len(aExcelCab1[i]))+"+"
	Else
		cCabec0+=Replicate("-",nLenNum+1)
		cCabec1+=Padl(aExcelCab1[i],nLenNum)+"|"
		cCabec2+=Replicate("-",nLenNum)+"+"
	Endif
Next i


@ lin, 000 pSay cCabec0
lin++

@ lin, 000 pSay cCabec1
lin++

@ lin, 000 pSay cCabec2
lin++

For i:=1 to len(aExcel)
	nCol:=000
	
	For j:=1 to len(aExcel[i])
		If ValType(aExcel[i][j])=="N"
			@ lin, nCol pSay Padl(Transf(aExcel[i][j],"@E 99,999.9999"),nLenNum)+"|"
			nCol+=nLenNum+1
		Else
			@ lin, nCol pSay Padr(aExcel[i][j],len(aExcelCab1[j]))+"|"
			nCol+=len(aExcelCab1[j])+1
		Endif
	Next j
	lin++
	
	If lin > 60
		@ lin, 000 pSay cCabec0
		
		cabec(titulo," "," ",nomeprog,tamanho)
		lin := 6
		
		@ lin, 000 pSay cCabec0
		lin++
		@ lin, 000 pSay cCabec1
		lin++
		@ lin, 000 pSay cCabec2
		lin++
		
	Endif
	
Next i

@ lin, 000 pSay cCabec0
lin++
lin++

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED136    บAutor  ณFabricio Cargnin    บ Data ณ  07/13/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalculo do custo atual com base na planilha de formacao de  บฑฑ
ฑฑบ          ณprecos                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VDMaPrcPla(cProduto,cPlanilha,cPergAtu)
*******************************************************
Local aArray := {}
Local nX     := 0
Local nPos   := 0
Local nCusto :=0

Private cArqMemo   := cPlanilha
Private lDirecao   := .T.
Private nQualCusto := 1
Private cProg      := "R430"

Default cPergAtu:=""

Pergunte("MTC010",.F.)

If !Empty(cPlanilha)
	SB1->(dbSetOrder(1))
	If SB1->(MsSeek(xFilial("SB1")+cProduto))
		cArqMemo := cPlanilha
		aArray   := MC010Forma("SB1",SB1->(RecNo()),98)
	Endif
Endif

If !Empty(cPergAtu)
	Pergunte(cPergAtu,.F.)
Endif

Return(aArray)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED135    บAutor  ณFabricio Cargnin    บ Data ณ  07/11/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria็ใo de perguntas do relat๓rio                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AjustaSX1(cPerg)
********************************
Local aArea := GetArea()

PutSx1(cPerg,"01","Digita Itens  	   ","","","mv_ch1","N",01,0,1,"C","",""	,"","","mv_par01","Sim","","","","Nao","","","","","","","","","","","",{"Define se serแ aberta tela de digita็ใo dos produtos do relat๓rio"},{""},{""})
PutSx1(cPerg,"02","Grupo de Venda De"	,"","","mv_ch2","C",06,0,1,"G","","SZV"	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe o Grupo  Inicial "},{""},{""})
PutSx1(cPerg,"03","Grupo de Venda Ate"	,"","","mv_ch3","C",06,0,1,"G","","SZV"	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o Grupo  Final"},{""},{""})
PutSx1(cPerg,"04","Produto de"			,"","","mv_ch4","C",15,0,1,"G","","SB1"	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o C๓digo Inicial do Produto"},{""},{""})
PutSx1(cPerg,"05","Produto Ate"			,"","","mv_ch5","C",15,0,1,"G","","SB1"	,"","","mv_par04","","","","","","","","","","","","","","","","",{"Informe o C๓digo Final do Produto"},{""},{""})
PutSx1(cPerg,"06","Grupo de Produto De"	,"","","mv_ch6","C",06,0,1,"G","","SBM"	,"","","mv_par05","","","","","","","","","","","","","","","","",{"Informe o Grupo  Inicial "},{""},{""})
PutSx1(cPerg,"07","Grupo de Produto Ate","","","mv_ch7","C",06,0,1,"G","","SBM"	,"","","mv_par06","","","","","","","","","","","","","","","","",{"Informe o Grupo  Final"},{""},{""})
PutSx1(cPerg,"08","Margem Lucro 1      ","","","mv_ch8","N",05,2,1,"G","",""	,"","","mv_par08","","","","","","","","","","","","","","","","",{"Informe o Lucro 1"},{""},{""})
PutSx1(cPerg,"09","Margem Lucro 2      ","","","mv_ch9","N",05,2,1,"G","",""	,"","","mv_par09","","","","","","","","","","","","","","","","",{"Informe o Lucro 2"},{""},{""})
PutSx1(cPerg,"10","Margem Lucro 3      ","","","mv_cha","N",05,2,1,"G","",""	,"","","mv_par10","","","","","","","","","","","","","","","","",{"Informe o Lucro 3"},{""},{""})
PutSx1(cPerg,"11","Margem Lucro 4      ","","","mv_chb","N",05,2,1,"G","",""	,"","","mv_par11","","","","","","","","","","","","","","","","",{"Informe o Lucro 4"},{""},{""})
PutSx1(cPerg,"12","Margem Lucro 5      ","","","mv_chc","N",05,2,1,"G","",""	,"","","mv_par12","","","","","","","","","","","","","","","","",{"Informe o Lucro 5"},{""},{""})
PutSx1(cPerg,"13","Margem Lucro 6      ","","","mv_chd","N",05,2,1,"G","",""	,"","","mv_par13","","","","","","","","","","","","","","","","",{"Informe o Lucro 6"},{""},{""})
PutSx1(cPerg,"14","Despesas TOTAIS %   ","","","mv_che","N",05,2,1,"G","",""	,"","","mv_par14","","","","","","","","","","","","","","","","",{"Informe o fator para "},{"despesas ADM,VENDAS, Etc.."},{""})
PutSx1(cPerg,"15","Comissao %          ","","","mv_chf","N",05,2,1,"G","",""	,"","","mv_par15","","","","","","","","","","","","","","","","",{"Informe o % de comissao"},{""},{""})
PutSx1(cPerg,"16","ICMS Nacional       ","","","mv_chg","N",05,2,1,"G","",""	,"","","mv_par16","","","","","","","","","","","","","","","","",{"ICMS aplica para produtos Nacionais"},{""},{""})
PutSx1(cPerg,"17","ICMS Importados     ","","","mv_chh","N",05,2,1,"G","",""	,"","","mv_par17","","","","","","","","","","","","","","","","",{"ICMS aplica para produtos Importados"},{""},{""})
PutSx1(cPerg,"18","Tipo Relatorio	   ","","","mv_chi","N",01,0,1,"C","",""	,"","","mv_par18","Excel","","","","Tela","","","","","","","","","","","",{"Define se exporta informa็๕es "},{"para Excel ou gera "},{"relatorio em tela"})
PutSx1(cPerg,"19","Formato			   ","","","mv_chj","N",01,0,1,"C","",""	,"","","mv_par19","Tabela","","","","Sem Formata็ใo","","","","","","","","","","","",{"Define se exporta informa็๕es  "},{"no modelo de Tabela ou"},{"C้lulas sem formata็ใo"})
PutSx1(cPerg,"20","Codigo da Cota็ใo   ","","","mv_chk","C",10,0,1,"G","",""	,"","","mv_par20","","","","","","","","","","","","","","","","",{"Informe o numero da cotacao (informativo)"},{""},{""})
PutSx1(cPerg,"21","Cliente             ","","","mv_chl","C",06,0,1,"G","","SA1"	,"","","mv_par21","","","","","","","","","","","","","","","","",{"Informe o cliente da cotacao"},{""},{""})
PutSx1(cPerg,"22","Loja                ","","","mv_chm","C",04,0,1,"G","",""	,"","","mv_par22","","","","","","","","","","","","","","","","",{"Informe a Loja do cliente   "},{""},{""})
PutSx1(cPerg,"23","Demanda 2	       ","","","mv_chn","N",10,2,1,"G","",""	,"","","mv_par23","","","","","","","","","","","","","","","","",{"Informe a demanda 2 para a cแlculo do custo de setup"},{""},{""})
PutSx1(cPerg,"24","Demanda 3           ","","","mv_cho","N",10,2,1,"G","",""	,"","","mv_par24","","","","","","","","","","","","","","","","",{"Informe o demanda 3 para a cแlculo do custo de setup"},{""},{""})
PutSx1(cPerg,"25","Planilha de Formacao","","","mv_chp","C",10,0,1,"G","",""	,"","","mv_par25","","","","","","","","","","","","","","","","",{"Informe a planilha AFTER,"},{"IND ou "},{"EXP"})
PutSx1(cPerg,"26","%Limite Prod.Nacional","","","mv_chq","N",05,2,1,"G","",""	,"","","mv_par26","","","","","","","","","","","","","","","","",{"Limite Percentual minimo que define que produto ้ nacional (Normalmente 40%)"},{""},{""})
PutSx1(cPerg,"27","Moeda  			   ","","","mv_chr","N",01,0,1,"C","",""	,"","","mv_par27","Reais","","","","Dolar","","","Euro","","","","","","","","",{"Define se deve converter"},{"pela taxa de moeda informada"},{""})
PutSx1(cPerg,"28","Taxa Moeda		   ","","","mv_chs","N",08,4,1,"G","",""	,"","","mv_par28","","","","","","","","","","","","","","","","",{"Taxa de conversao "},{"quando a moeda for diferente "},{"de reais"})
PutSx1(cPerg,"29","Cliente Zona Franca?","","","mv_cht","N",01,0,1,"C","",""	,"","","mv_par29","Sim","","","","Nao","","","","","","","","","","","",{"Define desconto dos impostos"},{"da ZONA FRANCA"},{""})
PutSx1(cPerg,"30","Fator % Desc.AFTER  ","","","mv_chu","N",10,4,1,"G","",""	,"","","mv_par30","","","","","","","","","","","","","","","","",{"Fator de multiplicacao"},{"para desconto da "},{"planilha AFTER"})
PutSx1(cPerg,"31","Fator % Desc.NACIONAL","","","mv_chv","N",10,4,1,"G","",""	,"","","mv_par31","","","","","","","","","","","","","","","","",{"Fator de multiplicacao"},{"para desconto da "},{"produto NACIONAL"})
PutSx1(cPerg,"32","Imprime Custos?     ","","","mv_chx","N",01,0,1,"C","",""	,"","","mv_par32","Sim","","","","Nao","","","","","","","","","","","",{"Define se imprime custos"},{"no relatorio"},{""})
PutSx1(cPerg,"33","Imprime Demandas?   ","","","mv_chz","N",01,0,1,"C","",""	,"","","mv_par33","Sim","","","","Nao","","","","","","","","","","","",{"Define se imprime cแlculo"},{"de demandas"},{""})
PutSx1(cPerg,"34","Tipo de Produto de"	,"","","mv_ch01","C",02,0,1,"G","",""	,"","","mv_par34","","","","","","","","","","","","","","","","",{"Informe o Tipo Inicial "},{""},{""})
PutSx1(cPerg,"35","Tipo de Produto ate"	,"","","mv_ch02","C",02,0,1,"G","",""	,"","","mv_par35","","","","","","","","","","","","","","","","",{"Informe o Tipo Final"},{""},{""})


RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED136    บAutor  ณFabricio Cargnin    บ Data ณ  07/14/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera relatorio em formato de tabela do Excel                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fFormatExc(cTitExcel,aExcelCab1,aExcel1,aExcelCab2,aExcel2,aExcelCab3,aExcel3,aExcelCab4,aExcel4)
*****************************************************************************************************************
Local cTitulo:=cTitExcel
Local cSheet :="Analise de Cotacao"
Local c
oExcel := FWMsExcelEx():New()


oExcel:AddworkSheet(cSheet)
oExcel:AddTable(cSheet,cTitulo)


For c:=1 to len(aExcelCab1)
	If ValType(aExcel1[1][c])=="C"
		nTipo:=1
		nAlin:=1
		lTotal:=.F.
	ElseIf ValType(aExcel1[1][c])=="N"
		nTipo:=2
		nAlin:=3
		lTotal:=.F.
	ElseIf ValType(aExcel1[1][c])=="D"
		nTipo:=4
		nAlin:=2
		lTotal:=.F.
	Else
		nTipo:=1
		nAlin:=1
		lTotal:=.F.
	Endif
	oExcel:AddColumn(cSheet,cTitulo,aExcelCab1[c],nAlin,nTipo,lTotal)
	/*
	If c>20
	oExcel:SetCelBgColor("#000666")
	ElseIf c>10
	oExcel:SetCelBgColor("#D7BCFB")
	Else
	oExcel:SetCelBgColor("#000333")
	Endif
	*/
Next c

For c:=1 to len(aExcel1)
	oExcel:SetLineBold(.F.)
	oExcel:AddRow(cSheet,cTitulo,aExcel1[c])
Next c



If cPlanilha=="IND"  			/// Tํtulos do relat๓rio alterados conforme solicitado por Sr Ralf.
	
	cTitulo:="ANALISE DE LUCRO  "+cMoedaSTR+" / INDUSTRIA "
	If mv_par16==7
		cTitulo+="Regiao Norte Nordeste Centro Oeste (+ES)"
	ElseIf mv_par16==12
		cTitulo+="Regiใo Sul e Sudeste (-SC -ES)"
	ElseIf mv_par16==17
		cTitulo+="Regiใo Santa Catarina"
	Endif
	
ElseIf cPlanilha=="AFTER"
	
	cTitulo:="ANALISE DE LUCRO  "+cMoedaSTR+" / AFTER "
	If mv_par16==7
		cTitulo+="Regiao Norte Nordeste Centro Oeste (+ES)"
	ElseIf mv_par16==12
		cTitulo+="Regiใo Sul e Sudeste (-SC -ES)"
	ElseIf mv_par16==17
		cTitulo+="Regiใo Santa Catarina"
	Endif
	
ElseIf cPlanilha=="EXP"
	cTitulo:=	"ANALISE DE LUCRO  "+cMoedaSTR+" / EXPORTACAO "
Else
	cTitulo:="ANALISE DE LUCRO "+cMoedaSTR
Endif

cSheet :="Lucro"
oExcel:AddworkSheet(cSheet)
oExcel:AddTable(cSheet,cTitulo)

For c:=1 to len(aExcelCab2)
	If ValType(aExcel2[1][c])=="C"
		nTipo:=1
		nAlin:=1
		lTotal:=.F.
	ElseIf ValType(aExcel2[1][c])=="N"
		nTipo:=2
		nAlin:=3
		lTotal:=.F.
	ElseIf ValType(aExcel2[1][c])=="D"
		nTipo:=4
		nAlin:=2
		lTotal:=.F.
	Else
		nTipo:=1
		nAlin:=1
		lTotal:=.F.
	Endif
	oExcel:AddColumn(cSheet,cTitulo,aExcelCab2[c],nAlin,nTipo,lTotal)
	
	
Next c

For c:=1 to len(aExcel2)
	oExcel:SetLineBold(.F.)
	oExcel:AddRow(cSheet,cTitulo,aExcel2[c])
Next c

If mv_par33==1
	
	cTitulo:="Simulacao Demanda 2"
	cSheet :="Demanda2"
	oExcel:AddworkSheet(cSheet)
	oExcel:AddTable(cSheet,cTitulo)
	
	For c:=1 to len(aExcelCab3)
		If ValType(aExcel3[1][c])=="C"
			nTipo:=1
			nAlin:=1
			lTotal:=.F.
		ElseIf ValType(aExcel3[1][c])=="N"
			nTipo:=2
			nAlin:=3
			lTotal:=.F.
		ElseIf ValType(aExcel3[1][c])=="D"
			nTipo:=4
			nAlin:=2
			lTotal:=.F.
		Else
			nTipo:=1
			nAlin:=1
			lTotal:=.F.
		Endif
		oExcel:AddColumn(cSheet,cTitulo,aExcelCab3[c],nAlin,nTipo,lTotal)
		
	Next c
	
	
	For c:=1 to len(aExcel3)
		oExcel:SetLineBold(.F.)
		oExcel:AddRow(cSheet,cTitulo,aExcel3[c])
	Next c
	
	
	cTitulo:="Simulacao Demanda 3"
	cSheet :="Demanda3"
	oExcel:AddworkSheet(cSheet)
	oExcel:AddTable(cSheet,cTitulo)
	
	For c:=1 to len(aExcelCab4)
		If ValType(aExcel4[1][c])=="C"
			nTipo:=1
			nAlin:=1
			lTotal:=.F.
		ElseIf ValType(aExcel4[1][c])=="N"
			nTipo:=2
			nAlin:=3
			lTotal:=.F.
		ElseIf ValType(aExcel4[1][c])=="D"
			nTipo:=4
			nAlin:=2
			lTotal:=.F.
		Else
			nTipo:=1
			nAlin:=1
			lTotal:=.F.
		Endif
		oExcel:AddColumn(cSheet,cTitulo,aExcelCab4[c],nAlin,nTipo,lTotal)
		
	Next c
	
	For c:=1 to len(aExcel4)
		oExcel:SetLineBold(.F.)
		oExcel:AddRow(cSheet,cTitulo,aExcel4[c])
	Next c
	
Endif

oExcel:Activate()
oExcel:GetXMLFile("VED137.xml")

CpyS2T("VED137.xml", "C:\SMARTCLIENT\" )

ShellExecute("Open", "C:\SMARTCLIENT\VED137.xml","Excel", "C:\",1 )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED137    บAutor  ณFabricio Cargnin    บ Data ณ  07/14/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCom base na estrutura de produtos busca roteiros de todos   บฑฑ
ฑฑบ          ณos componentes                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCalcMOD()
**************************
Local i
Private aRoteiro:={}

SB1->(DBSetOrder(1))
SG1->(DBSetOrder(1))

For i:=1 to len(aPlan)
	If SB1->(DBSeek(xFilial("SB1")+aPlan[i][4]))
		BuscaMOD(aPlan[i][4],aPlan[i][5],i)
	Endif
Next i

Return aRoteiro
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED137    บAutor  ณFabricio Cargnin    บ Data ณ  07/14/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca as informa็๕es do roteiro de opera็๕es                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function BuscaMOD(cProd,nQuant,i)
****************************************
Local cRotOper:=If(Empty(SB1->B1_OPERPAD),"01",SB1->B1_OPERPAD)

SG2->(DBSetOrder(1))
SH1->(DBSetOrder(1))
SG2->(DBSeek(xFilial("SG2")+cProd+cRotOper))

While SG2->(!Eof()) .and. xFilial("SG2")==SG2->G2_FILIAL.and. ;
	SG2->G2_PRODUTO==SB1->B1_COD .and. SG2->G2_CODIGO==cRotOper
	
	If SH1->(DBSeek(xFilial("SH1")+SG2->G2_RECURSO))
		aadd(aRoteiro,{SH1->H1_CCUSTO, SG2->G2_LOTEPAD, SG2->G2_TEMPAD, SG2->G2_SETUP,nQuant,i })
	Endif
	
	SG2->(DBSkip())
End

Return aRoteiro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED137    บAutor  ณFabricio Cargnin    บ Data ณ  07/14/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSeleciona os itens que deseja formatar a cotacao            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fSelItens()
***************************
Local nUsado	:= 0
Local cProdIn   :=""


SX3->(DBSetOrder(2))

SX3->(DbSeek("B1_COD"))
////aAdd(aHeader,{Trim(X3Titulo())    ,SX3->X3_Campo, SX3->X3_Picture, SX3->X3_Tamanho,   SX3->X3_Decimal, SX3->X3_Valid,SX3->X3_Usado,SX3->X3_Tipo,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX})
Aadd(aHeader,{Trim("Produto") , "CODIGO" , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"Vazio().or.U_VLDB1137()","",SX3->X3_TIPO,"SB1",""})
nUsado ++

Aadd(aHeader,{Trim("Cotacao") , "COTACAO" , "@!" , 15 , 0,"","","C"})
nUsado ++

Aadd(aCols,Array(nUsado+1))
aCols[1][1] := CriaVar("B1_COD",.F.)
aCols[1][2] := CriaVar("B1_COD",.F.)
aCols[1][3] := .F.

oMainWnd:ReadClientCoords()
oDlg := MsDialog():New(oMainWnd:nTop+100,oMainWnd:nLeft+100,oMainWnd:nBottom-100,oMainWnd:nRight-100,OemToAnsi("Sele็ใo de Produtos da Cota็ใo"),,,.F.,,,,,oMainWnd,.T.,,,.F.)

oPnl := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)   //// Painel total
oPnl:Align := CONTROL_ALIGN_ALLCLIENT

oPnlTop := TPanel():New(nil,nil,,oPnl,,.T.,.F.,,,1,1,,) //// Painel Topo
oPnlTop:Align := CONTROL_ALIGN_ALLCLIENT

oPnlBot := TPanel():New(nil,nil,,oPnl,,.T.,.F.,,,30,30,,) /// Painel inferior
oPnlBot:Align := CONTROL_ALIGN_BOTTOM

@ 001,001 To (oPnlTop:nClientHeight/2)-015 ,(oPnlTop:nClientWidth/2)-001  Label oemtoansi("Produtos") Of oPnlTop Pixel

MBPro := MsNewGetDados():New(010, 010, (oPnlTop:nClientHeight/2)-020, (oPnlTop:nClientWidth/2)-005, GD_INSERT+GD_UPDATE+GD_DELETE ,"AllwaysTrue","AllwaysTrue" , ,{"CODIGO","COTACAO"} , , , , , , oPnlTop  ,aHeader,aCols)

oBotaoOK	:= TButton():New(005,440,"&Confirmar",oPnlBot,{|| cProdIn:=fConfirma()},50,20,,oFont08,,.T.)
oBotaoCan	:= TButton():New(005,505,"&Fechar",oPnlBot,{|| oDlg:End()},50,20,,oFont08,,.T.)

Activate Dialog oDlg Centered

Return cProdIn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED137    บAutor  ณFabricio Cargnin    บ Data ณ  07/14/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta retorno do filtro de produtos para cota็ใo            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fConfirma()
***************************
Local i
Local cProdIn:="''"

For i:=1 to len(MBPro:Acols)
	If !MBPro:Acols[i][Len(MBPro:aHeader)+1]
		cProdIn+=",'"+MBPro:aCols[i][1]+"'"
	Endif
Next i

oDlg:End()

Return cProdIn



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED137    บAutor  ณMicrosiga           บ Data ณ  07/22/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function VLDB1137()
************************
Local lRet

SB1->(DBSetOrder(1))

lRet:=SB1->(DBSeek(xFilial("SB1")+M->CODIGO))

If !lRet
	Alert("Produto Invalido!")
Endif

Return lRet


