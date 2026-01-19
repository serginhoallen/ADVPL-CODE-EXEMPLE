#include "rwmake.ch"
#include "topconn.ch"
#INCLUDE "SET.CH"
#INCLUDE "protheus.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED143    บAutor  ณFabricio Cargnin    บ Data ณ  11/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio de faturamento com lucratividade departamento de  บฑฑ
ฑฑบ          ณcustos                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED143()
**********************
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
Local nOrdem:=0
Local cDesc1 :="Este relatorio emite a estatistica de entregas x datas de expedi็ใo"
Local CDesc2 :=""
Local cDesc3 :=""
Local cString:="SC5"

Private cPerg		:="VED143"

Private lin   := 80
Private tamanho:="G"  //M=132 colunas, P=80 colunas, G=220 colunas
Private titulo :="Relatorio de Faturamento x Lucratividade"
Private nomeprog:="VED143"

Private nLastKey:= 0
Private aReturn:={ "Especial", 1,"Administracao", 1, 2, 1, "",1 }
Private wnrel:=""

AjustaSX1(cPerg)

cbText   := space(10)
cbCont   := 0

wnrel    	:= "VED143"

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

titulo 	:= "Estatistica de entregas"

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
Local cReg  := space(06)
Local aExcel:={}

Local nTTotal	:=0

Local cQuery:=""



cQuery+=" SELECT  Z06_PEDIDO, A1_NOME, SUM(Z06_QTLIB) QTD_LIBERADA, MAX(REPLACE(CONVERT(date,Z06_DITEM),'-','')) Z06_DTLBEX, MAX(C5_ENTREG) C5_ENTREG, MAX(C5_EMISSAO) C5_EMISSAO, CT1_DESC01 " 
cQuery+=" FROM "+RetSqlName("Z06")+" Z06, "+RetSqlName("SC6")+" SC6, "+RetSqlName("SC5")+" SC5, "+RetSqlName("SA1")+" SA1 ,"+RetSqlName("CT1")+" CT1 "
cQuery+=" WHERE "
cQuery+=" 	Z06_FILIAL='"+xFilial("Z06")+"'  AND Z06.D_E_L_E_T_<>'*' AND "
cQuery+=" 	C6_FILIAL='"+xFilial("SC6")+"' AND C6_NUM=Z06_PEDIDO AND C6_PRODUTO=Z06_PRODUT AND SC6.D_E_L_E_T_<>'*'  AND "
cQuery+=" 	C5_FILIAL='"+xFilial("SC5")+"' AND C5_NUM=Z06_PEDIDO AND SC5.D_E_L_E_T_<>'*' AND "
cQuery+=" 	A1_FILIAL='"+xFilial("SA1")+"' AND A1_COD=C5_CLIENTE AND A1_LOJA=C5_LOJACLI AND SA1.D_E_L_E_T_<>'*' AND "  
cQuery+="   A1_CTAREC = CT1_CONTA AND CT1.D_E_L_E_T_ = ' ' AND "
cQuery+=" 	Z06_DTLBEX BETWEEN '"+DTOS(mv_par04)+"' AND '"+DTOS(mv_par05)+"' AND "
cQuery+=" 	A1_COD BETWEEN '"+mv_par02+"' AND '"+mv_par03+"' "

If mv_par07==1
	cQuery+=" AND  A1_CTAREC = '3101300004'" "
Endif

If mv_par08==1
	cQuery+=" AND  A1_CTAREC <> '3101300004' AND A1_CTAREC <> '3101300006' "
Endif 

cQuery+=" GROUP BY Z06_PEDIDO, A1_NOME, CT1_DESC01 "
cQuery+=" ORDER BY Z06_DTLBEX, A1_NOME, C5_ENTREG"


If Select("QSC6") <> 0
	dbSelectArea("QSC6")
	dbCloseArea("QSC6")
Endif

TCQUERY cQuery NEW ALIAS "QSC6"
TCSetField("QSC6","Z06_DTLBEX","D",08,0)
TCSetField("QSC6","C5_ENTREG","D",08,0)
TCSetField("QSC6","C5_EMISSAO","D",08,0)

DBSelectArea("QSC6")

If mv_par01==1
	aExcelCab:={"Dt.Expedi็ใo","Quantidade(Itens)","Pedidos Em Dia","Pedidos Atrasados","Pedidos Antecipado"}
Else
	aExcelCab:={"Dt.Expedi็ใo","Pedido","Cliente                       ","Quantidade(Itens)","Entrega    ","Pedidos Em Dia","Pedidos Atrasados","Pedidos Antecipado", "Mercado de Venda"}
Endif

cChave:=QSC6->Z06_DTLBEX
nEmdia:=0
nAtraso:=0
nAntecipado:=0
nQtdLib:=0
nTotEmDia:=0
nTotAtraso:=0
nTotQtdLib:=0
nTotAntecipado:=0

While QSC6->(!EOF())

	lEmdia:=QSC6->C5_ENTREG==QSC6->Z06_DTLBEX
	lAntecipado:=QSC6->C5_ENTREG>QSC6->Z06_DTLBEX
	lAtrasado:=QSC6->C5_ENTREG<QSC6->Z06_DTLBEX
	
	If mv_par01==2
		aadd(aExcel,{QSC6->Z06_DTLBEX,QSC6->Z06_PEDIDO, QSC6->A1_NOME, QSC6->QTD_LIBERADA, QSC6->C5_ENTREG, if(lEmDia,1,0),if(lAtrasado,1,0),if(lAntecipado,1,0), QSC6->CT1_DESC01})
	Endif		
	
	nEmdia+=if(lEmDia,1,0)
	nAtraso+=if(lAtrasado,1,0)
	nAntecipado+=if(lAntecipado,1,0)	
	nQtdLib+=QSC6->QTD_LIBERADA
	
	QSC6->(dbSkip())
	
	If cChave<>QSC6->Z06_DTLBEX.or.QSC6->(EOF())
		If mv_par01==2
			aadd(aExcel,{cChave,"SubTotal", "", nQtdLib, "", nEmdia,nAtraso,nAntecipado})
		Else
			aadd(aExcel,{cChave, nQtdLib, nEmdia,nAtraso,nAntecipado})
		Endif	

		cChave:=QSC6->Z06_DTLBEX
		nTotEmDia+=nEmdia
		nTotAtraso+=nAtraso
		nTotQtdLib+=nQtdLib
        nTotAntecipado+=nAntecipado
		nEmdia:=0
		nAtraso:=0
		nQtdLib:=0 
	    nAntecipado:=0

	Endif

	If QSC6->(EOF())
		If mv_par01==2
			aadd(aExcel,{"","Total Geral", "", nTotQtdLib, "", nTotEmDia,nTotAtraso,nTotAntecipado})
		Else
			aadd(aExcel,{"Total Geral", nTotQtdLib, nTotEmDia,nTotAtraso,nTotAntecipado})
		Endif	
	
	Endif

End

cTitExcel:="Relat๓rio de Entregas "+DTOC(mv_par04)+" A "+DTOC(mv_par05)

If mv_par06==2	/// Exporta para Excel
	MsgRun("Aguarde....", "Exportando para o Excel",{||DlgToExcel({{"ARRAY",cTitExcel,aExcelCab,aExcel}})} )
Else
	
	If Len(aExcel)>0
		
		fImprime(cTitExcel,aExcelCab,aExcel,15)
		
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
ฑฑบPrograma  ณVED143    บAutor  ณFabricio Cargnin    บ Data ณ  07/11/16   บฑฑ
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

PutSx1(cPerg,"01","LayOut","","","mv_ch1","N",01  ,0,1,"C","",""	  ,"","","mv_par01","Sintetico","","","","Analitico","","","","","","","","","","","",{"Formato do relatorio"},{""},{""})
PutSx1(cPerg,"02","Cliente de","","","mv_ch2","C",06,0,1,"G","","SA1","","","mv_par02","","","","","","","","","","","","","","","","",{"Informe o C๓digo Inicial do Cliente"},{""},{""})
PutSx1(cPerg,"03","Cliente Ate","","","mv_ch3","C",06,0,1,"G","","SA1","","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o C๓digo Final do Cliente"},{""},{""})
PutSx1(cPerg,"04","Dt.Entrega de","","","mv_ch4","D",8,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Informe a Data de emissao Inicial"},{""},{""})
PutSx1(cPerg,"05","Dt.Entrega Ate","","","mv_ch5","D",8,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"Informe a Data de emissao Final"},{""},{""})
PutSx1(cPerg,"06","Emitir","","","mv_ch6","N",01  ,0,1,"C","","","","","mv_par06","Relatorio","","","","Excel","","","","","","","","","","","",{"Relat๓rio em Tela ou Gera็ใo em Excel"},{""},{""})
U_XPutSx1(cPerg,"07","Apenas Cli.Industria?","","","mv_ch7","N",01  ,0,1,"C","","","","","mv_par07","Sim","","","","Nao","","","","","","","","","","","",{"Apenas clientes Industria"},{""},{""})
U_XPutSx1(cPerg,"08","Ignora Cli.Industria?","","","mv_ch8","N",01  ,0,1,"C","","","","","mv_par08","Sim","","","","Nao","","","","","","","","","","","",{"Ignora clientes Industria"},{""},{""})

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED143    บAutor  ณMicrosiga           บ Data ณ  07/13/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fFormatExc(aExcelCab,aExcel)
********************************************
Local cTitulo:="Faturamento x Lucratividade - "+DTOC(mv_par09)+" a "+DTOC(mv_par10)
Local cSheet :="LUCRATIVIDADE"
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
		///		lTotal:=.T.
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
Next c

For c:=1 to len(aExcel)
	oExcel:SetLineBold(.F.)
	oExcel:AddRow("LUCRATIVIDADE",cTitulo,aExcel[c])
Next c

oExcel:Activate()
oExcel:GetXMLFile("VED143.xml")

CpyS2T("VED143.xml", "C:\SMARTCLIENT\" )

ShellExecute("Open", "C:\SMARTCLIENT\VED143.xml","Excel", "C:\",1 )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED143    บAutor  ณFabricio Cargnin    บ Data ณ  07/27/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChamada da impressใo do relatorio em modelo Protheus        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fImprime(cTitExcel,aExcelCab1,aExcel,nLenNum)
*************************************************************
Local aOcultar:={}  /// Colunas a ocultar no relat๓rio quando analitivo
Local i,j
/*                1      2        3               4       5           6          7          8            9            10             11         12          13     14
aExcelCab:={"Emissao","Grupo","Cod.Produto","Produto","Pedido","Nota Fiscal","Mercado","Cod.Vendedor","Vendedor","Grupo de Venda","Unidade","Cod.Cliente","Loja","Nome Cliente",;
"UF","Quantidade","Preco Venda","Total Venda","Frete","Total+Frete",If(mv_par12==1,"Custo STD","Custo Medio"),"Comissao","Outras Despesas","Total Despesas","Lucros R","Lucro P"}
15       16           17           18           19         20                        21                          22            23               24               25        26
*/

If mv_par01==2  	/// Colunas a ocultar no relat๓rio quando gerado analํtico
	If Rtrim(mv_par02)=="01" /// Por cliente
		aOcultar:={1,2,5,6,8,9,18,22,23}
	ElseIf Rtrim(mv_par02)=="02" /// Por Produto
		aOcultar:={1,2,5,6,8,9,18,22,23}
	ElseIf Rtrim(mv_par02)=="03"  /// Por Estado
		aOcultar:={1,2,5,6,8,9,18,22,23}
	ElseIf Rtrim(mv_par02)=="04" /// Por Mercado
		aOcultar:={1,2,5,6,8,9,18,22,23}
	ElseIf Rtrim(mv_par02)=="05" //// Por Vendedor
		aOcultar:={1,2,5,6,12,13,14,18,22,23}
	ElseIf Rtrim(mv_par02)=="06" //// Por Grupo de Venda
		aOcultar:={1,2,5,6,8,9,18,22,23}
	Endif
Endif 

cCabec1:=""
cCabec2:=""
Titulo:=cTitExcel

For i:=1 to len(aExcelCab1)
    If Ascan(aOcultar,i)==0
		If ValType(aExcel[1][i])=="N"
			cCabec1+=Padl(aExcelCab1[i],nLenNum)+" "
		Else
			cCabec1+=aExcelCab1[i]+" "
		Endif
    Endif
Next i

If lin > 60
	cabec(titulo,cCabec1,cCabec2,nomeprog,tamanho)
	lin := 8
Endif


For i:=1 to len(aExcel)

	nCol:=000
	
	For j:=1 to len(aExcel[i])
    	If Ascan(aOcultar,j)==0
			If ValType(aExcel[i][j])=="N"
				@ lin, nCol pSay Padl(Transf(aExcel[i][j],"@E 99,999,999.99"),nLenNum)
				nCol+=nLenNum+1
			Else
				@ lin, nCol pSay Padr(aExcel[i][j],len(aExcelCab1[j]))
				nCol+=len(aExcelCab1[j])+1
			Endif
        Endif
	Next j
	lin++

	If lin > 60
		cabec(titulo,cCabec1,cCabec2,nomeprog,tamanho)
		lin := 8
	Endif
	
Next i

Roda(0,"",tamanho)

Return
