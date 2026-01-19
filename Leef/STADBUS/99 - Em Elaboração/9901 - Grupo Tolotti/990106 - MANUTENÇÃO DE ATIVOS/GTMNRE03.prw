#Include "protheus.ch"
#Include "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GTMNRE03     º Autor ³ Dario Jr           º Data ³  07/01/18º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Relatorio Custos dos veículos (MANUT,ABAST,PNEUS) por Km    º±± 
±±?       	                                         	                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ 							                                  º±±
±±ºOBS:	Considerar para C.C. de Funcionários da Manutenção: '20240'       º±±
±±ºOBS:	Desconsiderar o custo com M.O. das Ordens de Serviço, sendo que   º±±
±±ºo custo de M.O. é o custo total com a folha de pgto do c.custo		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAnalista  ³ Data	   ³Manutencao Efetuada                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±º          ³  /  /   ³                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
USER	FUNCTION	GTMNRE03()

Private	cPerg	:=	PADR("GTMNRE03",Len(SX1->X1_GRUPO)," ")


//	Parametriza o Relatório
/*
MV_PAR01	-	Filial de
MV_PAR02	-	Filial ate
MV_PAR03	-	Data de
MV_PAR04	-	Data até
MV_PAR05	-	C. Custo de
MV_PAR06	-	C. Custo até
MV_PAR07	-	Família de
MV_PAR08	-	Família até
MV_PAR09	-	Tipo Modelo de
MV_PAR10	-	TipoModelo até
MV_PAR11	-	Tipo Relatorio	{Sintetico; Resumido; Detalhado}
*/
ValidPerg(cPerg)
If	!Pergunte(cPerg,.T.)
	Return()
EndIf

//	Cria o objeto do relatório
oReport	:=	ReportDef()
oReport:PrintDialog()
RETURN
/****************************************************************************************/
/*	Static Function	ReportDef()	*/
/****************************************************************************************/
//	Seções do Relatório
Local oSection1 := NIL	//	Seção Pai	1	- Filial - Com Totais (Custos (M.O.,MNT, Abast, Pneus), Km) e 'CUSTO POR KM'
Local oSection2 := NIL	//	Seção Filha 1.1 - C.Custos - Com Totais (Custos (MNT, Abast, Pneus), Km) e 'CUSTO POR KM'
Local oSection3 := NIL	//	Seção Filha 1.2 - Família - Com Totais (Custos (MNT, Abast, Pneus), Km) e 'CUSTO POR KM'
Local oSection4 := NIL	//	Seção Filha 1.3	- Modelo - Com Totais (Custos (MNT, Abast, Pneus), Km) e 'CUSTO POR KM'
Local oSection5 := NIL	//	Seção Filha 1.4	- Frota - Com Totais (Custos (MNT, Abast, Pneus), Km) e 'CUSTO POR KM'
Local oSection6 := NIL	//	Seção Filha 1.4.1 - OS da Frota - Listagem e Totais (Custos (MNT, Abast, Pneus), Km) e 'CUSTO POR KM'
Local oSection7 := NIL	//	Seção Filha 1.4.2 - Abast. da Frota - Listagem e Totais (Custos (MNT, Abast, Pneus), Km) e 'CUSTO POR KM'
Local oSection8 := NIL	//	Seção Filha 1.4.3 - Pneus da Frota - Listagem e Totais (Custos (MNT, Abast, Pneus), Km) e 'CUSTO POR KM'

oReport	:=	TReport():New("GTMNRE03","Custos dos veículos por Km",cPerg,{|oReport| PrintReport(oReport)},;
			"Relatorio de Custos dos veículos (MANUT,ABAST,PNEUS) por Km")

oReport:HideParamPage()
//oReport:SetPortrait()
oReport:SetLandscape()     	
oReport:SetTotalInLine(.F.)

oSection1	:=	TRSection():New(oReport,"Filial",/*{"SM0"}*/)
oSection1:SetTotalInLine(.F.)

TRCell():new(oSection1,"T9_FILIAL","QRY",'Filial'		,PesqPict('ST9',"T9_FILIAL")	,TamSX3("T9_FILIAL")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1,"M0_FILIAL","SM0",'Nome Filial'	,"@!"							,42						,/*lPixel*/,/*{|| code-block de impressao }*/)

TRCell():new(oSection1,"TJ_CUS","QRY",'Filial'			,PesqPict('ST9',"T9_FILIAL")	,TamSX3("T9_FILIAL")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1,"T9_FILIAL","QRY",'Filial'		,PesqPict('ST9',"T9_FILIAL")	,TamSX3("T9_FILIAL")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1,"T9_FILIAL","QRY",'Filial'		,PesqPict('ST9',"T9_FILIAL")	,TamSX3("T9_FILIAL")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1,"T9_FILIAL","QRY",'Filial'		,PesqPict('ST9',"T9_FILIAL")	,TamSX3("T9_FILIAL")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():new(oSection1,"T9_FILIAL","QRY",'Filial'		,PesqPict('ST9',"T9_FILIAL")	,TamSX3("T9_FILIAL")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/)

//	Processamento do Relatório
//	1 - 	FAZ O LEVANTAMENTO DE TODOS OS BENS CONFORME PARÂMETROS
//	2 - 	FAZ O LEVANTAMENTO DE TODAS AS OPERAÇÕES COM CADA VEÍCULO


/****************************************************************************************/
/*	ValidPerg - Verifica existência dos parâmetros e os inclui, se necessário no SX1	*/
/****************************************************************************************/
STATIC	FUNCTION	ValidPerg(cPerg)

Local	aHelp1	:=	{}
Local	aRegs1	:=	{}
Local	i
Local	j
	
AADD(aRegs1,{cPerg,"01","Filial de "		,"","","mv_ch1","C",6,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
AADD(aRegs1,{cPerg,"02","Filial ate "		,"","","mv_ch2","C",6,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
AADD(aRegs1,{cPerg,"03","Data de "			,"","","mv_ch3","D",8,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs1,{cPerg,"04","Data até "			,"","","mv_ch4","D",8,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs1,{cPerg,"05","C. Custo de "		,"","","mv_ch5","C",9,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","CTT",""})
AADD(aRegs1,{cPerg,"06","C. Custo até "		,"","","mv_ch6","C",9,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","CTT",""})
AADD(aRegs1,{cPerg,"07","Família de "		,"","","mv_ch7","C",6,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","ST6",""})
AADD(aRegs1,{cPerg,"08","Família até "		,"","","mv_ch8","C",6,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","ST6",""})
AADD(aRegs1,{cPerg,"09","Tipo Modelo de "	,"","","mv_ch9","C",9,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","TQR",""})
AADD(aRegs1,{cPerg,"10","TipoModelo até "	,"","","mv_ch10","C",9,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","TQR",""})
AADD(aRegs1,{cPerg,"11","Tipo Relatorio "	,"","","mv_ch11","C",1,0,0,"C","","mv_par11","SINTETICO","SINTETICO","SINTETICO","","","RESUMIDO","RESUMIDO","RESUMIDO","","","ANALLITICO","ANALLITICO","ANALLITICO","","","","","","","","","","","","",""})
	
// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
aHelp1 = {}
//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
AADD(aHelp1, {"01", {"Informe a filial inicial.				","Informe a filial inicial.			","Informe a filial inicial.			"}})
AADD(aHelp1, {"02", {"Informe a filial final.				","Informe a filial final.				","Informe a filial final.				"}})
AADD(aHelp1, {"03", {"Informe a data de digitacao inicial.	","Informe a data de digitacao inicial.	","Informe a data de digitacao inicial.	"}})
AADD(aHelp1, {"04", {"Informe a data de digitacao final.	","Informe a data de digitacao final.	","Informe a data de digitacao final.	"}})
AADD(aHelp1, {"05", {"Informe o Centro de Custos inicial.	","Informe o Centro de Custos inicial.	","Informe o Centro de Custos inicial.	"}})
AADD(aHelp1, {"06", {"Informe o Centro de Custos final.		","Informe o Centro de Custos final.	","Informe o Centro de Custos final.	"}})
AADD(aHelp1, {"07", {"Informe a Família de Bens  inicial.	","Informe o Centro de Custos final.	","Informe o Centro de Custos final.	"}})
AADD(aHelp1, {"08", {"Informe a Família de Bens  final.		","Informe o Centro de Custos final.	","Informe o Centro de Custos final.	"}})
AADD(aHelp1, {"09", {"Informe o Tipo Modelo inicial.		","Informe o Centro de Custos final.	","Informe o Centro de Custos final.	"}})
AADD(aHelp1, {"10", {"Informe o Tipo Modelo final.			","Informe o Centro de Custos final.	","Informe o Centro de Custos final.	"}})
AADD(aHelp1, {"11", {"Sintetico/Resumido/Detalhado			","Sintetico/Resumido/Detalhado			","Sintetico/Resumido/Detalhado			"}})
SX1->(DbSetOrder(1))


For i := 1 to Len(aRegs1)		
	Reclock("SX1",!SX1->(MsSeek(cPerg+aRegs1[i,2])))
	For j := 1 to FCount()
           //Grava os dados do array nos campos, menos CNT e PRESEL.
		If j <= Len(aRegs1[i]) .and. left(fieldname(j), 6) != "X1_CNT" .and. fieldname(j) != "X1_PRESEL"
			FieldPut(j,aRegs1[i,j])
		Endif
	Next
	MsUnlock()
Next
	
// Gera helps das perguntas
For i := 1 to Len(aHelp1)
	PutSX1Help ("P." + alltrim(cPerg) + aHelp1 [i, 1] + ".", aHelp1 [i, 2], {}, {})
Next



RETURN
/****************************************************************************************/