#include "rwmake.ch"
#include "topconn.ch"
#INCLUDE "protheus.CH"
#INCLUDE "FWPrintSetup.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED135    บAutor  ณFabricio Cargnin    บ Data ณ  11/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio de simulacao de rentabilidade por produto         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
USer function VED136
********************
Local cSavCur1:=""
Local cSavRow1:=""
Local cSavCol1:=""
Local cSavCor1:=""
Local cSavScr1:=""
Local CbTxt:=""
Local CbCont:=""
Local cabec1:=""
Local cabec2:=""
Local cabec3:=""
Local wnrel:=""
Local nOrdem:=0
Local tamanho:="G"  //M=132 colunas, P=80 colunas, G=220 colunas
Local titulo :="Relatorio de Simulacao de Rentabilidade "
Local cDesc1 :="Este relatorio emite a relacao de produtos com simulacao de rentabilidade  conforme parโmetros"
Local CDesc2 :=""
Local cDesc3 :=""
Local cString:="SC5"
Local nomeprog:="VED136"

Private cPlanilha	:="STANDARD"
Private cPerg		:="VED136"

Private nLastKey:= 0
Private aReturn:={ "Especial", 1,"Administracao", 1, 2, 1, "",1 }

AjustaSX1(cPerg)

cbText   := space(10)
cbCont   := 0

wnrel    	:= "VED136"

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

//			     	     10			20		  30	   40   	 50		   60		 70 	   80         90        100       110       120       130       140       150       160       170       180       190       200       220
//           	 123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
cabec1	:=  " D2_QUANT 	  D2_VALFRE 	 FATUR TOTAL  D2_EST	REGIAO	VLR TOTAL DESP	STD TOTAL	LUCR R$	LUCR %"
cabec2	:= ""

titulo 	:= "Analise de Rentabilidade"

RptStatus({|| GeraRel() })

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

Static Function GeraRel()
****************************
Local lin   := 80
Local nFatorEX:=SuperGetMV("VD_FT135EX",.F.,20.45)      //// Markup Exporta็ใo
Local nFatorMI:=SuperGetMV("VD_FT135MI",.F.,18.45) 		//// Markup Mercado Interno
Local aExcel:={}
Local cQuery
Local nCusAtual
Local cPesos:=Alltrim(GETMV("MV_PESOS"))
Local nMeses:=0
Local i

For i:=1 to 12
    nMeses+=val(Substring(cPesos,i,1))
Next i

cQuery:=" SELECT DA1_CODPRO, B1_DESC, B1_UM, B1_TIPO, B1_GRVENDA, B1_GRUPO, DA1_PRCVEN, B1_ORIGEM, (CASE B1_PCOFINS WHEN 0 THEN 0.65 ELSE B1_PCOFINS END) B1_PCOFINS, (CASE B1_PPIS WHEN 0 THEN 3 ELSE B1_PPIS END) B1_PPIS, B1_GRTRIB, "
cQuery+=" 		(SELECT SUM(B3_MEDIA*"+STR(nMeses)+") FROM "+RetSqlTab("SB3")+" WHERE  B3_FILIAL IN ('01','03') AND B3_COD=DA1_CODPRO AND "+RetSqlDel("SB3")+") AS B3_MEDIA, "
cQuery+=" 		(SELECT SUM(B2_QATU) FROM "+RetSqlTab("SB2")+" WHERE "+RetSqlFil("SB2")+" AND B2_COD=DA1_CODPRO AND "+RetSqlDel("SB2")+") AS B2_QATU, "
If mv_par18==1
	cQuery+=" 		(SELECT B2_CM1 FROM "+RetSqlTab("SB2")+" WHERE "+RetSqlFil("SB2")+" AND B2_COD=DA1_CODPRO AND B2_LOCAL=B1_LOCPAD AND "+RetSqlDel("SB2")+") AS CM1 "
Else
	cQuery+=" 		(SELECT B9_CM1 FROM "+RetSqlTab("SB9")+" WHERE "+RetSqlFil("SB9")+" AND B9_COD=DA1_CODPRO AND B9_LOCAL=B1_LOCPAD AND B9_DATA='"+DTOS(mv_par19)+"' AND "+RetSqlDel("SB9")+") AS CM1 "
Endif
cQuery+=" FROM "+RetSqlTab("DA1")+","+RetSqlTab("SB1")
cQuery+=" WHERE "
cQuery+=" 	"+RetSqlFil("DA1")
cQuery+=" 	AND DA1_CODTAB='"+mv_par07+"'"
cQuery+=" 	AND "+RetSqlFil("SB1")
cQuery+=" 	AND B1_COD=DA1_CODPRO "
cQuery+=" 	AND B1_COD BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
cQuery+=" 	AND B1_GRVENDA BETWEEN'"+mv_par01+"' AND '"+mv_par02+"'"
cQuery+=" 	AND B1_GRUPO   BETWEEN '"+mv_par05+"' AND '"+mv_par06+"'"
cQuery+=" 	AND "+RetSqlDel("DA1")
cQuery+=" 	AND "+RetSqlDel("SB1")
cQuery+=" 	ORDER BY DA1_CODPRO "

If Select("QDA1") <> 0
	dbSelectArea("QDA1")
	dbCloseArea("QDA1")
Endif

TCQUERY cQuery NEW ALIAS "QDA1"

If mv_par15==1	/// Exporta para Excel
	aExcelCab:={"Codigo","Produto","UM","Tipo","Grupo Vendas","Grupo","Custo STD Atual","Estoque","Excesso","Excesso "+Transf(mv_par20,"999")+" Meses","Demanda Mensal "+Transf(mv_par20,"999")+" Meses",;
	"Custo M้dio","Tabela Atual "+mv_par07,"Pre็o Liquido","Lucro %","Novo Lucro %",;
	"Novo Pre็o Tabela STD","Pre็o Liquido STD","Lucro % STD","Variacao Pre็o Tabela Atual x Nova STD","Novo Pre็o Tabela M้dio","Pre็o Liquido M้dio",;
	"Lucro % Medio","Variacao Pre็o Tabela Atual x Novo Medio",;
	"Pre็o Tabela "+mv_par07+" Atual","Pre็o Liquido","Lucro % Considerando Custo M้dio " }
Endif

nFatDesc1:=(1-(mv_par08/100))*(1-(mv_par09/100))*(1-(mv_par10/100))*(1-(mv_par11/100)) /// Soma dos descontos

nFatDesc2:=1 									/// Fator dos descontos em cascata
nFatDesc2:=nFatDesc2/((100-mv_par08)/100)
nFatDesc2:=nFatDesc2/((100-mv_par09)/100)
nFatDesc2:=nFatDesc2/((100-mv_par10)/100)
nFatDesc2:=nFatDesc2/((100-mv_par11)/100)

While QDA1->(!EOF())
	
	DBSelectArea("SB1")
	SB1->(DBSeek(xFilial("SB1")+QDA1->DA1_CODPRO))
	
	MsgRun("Aguarde....", "Calculando Custo do produto "+QDA1->DA1_CODPRO,{||nCusAtual:=VDMaPrcPla(QDA1->DA1_CODPRO,cPlanilha,"VED136")} )
	
	nCMedio:=QDA1->CM1
	
	nExcQ12M:=Max(QDA1->B2_QATU-(QDA1->B3_MEDIA*mv_par20),0)
	nExcV12M:=nExcQ12M*(nCMedio)
	
	If substr(QDA1->B1_GRTRIB,1,3)$'/002/003/005/006/012/012/015/016/'
		lImportado:=.T.
	Else
		lImportado:=.F.
	Endif
	
	nDespesas:=(mv_par12+QDA1->B1_PPIS+QDA1->B1_PCOFINS+If(lImportado,mv_par14,mv_par13))/100
	nFatLucro:= 1-(nDespesas+(mv_par17/100))

	If mv_par15==1	/// Exporta para Excel
		
		aadd(aExcel,{QDA1->DA1_CODPRO,QDA1->B1_DESC,QDA1->B1_UM,QDA1->B1_TIPO,QDA1->B1_GRVENDA,QDA1->B1_GRUPO,nCusAtual,QDA1->B2_QATU,nExcQ12M,nExcV12M,QDA1->B3_MEDIA/nMeses,;
		nCMedio,QDA1->DA1_PRCVEN,;
		QDA1->DA1_PRCVEN*nFatDesc1,;  /// Coluna N
		(((QDA1->DA1_PRCVEN*nFatDesc1)-(QDA1->DA1_PRCVEN*nFatDesc1*nDespesas)-nCusAtual)/(QDA1->DA1_PRCVEN*nFatDesc1))*100,; /// Coluna O -  Lucro da tabela com custo atual
		mv_par17,;  	/// Coluna P  Rejuste programado
		(nCusAtual/nFatLucro)*nFatDesc2,;  /// Coluna Q - Pre็o com reajuste programado
		(nCusAtual/nFatLucro),; /// Coluna R - Pre็o programado com descontos
		(((nCusAtual/nFatLucro)-((nCusAtual/nFatLucro)*nDespesas)-nCusAtual)/((nCusAtual/nFatLucro)))*100,; /// Coluna S -  Lucro 
		(((nCusAtual/nFatLucro)/(QDA1->DA1_PRCVEN*nFatDesc1))-1)*100,;	/// Coluna T -  Varia็ใo entre pre็o da tabela e atual 
		(nCMedio/nFatLucro)*nFatDesc2,;  /// Coluna U - Pre็o com reajuste programado considerando m้dio
		(nCMedio/nFatLucro),; /// Coluna V - Pre็o programado com descontos
		(((nCMedio/nFatLucro)-((nCMedio/nFatLucro)*nDespesas)-nCMedio)/((nCMedio/nFatLucro)))*100,; /// Coluna W -  Lucro 
		(((nCMedio/nFatLucro)/(QDA1->DA1_PRCVEN*nFatDesc1))-1)*100,;	/// Coluna X -  Varia็ใo entre pre็o da tabela e atual com m้dio
		QDA1->DA1_PRCVEN,;  //// Coluna Y Pre็o de tabela Atual
		QDA1->DA1_PRCVEN*nFatDesc1,;  /// Coluna Z Pre็o com desconto
		(((QDA1->DA1_PRCVEN*nFatDesc1)-(QDA1->DA1_PRCVEN*nFatDesc1*nDespesas)-nCMedio)/(QDA1->DA1_PRCVEN*nFatDesc1))*100}); /// Coluna AA -  Lucro da tabela com custo MEDIO
	
	Else
		
		if lin > 60
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
			lin := 8
		endif
		
		If mv_par01==1  /// Sint้tico
			
			
		Else  ///Analํtico
			
			///			@ lin, 015 PSAY SZL->ZL_CAIXA
			///			@ lin, 049 PSAY SZL->ZL_QTDLIB PICTURE "@E 999,999.99"
			
		Endif
	Endif
	
	QDA1->(dbSkip())
End

If mv_par15==1	/// Exporta para Excel
	
	cTitExcel:="ANALISE DE RENTABILIDADE "
	
	If mv_par16==2
		MsgRun("Aguarde....", "Exportando para o Excel",{||DlgToExcel({{"ARRAY",cTitExcel,aExcelCab,aExcel}})} )
	Else
		MsgRun("Aguarde....", "Exportando para o Excel",{||fFormatExc(aExcelCab,aExcel)} )
	Endif
Else
	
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

If ValType(aArray) == "A"
	nCusto:=aArray[1][6]   /// Rever
Endif

If !Empty(cPergAtu)
	Pergunte(cPergAtu,.F.)
Endif

Return(nCusto)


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

PutSx1(cPerg,"01","Grupo de Venda De"	,"","","mv_ch1","C",06,0,1,"G","","SZV"	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe o Grupo  Inicial "},{""},{""})
PutSx1(cPerg,"02","Grupo de Venda Ate"	,"","","mv_ch2","C",06,0,1,"G","","SZV"	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o Grupo  Final"},{""},{""})
PutSx1(cPerg,"03","Produto de"			,"","","mv_ch3","C",15,0,1,"G","","SB1"	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o C๓digo Inicial do Produto"},{""},{""})
PutSx1(cPerg,"04","Produto Ate"			,"","","mv_ch4","C",15,0,1,"G","","SB1"	,"","","mv_par04","","","","","","","","","","","","","","","","",{"Informe o C๓digo Final do Produto"},{""},{""})
PutSx1(cPerg,"05","Grupo de Produto De"	,"","","mv_ch5","C",06,0,1,"G","","SBM"	,"","","mv_par05","","","","","","","","","","","","","","","","",{"Informe o Grupo  Inicial "},{""},{""})
PutSx1(cPerg,"06","Grupo de Produto Ate","","","mv_ch6","C",06,0,1,"G","","SBM"	,"","","mv_par06","","","","","","","","","","","","","","","","",{"Informe o Grupo  Final"},{""},{""})
PutSx1(cPerg,"07","Tabela de Precos    ","","","mv_ch7","C",06,0,1,"G","","DA0"	,"","","mv_par07","","","","","","","","","","","","","","","","",{"Informe a Tabela de Precos"},{""},{""})
PutSx1(cPerg,"08","Desconto 1          ","","","mv_ch8","N",05,2,1,"G","",""	,"","","mv_par08","","","","","","","","","","","","","","","","",{"Informe o Desconto 1"},{""},{""})
PutSx1(cPerg,"09","Desconto 2          ","","","mv_ch9","N",05,2,1,"G","",""	,"","","mv_par09","","","","","","","","","","","","","","","","",{"Informe o Desconto 2"},{""},{""})
PutSx1(cPerg,"10","Desconto 3(A vista) ","","","mv_cha","N",05,2,1,"G","",""	,"","","mv_par10","","","","","","","","","","","","","","","","",{"Informe o Desconto 3"},{""},{""})
PutSx1(cPerg,"11","Desconto 4(ICMS)    ","","","mv_chb","N",05,2,1,"G","",""	,"","","mv_par11","","","","","","","","","","","","","","","","",{"Informe o Desconto 4"},{""},{""})
PutSx1(cPerg,"12","Despesas TOTAIS %   ","","","mv_chc","N",05,2,1,"G","",""	,"","","mv_par12","","","","","","","","","","","","","","","","",{"Informe o fator para despesas ADM,VENDAS, Etc.."},{""},{""})
PutSx1(cPerg,"13","ICMS Nacional       ","","","mv_chd","N",05,2,1,"G","",""	,"","","mv_par13","","","","","","","","","","","","","","","","",{"ICMS aplica para produros Nacionais"},{""},{""})
PutSx1(cPerg,"14","ICMS Importados     ","","","mv_che","N",05,2,1,"G","",""	,"","","mv_par14","","","","","","","","","","","","","","","","",{"ICMS aplica para produros Importados"},{""},{""})
PutSx1(cPerg,"15","Tipo Relatorio	   ","","","mv_chf","N",01,0,1,"C","",""	,"","","mv_par15","Excel","","","","Tela","","","","","","","","","","","",{"Define se exporta informa็๕es para Excel ou gera relatorio em tela"},{""},{""})
PutSx1(cPerg,"16","Formato			   ","","","mv_chg","N",01,0,1,"C","",""	,"","","mv_par16","Tabela","","","","Sem Formata็ใo","","","","","","","","","","","",{"Define se exporta informa็๕es no modelo de Tabela ou C้lulas sem formata็ใo"},{""},{""})
PutSx1(cPerg,"17","Lucro Novo          ","","","mv_chh","N",05,2,1,"G","",""	,"","","mv_par17","","","","","","","","","","","","","","","","",{"Informe o % de Lucro para novo cแlculo"},{""},{""})
PutSx1(cPerg,"18","Custo M้dio		   ","","","mv_chi","N",01,0,1,"C","",""	,"","","mv_par18","Atual","","","","Fechamento","","","","","","","","","","","",{"Define qual custo m้dio deve ser considerado no relat๓rio"},{""},{""})
PutSx1(cPerg,"19","Data Fechamento"		,"","","mv_chj","D",08,0,1,"G","",""	,"","","mv_par19","","","","","","","","","","","","","","","","",{"Caso informado Custo M้dio do Fechamento Informar esta Data "},{""},{""})
PutSx1(cPerg,"20","Meses Demanda       ","","","mv_chk","N",03,0,1,"G","",""	,"","","mv_par20","","","","","","","","","","","","","","","","",{"Informe n๚mero de meses para cแlculo da demanda"},{""},{""})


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

Static Function fFormatExc(aExcelCab,aExcel)
********************************************
Local cTitulo:="Analise de Lucratividade"
Local cSheet :="Analise"
Local c
oExcel := FWMsExcelEx():New()
oExcel:AddworkSheet(cSheet)
oExcel:AddTable (cSheet,cTitulo)

For c:=1 to len(aExcelCab)
	If ValType(aExcel[1][c])=="C"
		nTipo:=1
		nAlin:=1
		lTotal:=.F.
	ElseIf ValType(aExcel[1][c])=="N"
		nTipo:=2
		nAlin:=3
		lTotal:=.F.
	ElseIf ValType(aExcel[1][c])=="D"
		nTipo:=4
		nAlin:=2
		lTotal:=.F.
	Else
		nTipo:=1
		nAlin:=1
		lTotal:=.F.
	Endif
	oExcel:AddColumn(cSheet,cTitulo,aExcelCab[c],nAlin,nTipo,lTotal)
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

For c:=1 to len(aExcel)
	oExcel:SetLineBold(.F.)
	oExcel:AddRow(cSheet,cTitulo,aExcel[c])
Next c

oExcel:Activate()
oExcel:GetXMLFile("VED136.xml")

CpyS2T("VED136.xml", "C:\SMARTCLIENT\" )

ShellExecute("Open", "C:\SMARTCLIENT\VED136.xml","Excel", "C:\",1 )

Return

