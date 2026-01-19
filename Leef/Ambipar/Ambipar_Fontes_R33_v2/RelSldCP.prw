#Include 'Protheus.ch'
#Include 'TOPCONN.ch'


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RELSLDCR ºAutor  ³Microsiga           º Data ³  09/17/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de titulos em aberto Carteiras Pagar e Receber   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³                                                            º±±
±±º 20140917 ³ Alteracao das regras de filtro para utilizacao de          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function RelSldCP()

Local oReport
Local aArea := GetArea()
Local cPerg := "SLDCP01"
Private oFont09B	:= TFont():New("Arial",9,09,,.T.,,,,,.F.) // Negrito
Private oFont10		:= TFont():New("Arial",8,08,,.F.,,,,,.F.) // Normal

//-- Interface de impressao
ValidPerg(cPerg)
Pergunte(cPerg,.F.)
oReport := ReportDef(cPerg)
oReport:PrintDialog()

RestArea( aArea )

Return

Static Function ReportDef(cPerg)

Local oReport, oSection, oSection2, oBreak, oBreak2, oBreak3, oCell, oCel1, oCel2, oCel3, oCel4, oCel5, oCel6, oCel7, oCel8, oCel9;
, oCel1a, oCel2a, oCel3a, oCel1b, oTotValor, oTotSaldo, oTotValor2, oTotSaldo3, oTotValor4, oTotSaldo5, oTotSaldo6, oTotSaldo7
Local oBreak

//oReport := TReport():New('EXCLI',cTitle,cPerg,{|oReport|ReportPrint(oReport,cAlias)},cHelp)
oReport := TReport():New("SLDCP01","Saldo Contas a Pagar",cPerg,{|oReport| PrintReport(oReport) })
oReport:SetLandScape()//Impressao em Paisagem
oReport:SetTotalInLine(.F.)
oReport:SetDevice(1)


oSection := TRSection():New(oReport,"Relação de Titulos a Pagar",{"SE2"},,)
oSection:AutoSize()
oSection:SetTotalInLine(.F.)
oSection:SetTotalText("Total Geral")

oCel1b := TRCell():New(oSection,"E2_FILIAL"	,"", "Filial"		,Nil,7,,,,.t.) //Clember 14/08/14
oCel1b:oFontBody := oFont10
oCel1a := TRCell():New(oSection,"E2_FORNECE","", "Fornecedor"		,Nil,TamSX3("E2_FORNECE")[1]+15)
oCel1a:oFontBody := oFont10
oCel3a := TRCell():New(oSection,"A2_NOME"	,"", "Nom. Fornecedor"	,Nil,30,,,,.t.)
oCel3a:oFontBody := oFont10
oCel2 := TRCell():New(oSection,"E2_NUM"		,"", "Título"		,Nil,TamSX3("E2_NUM")[1]+15)
oCel2:oFontBody := oFont10
oCel4 := TRCell():New(oSection,"E2_TIPO"	,"", "Tipo"			,PesqPict("SE2","E2_TIPO"),TamSX3("E2_TIPO")[1]+5)
oCel4:oFontBody := oFont10
oCel5 := TRCell():New(oSection,"E2_EMISSAO"	,"", "Emissão"		,Nil,TamSX3("E2_EMISSAO")[1]+2)
oCel5:oFontBody := oFont10
oCel6 := TRCell():New(oSection,"E2_VENCREA"	,"", "Venc. real"	,PesqPict("SE2","E2_VENCREA"),TamSX3("E2_VENCREA")[1]+5)
oCel6:oFontBody := oFont10
oCel7 := TRCell():New(oSection,"E2_VALOR"	,"", "Valor"		,PesqPict("SE2","E2_VALOR"),TamSX3("E2_VALOR")[1]+5)
oCel7:oFontBody := oFont10
oCel8 := TRCell():New(oSection,"E2_SALDO"	,"", "Saldo"	,PesqPict("SE2","E2_SALDO"),TamSX3("E2_SALDO")[1]+5)
oCel8:oFontBody := oFont10

oBreak2	:= TRBreak():New(oSection,oSection:Cell("A2_NOME"),'Total Fornecedor')
oBreak2:oFontBody := oFont09B
oTotValor:= TRFunction():New(oSection:Cell("E2_VALOR"),NIL,"SUM",oBreak2," ",PesqPict("SE2","E2_VALOR"),NIL,.F.,.F.)
oTotValor:oFontBody := oFont09B
oTotSaldo:= TRFunction():New(oSection:Cell("E2_SALDO"),NIL,"SUM",oBreak2," ",PesqPict("SE2","E2_SALDO"),NIL,.F.,.F.)
oTotSaldo:oFontBody := oFont09B

oBreak3 := TRBreak():New( oReport, { || }, "Total Geral")
oBreak3:oFontBody := oFont09B
oTotValor2:= TRFunction():New(oSection:Cell("E2_VALOR"),NIL,"SUM",oBreak3," ",PesqPict("SE2","E2_VALOR"),NIL,.F.,.F.)
oTotValor2:oFontBody := oFont09B
oTotSaldo3:= TRFunction():New(oSection:Cell("E2_SALDO"),NIL,"SUM",oBreak3," ",PesqPict("SE2","E2_SALDO"),NIL,.F.,.F.)
oTotSaldo3:oFontBody := oFont09B

oCel7:SetAlign("RIGHT")
oCel8:SetAlign("RIGHT")

Return (oReport)

Static Function PrintReport(oReport)

Local oSec1		:= oReport:Section(1)
Local aArea 	:= GetArea()
Local aAreaSZX	:= SZX->(GetArea())
Local cTit		:= ""
Local cCTe		:= ""
Local nValCTe	:= 0
Local nValLiq	:= 0
Local nValor	:= 0
Local nReg		:= 1
Local _cQry		:= ""
Local nQtdReg  := 0
Local nQtdDesc := 0
Local nSaldo   := 0
Local nImp     := 0
Local nValPcc  := 0
Local cMostraRA := AllTrim(Str(MV_PAR19))


Local cQuery := ""

cQuery := " select " + CRLF
cQuery += "            SE2.E2_FILIAL, " + CRLF
cQuery += "            SA2.A2_NOME, " + CRLF
cQuery += "            SE2.E2_FORNECE, " + CRLF
cQuery += "            SE2.E2_LOJA, " + CRLF
cQuery += "            SE2.E2_PREFIXO, " + CRLF
cQuery += "            SE2.E2_NUM, " + CRLF
cQuery += "            SE2.E2_PARCELA, " + CRLF
cQuery += "            SE2.E2_TIPO, " + CRLF
cQuery += "            SE2.E2_EMISSAO, " + CRLF
cQuery += "            SE2.E2_VENCREA, " + CRLF
cQuery += "            SE2.E2_SDACRES, " + CRLF
cQuery += "            SE2.E2_SDDECRE, " + CRLF
cQuery += "            SE2.E2_VALOR, " + CRLF
cQuery += "            SE2.E2_SALDO, " + CRLF
cQuery += "            case when SE2.E2_HIST <> ' ' and SE2.E2_EMISSAO <= '20131231' and ( upper(SE2.E2_HIST) like '%DATASUL%' or upper(SE2.E2_HIST) like '%MOVTO%' ) and SE2.E2_SALDO <> 0 " + CRLF
cQuery += "                 then 'S'" + CRLF
cQuery += "                 else 'N'" + CRLF
cQuery += "             end as DATASUL," + CRLF 
cQuery += "            SE2.E2_ISS, " + CRLF
cQuery += "            SE2.E2_INSS, " + CRLF
cQuery += "            SE2.E2_CSLL, " + CRLF
cQuery += "            SE2.E2_COFINS, " + CRLF
cQuery += "            SE2.E2_PIS, " + CRLF
cQuery += "            SE2.E2_IRRF," + CRLF
cQuery += "            (SE2.E2_IRRF+SE2.E2_INSS+SE2.E2_CSLL+SE2.E2_COFINS+SE2.E2_PIS+SE2.E2_ISS) AS IMP," + CRLF
cQuery += "            SE2.E2_JUROS, " + CRLF
cQuery += "            SE2.E2_MULTA, " + CRLF
cQuery += "            SE2.E2_MOEDA, " + CRLF
cQuery += "            SE2.E2_TXMOEDA, " + CRLF
cQuery += "            SE2.E2_DESCONT, " + CRLF
cQuery += "            SE2.E2_HIST " + CRLF
cQuery += " from "+RetSqlName("SE2")+" SE2 " + CRLF
cQuery += " left join "+RetSqlName("SA2")+" SA2 " + CRLF
cQuery += "        on SA2.A2_FILIAL  = SUBSTRING(SE2.E2_FILIAL,1,2) " + CRLF
cQuery += "       and SE2.E2_FORNECE = SA2.A2_COD " + CRLF
cQuery += "       and SE2.E2_LOJA    = SA2.A2_LOJA " + CRLF
cQuery += "       and SA2.D_E_L_E_T_ = ' ' " + CRLF
cQuery += " where SE2.E2_PREFIXO between '" + MV_PAR01 + "' and '" + MV_PAR02+"' " + CRLF
cQuery += "   and SE2.E2_NUM     between '" + MV_PAR03 + "' and '" + MV_PAR04+"' " + CRLF
cQuery += "   and SE2.E2_PARCELA between '" + MV_PAR05 + "' and '" + MV_PAR06+"' " + CRLF
cQuery += "   and SE2.E2_TIPO    between '" + MV_PAR07 + "' and '" + MV_PAR08+"' " + CRLF
cQuery += "   and SE2.E2_FORNECE between '" + MV_PAR09 + "' and '" + MV_PAR10+"' " + CRLF
cQuery += "   and SE2.E2_LOJA    between '" + MV_PAR11 + "' and '" + MV_PAR12+"' " + CRLF
cQuery += "   and SE2.E2_EMISSAO between '" + dtos(MV_PAR13) + "' and '" + dtos(MV_PAR14) + "' " + CRLF
cQuery += "   and SE2.E2_VENCREA between '" + dtos(MV_PAR15) + "' and '" + dtos(MV_PAR16) + "' " + CRLF
cQuery += "   and SE2.E2_NATUREZ between '" + MV_PAR17 + "' and '" + MV_PAR18 + "' " + CRLF
cQuery += "   and SE2.E2_TIPO    not in (" + InSql(mv_par20, "|")+ ") " + CRLF
cQuery += "   and SE2.E2_SALDO <> 0 " + CRLF
if cMostraRA == "2"
	cQuery += "    and SE2.E2_TIPO <> 'RA' " + CRLF
endIf
cQuery += "   and SE2.E2_FILIAL between '" + MV_PAR22 + "' and '" + MV_PAR23 + "' " + CRLF
cQuery += "   and SE2.D_E_L_E_T_ = ' ' " + CRLF
cQuery += " order by SE2.E2_FORNECE, SE2.E2_LOJA "

TcQuery cQuery New Alias "QRY"

QRY->(oReport:SetMeter(RecCount()))
oSec1:Init()

QRY->(dbGoTop())
Do While ( QRY->(!Eof()) )
	
	If oReport:Cancel()
		Exit
	EndIf
	
	oSec1:Cell("E2_FORNECE"):Setvalue(QRY->E2_FORNECE + "/" + QRY->E2_LOJA)
	oSec1:Cell("E2_FILIAL"):Setvalue(QRY->E2_FILIAL) 
	
	nValLiq 	:= 0
	nValor	:= 0
	nValCTe	:= 0
	nImp		:= 0
	nTxDia   := If (RecMoeda(QRY->E2_EMISSAO,QRY->E2_MOEDA)>0,RecMoeda(QRY->E2_EMISSAO,QRY->E2_MOEDA),1)
	
	//If QRY->DATASUL = 'N'
	//EndIf
	
	cTit := Alltrim(QRY->E2_NUM)+"/"+Alltrim(QRY->E2_PARCELA)
	nValLiq 	:= (QRY->E2_SALDO - QRY->IMP + QRY->E2_SDACRES - QRY->E2_SDDECRE)
	nValor	:= QRY->E2_VALOR
	If	QRY->E2_MOEDA <> 1
		
		nValLiq 	:= xMoeda(nValLiq,QRY->E2_MOEDA,1,If(cConvert=="1",QRY->E2_EMISSAO,dDataBase),2,Iif(QRY->E2_MOEDA==2,Iif(!Empty(QRY->E2_TXMOEDA),QRY->E2_TXMOEDA,nTxDia),1),1)
		nValor	:= xMoeda(nValor,QRY->E2_MOEDA,1,If(cConvert=="1",QRY->E2_EMISSAO,dDataBase),2,Iif(QRY->E2_MOEDA==2,Iif(!Empty(QRY->E2_TXMOEDA),QRY->E2_TXMOEDA,nTxDia),1),1)
		
	EndIf
	
	
	oSec1:Cell("E2_NUM"):Setvalue(cTit)//Clember 14/08/14
	oSec1:Cell("E2_TIPO"):Setvalue(QRY->E2_TIPO)
	oSec1:Cell("A2_NOME"):Setvalue(Alltrim(QRY->A2_NOME)) // Clember 14/08/14
	oSec1:Cell("E2_SALDO"):Setvalue(nValLiq)
	oSec1:Cell("E2_VALOR"):Setvalue(nValor)
	oSec1:Cell("E2_EMISSAO"):Setvalue(QRY->E2_EMISSAO)
	oSec1:Cell("E2_VENCREA"):Setvalue(QRY->E2_VENCREA)
	
	oSec1:PrintLine()
	
	QRY->(dbSkip())
EndDo

oSec1:Finish()
oReport:sKIPLINE()
RestArea(aArea)
RestArea(aAreaSZX)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³VALIDPERG º Autor ³ AP5 IDE            º Data ³  08/02/2001 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Verifica a existencia das perguntas criando-as caso seja   º±±
±±º          ³ necessario (caso nao existam).                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg(cPerg)

Local lAchou, nI, nJ
Local aArea		:= GetArea()
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local aRegs		:= {}
Local i			:= 0
Local j        	:= 0
Local aStruct  	:= {}
Local nTamSX1  	:= 0
Local nTotRegs 	:= 0

DbSelectArea("SX1")
DbSetOrder(1)
cPerg := PADR(cPerg, Len(SX1->X1_GRUPO))


aAdd(aRegs,	{cPerg, "01"	,"Prefixo de:"	   ,"Prefixo de:"	   ,"Prefixo de:"	   ,"mv_ch1", "C",  TamSX3("E2_PREFIXO")[1], 0, 0, "C", "", "mv_par01", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "02"	,"Prefixo até:"	,"Prefixo até:"	,"Prefixo até:"	,"mv_ch2", "C",  TamSX3("E2_PREFIXO")[1], 0, 0, "C", "", "mv_par02", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "03"	,"Título de:"     ,"Título de:"     ,"Título de:"     ,"mv_ch3", "C",  TamSX3("E2_NUM")[1], 0, 0, "C", "", "mv_par03", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "04"	,"Título até:"    ,"Título até:"    ,"Título até:"    ,"mv_ch4", "C",  TamSX3("E2_NUM")[1], 0, 0, "C", "", "mv_par04", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "05"	,"Parcela de:"    ,"Parcela de:"    ,"Parcela de:"    ,"mv_ch5", "C",  TamSX3("E2_PARCELA")[1], 0, 0, "C", "", "mv_par05", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "06"	,"Parcela até:"   ,"Parcela até:"   ,"Parcela até:"   ,"mv_ch6", "C",  TamSX3("E2_PARCELA")[1], 0, 0, "C", "", "mv_par06", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "07"	,"Tipo de:"       ,"Tipo de:"       , "Tipo de:"      ,"mv_ch7", "C",  TamSX3("E2_TIPO")[1], 0, 0, "C", "", "mv_par07", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "08"	,"Tipo até:"      ,"Tipo até:"      , "Tipo até:"     ,"mv_ch8", "C",  TamSX3("E2_TIPO")[1], 0, 0, "C", "", "mv_par08", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "09"	,"Fornec. de:"    ,"Fornec. de:"    ,"Fornec. de:"    ,"mv_ch9", "C",  TamSX3("E2_FORNECE")[1], 0, 0, "C", "", "mv_par09", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,"SA2"})
aAdd(aRegs,	{cPerg, "10"	,"Fornec. até: "  ,"Fornec. até: "  ,"Fornec. até: "  ,"mv_ch10", "C", TamSX3("E2_FORNECE")[1], 0, 0, "C", "", "mv_par10", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,"SA2"})
aAdd(aRegs,	{cPerg, "11"	,"Loja de:"       ,"Loja de:"       ,"Loja de:"       ,"mv_ch11", "C", TamSX3("E2_LOJA")[1], 0, 0, "C", "", "mv_par11", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "12"	,"Loja até:"      ,"Loja até:"      ,"Loja até:"      ,"mv_ch12", "C", TamSX3("E2_LOJA")[1], 0, 0, "C", "", "mv_par12", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "13"	,"Emissao de:"	   ,"Emissao de: "	,"Emissao de: "	,"mv_ch13", "D", 08                  , 0, 0, "C", "", "mv_par13", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "14"	,"Emissao até:"	,"Emissao até: "	,"Emissao até: "	,"mv_ch14", "D", 08                  , 0, 0, "C", "", "mv_par14", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "15"	,"Vencimento de:"	,"Vencimento de:"	,"Vencimento de:"	,"mv_ch15", "D", 08                  , 0, 0, "C", "", "mv_par15", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "16"	,"Vencimento até:","Vencimento até:","Vencimento até:","mv_ch16", "D", 08                  , 0, 0, "C", "", "mv_par16", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "17"	,"Natureza de:"	,"Natureza de:"	,"Natureza de:"	,"mv_ch17", "C", TamSX3("E2_NATUREZ")[1], 0, 0, "C", "", "mv_par17", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "18"	,"Natureza até:"	,"Natureza até:"	,"Natureza até:"	,"mv_ch18", "C", TamSX3("E2_NATUREZ")[1], 0, 0, "C", "", "mv_par18", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "19"	,"Considera RAs?" ,"Considera RAs?" ,"Considera RAs?" ,"mv_ch19", "C", 01                  , 0, 0, "C", "", "mv_par19", "Sim", "", "", "" ,"" ,"Nao" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "20"	,"Desconsiderar tipos:","Desconsiderar tipos:","Desconsiderar tipos:","mv_ch20", "C", 50   , 0, 0, "C", "", "mv_par20", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "21"	,"Convert. Mov.?" ,"Convert. Mov.?" ,"Convert. Mov.?" ,"mv_ch21", "C",    01                  , 0, 0, "C", "", "mv_par21", "Sim", "", "", "" ,"" ,"Nao" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "22"	,"Filial de:"	   ,"Filial de:"	   ,"Filial de:"	   ,"mv_ch22", "C",  TamSX3("E2_FILIAL")[1], 0, 0, "C", "", "mv_par22", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,"SM0"})
aAdd(aRegs,	{cPerg, "23"	,"Filial até:" 	,"Filial até:" 	,"Filial até:" 	,"mv_ch23", "C",  TamSX3("E2_FILIAL")[1], 0, 0, "C", "", "mv_par23", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,"SM0"})


aStruct  := SX1->(DbStruct())
nTamSX1  := Len(aStruct)
nTotRegs := Len(aRegs)

For i := 1 to nTotRegs
	If !DbSeek(cPerg + aRegs[i][2])
		RecLock('SX1', .T.)
		For j := 1 to Len(aRegs[i])
			If FieldGet(j) <> NIL
				FieldPut(j, aRegs[i][j])
			Endif
		next j
		MsUnlock()
	Else
		RecLock('SX1', .F.)
		For j := 1 to Len(aRegs[i])
			If FieldGet(j) <> NIL
				If !AllTrim(FieldName(j)) $ 'X1_GRUPO/X1_ORDEM/X1_PRESEL;X1_CNT01/X1_CNT02/X1_CNT03/X1_CNT04/X1_CNT05/X1_HELP/X1_IDFIL/' .Or. ;
					(AllTrim(FieldName(j)) == 'X1_PRESEL' .and. SX1->X1_PRESEL == 0)
					If (aStruct[j][2] == 'C' .And. AllTrim(Upper(SX1->&(FieldName(j)))) <> AllTrim(Upper(aRegs[i][j]))) .Or. ;
						(aStruct[j][2] <> 'C' .And. SX1->&(FieldName(j)) <> aRegs[i][j])
						FieldPut(j, aRegs[i][j])
					Endif
				Endif
			Endif
		Next j
		MsUnlock()
	Endif
Next i

// Linhas do array com no maximo 40 caracteres.
aHelpPor := {}

RestArea(aArea)

Return .T.

// INSql
Static Function InSql(cString, cSep)
Local cInSql := ""
Local aInSql := {}
Local i      := 0

cString := AllTrim(cString)
aInSql  := StrTokArr(cString,"|")

For i := 1 To Len(aInSql)
 cInSql += Iif(Empty(cInSql), "", ", ") + "'" + aInSql[i] + "'" 
Next

Return cInSql