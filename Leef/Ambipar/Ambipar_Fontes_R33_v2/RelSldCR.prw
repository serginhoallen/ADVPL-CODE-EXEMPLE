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

User Function RelSldCR()

Local oReport
Local aArea := GetArea()
Local cPerg := "SLDCR01"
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
oReport := TReport():New("SLDCR01","Saldo Contas a Receber",cPerg,{|oReport| PrintReport(oReport) })
oReport:SetLandScape()//Impressao em Paisagem
oReport:SetTotalInLine(.F.)
oReport:SetDevice(1)


oSection := TRSection():New(oReport,"Relação de Titulos a Receber",{"SE1"},,)
oSection:AutoSize()
oSection:SetTotalInLine(.F.)
oSection:SetTotalText("Total Geral")

oCel1b := TRCell():New(oSection,"E1_FILIAL"	,"", "Filial"		,Nil,7,,,,.t.) //Clember 14/08/14
oCel1b:oFontBody := oFont10
oCel1a := TRCell():New(oSection,"E1_CLIENTE","", "Cliente"		,Nil,TamSX3("E1_CLIENTE")[1]+15)
oCel1a:oFontBody := oFont10
oCel3a := TRCell():New(oSection,"A1_NOME"	,"", "Nom. Cliente"	,Nil,30,,,,.t.)
oCel3a:oFontBody := oFont10
oCel2 := TRCell():New(oSection,"E1_NUM"		,"", "Título"		,Nil,TamSX3("E1_NUM")[1]+15)
oCel2:oFontBody := oFont10
oCel4 := TRCell():New(oSection,"E1_TIPO"	,"", "Tipo"			,PesqPict("SE1","E1_TIPO"),TamSX3("E1_TIPO")[1]+5)
oCel4:oFontBody := oFont10
oCel5 := TRCell():New(oSection,"E1_EMISSAO"	,"", "Emissão"		,Nil,TamSX3("E1_EMISSAO")[1]+2)
oCel5:oFontBody := oFont10
oCel6 := TRCell():New(oSection,"E1_VENCREA"	,"", "Venc. real"	,PesqPict("SE1","E1_VENCREA"),TamSX3("E1_VENCREA")[1]+5)
oCel6:oFontBody := oFont10
oCel7 := TRCell():New(oSection,"E1_VALOR"	,"", "Valor"		,PesqPict("SE1","E1_VALOR"),TamSX3("E1_VALOR")[1]+5)
oCel7:oFontBody := oFont10
oCel8 := TRCell():New(oSection,"E1_SALDO"	,"", "Saldo"	,PesqPict("SE1","E1_SALDO"),TamSX3("E1_SALDO")[1]+5)
oCel8:oFontBody := oFont10

oBreak2	:= TRBreak():New(oSection,oSection:Cell("A1_NOME"),'Total Cliente')
oBreak2:oFontBody := oFont09B
oTotValor:= TRFunction():New(oSection:Cell("E1_VALOR"),NIL,"SUM",oBreak2," ",PesqPict("SE1","E1_VALOR"),NIL,.F.,.F.)
oTotValor:oFontBody := oFont09B
oTotSaldo:= TRFunction():New(oSection:Cell("E1_SALDO"),NIL,"SUM",oBreak2," ",PesqPict("SE1","E1_SALDO"),NIL,.F.,.F.)
oTotSaldo:oFontBody := oFont09B

oBreak3 := TRBreak():New( oReport, { || }, "Total Geral")
oBreak3:oFontBody := oFont09B
oTotValor2:= TRFunction():New(oSection:Cell("E1_VALOR"),NIL,"SUM",oBreak3," ",PesqPict("SE1","E1_VALOR"),NIL,.F.,.F.)
oTotValor2:oFontBody := oFont09B
oTotSaldo3:= TRFunction():New(oSection:Cell("E1_SALDO"),NIL,"SUM",oBreak3," ",PesqPict("SE1","E1_SALDO"),NIL,.F.,.F.)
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
Local cConvert := AllTrim(Str(mv_par21))


Local cQuery := ""

cQuery := " select " + CRLF
cQuery += "            SE1.E1_FILIAL, " + CRLF
cQuery += "            SA1.A1_NOME, " + CRLF
cQuery += "            SE1.E1_CLIENTE, " + CRLF
cQuery += "            SE1.E1_LOJA, " + CRLF
cQuery += "            SE1.E1_NOMCLI, " + CRLF
cQuery += "            SE1.E1_PREFIXO, " + CRLF
cQuery += "            SE1.E1_NUM, " + CRLF
cQuery += "            SE1.E1_PARCELA, " + CRLF
cQuery += "            SE1.E1_TIPO, " + CRLF
cQuery += "            SE1.E1_EMISSAO, " + CRLF
cQuery += "            SE1.E1_VENCREA, " + CRLF
cQuery += "            SE1.E1_SDACRES, " + CRLF
cQuery += "            SE1.E1_SDDECRE, " + CRLF
cQuery += "            SE1.E1_VALOR, " + CRLF
cQuery += "            SE1.E1_SALDO, " + CRLF
cQuery += "            case when SE1.E1_HIST <> ' ' and SE1.E1_EMISSAO <= '20131231' and ( upper(SE1.E1_HIST) like '%DATASUL%' or upper(SE1.E1_HIST) like '%MOVTO%' ) and SE1.E1_SALDO <> 0 " + CRLF
cQuery += "                 then 'S'" + CRLF
cQuery += "                 else 'N'" + CRLF
cQuery += "             end as DATASUL," + CRLF //E1_VALOR - E1_IRRF - E1_CSLL - E1_COFINS - E1_PIS
cQuery += "            SE1.E1_ISS, " + CRLF
cQuery += "            SE1.E1_INSS, " + CRLF
cQuery += "            SE1.E1_CSLL, " + CRLF
cQuery += "            SE1.E1_COFINS, " + CRLF
cQuery += "            SE1.E1_PIS, " + CRLF
cQuery += "            SE1.E1_IRRF," + CRLF
cQuery += "            SE1.E1_JUROS, " + CRLF
cQuery += "            SE1.E1_MULTA, " + CRLF
cQuery += "            SE1.E1_MOEDA, " + CRLF
cQuery += "            SE1.E1_TXMOEDA, " + CRLF
cQuery += "            SE1.E1_DESCONT, " + CRLF
cQuery += "            SE1.E1_HIST " + CRLF
cQuery += " from "+RetSqlName("SE1")+" SE1 " + CRLF
cQuery += " left join "+RetSqlName("SA1")+" SA1 " + CRLF
cQuery += "        on SA1.A1_FILIAL  = SUBSTRING(SE1.E1_FILIAL,1,2) " + CRLF
cQuery += "       and SE1.E1_CLIENTE = SA1.A1_COD " + CRLF
cQuery += "       and SE1.E1_LOJA    = SA1.A1_LOJA " + CRLF
cQuery += "       and SA1.D_E_L_E_T_ = ' ' " + CRLF
cQuery += " where SE1.E1_PREFIXO between '" + MV_PAR01 + "' and '" + MV_PAR02+"' " + CRLF
cQuery += "   and SE1.E1_NUM     between '" + MV_PAR03 + "' and '" + MV_PAR04+"' " + CRLF
cQuery += "   and SE1.E1_PARCELA between '" + MV_PAR05 + "' and '" + MV_PAR06+"' " + CRLF
cQuery += "   and SE1.E1_TIPO    between '" + MV_PAR07 + "' and '" + MV_PAR08+"' " + CRLF
cQuery += "   and SE1.E1_CLIENTE between '" + MV_PAR09 + "' and '" + MV_PAR10+"' " + CRLF
cQuery += "   and SE1.E1_LOJA    between '" + MV_PAR11 + "' and '" + MV_PAR12+"' " + CRLF
cQuery += "   and SE1.E1_EMISSAO between '" + dtos(MV_PAR13) + "' and '" + dtos(MV_PAR14) + "' " + CRLF
cQuery += "   and SE1.E1_VENCREA between '" + dtos(MV_PAR15) + "' and '" + dtos(MV_PAR16) + "' " + CRLF
cQuery += "   and SE1.E1_NATUREZ between '" + MV_PAR17 + "' and '" + MV_PAR18 + "' " + CRLF
cQuery += "   and SE1.E1_TIPO    not in (" + InSql(mv_par20, "|")+ ") " + CRLF
cQuery += "   and SE1.E1_SALDO <> 0 " + CRLF
if cMostraRA == "2"
	cQuery += "        and SE1.E1_TIPO <> 'RA' " + CRLF
endIf
cQuery += "   and SE1.E1_FILIAL between '" + MV_PAR22 + "' and '" + MV_PAR23 + "' " + CRLF
cQuery += "   and SE1.D_E_L_E_T_ = ' ' " + CRLF
cQuery += " order by SE1.E1_CLIENTE, SE1.E1_LOJA "

TcQuery cQuery New Alias "QRY"

QRY->(oReport:SetMeter(RecCount()))
oSec1:Init()

QRY->(dbGoTop())
Do While ( QRY->(!Eof()) )
	
	If oReport:Cancel()
		Exit
	EndIf
	
	oSec1:Cell("E1_CLIENTE"):Setvalue(QRY->E1_CLIENTE + "/" + QRY->E1_LOJA)
	oSec1:Cell("E1_FILIAL"):Setvalue(QRY->E1_FILIAL) //+"/"+FWFilialName(cEmpAnt,QRY->E1_FILIAL,1)) Clember 29/09/14
	
	nValLiq 	:= 0
	nValor	:= 0
	nValCTe	:= 0
	nImp		:= 0
	nTxDia   := If (RecMoeda(StoD(QRY->E1_EMISSAO),QRY->E1_MOEDA)>0,RecMoeda(StoD(QRY->E1_EMISSAO),QRY->E1_MOEDA),1)
	
	If QRY->DATASUL = 'N'
		
		_cQuery := "SELECT E1_SALDO, E1_FILIAL, E1_NUM, E1_PARCELA, E1_CLIENTE, E1_LOJA"+ CRLF
		_cQuery += " FROM "+ RetSqlName("SE1")+ CRLF
		_cQuery += " WHERE D_E_L_E_T_ = ' '"+ CRLF
		_cQuery += " AND E1_TIPO IN ('IN-','CS-','IS-','PI-','CF-','AB-','IR-')"+ CRLF
		_cQuery += " AND E1_FILIAL = '"+QRY->E1_FILIAL+"' "+ CRLF
		_cQuery += " AND E1_PREFIXO = '"+QRY->E1_PREFIXO+"' "+ CRLF ///QRY->E1_PREFIXO+QRY->TITULO+QRY->E1_PARCELA
		_cQuery += " AND E1_NUM = '"+QRY->E1_NUM+"' "+ CRLF
		_cQuery += " AND E1_PARCELA = '"+QRY->E1_PARCELA+"' "+ CRLF
		_cQuery += " AND E1_CLIENTE = '"+QRY->E1_CLIENTE+"' "+ CRLF
		_cQuery += " AND E1_LOJA = '"+QRY->E1_LOJA+"' " + CRLF
		
		TcQuery _cQuery New Alias "QRYSE1"
		Count to nQtdDesc
		If nQtdDesc <> 0
			QRYSE1->(dbGoTop())
			Do While ( QRYSE1->(!Eof()) )
				nImp += QRYSE1->E1_SALDO
				QRYSE1->(dbSkip())
			EndDo
		EndIf
		QRYSE1->(DbCloseArea())
		
	EndIf
	
	cTit := Alltrim(QRY->E1_NUM)+"/"+Alltrim(QRY->E1_PARCELA)
	
	//Acerta a database de acordo com o parametro
	If mv_par20 == 1    // Considera Data Base
		dBaixa := dDataBase := mv_par36
	Else
		If dDataBase < MV_PAR36
			dBaixa := dDataBase := mv_par36	
		EndIf
	Endif
	
	// Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
	If StoD(QRY->E1_VENCREA) < dDataBase
		dDataReaj := StoD(QRY->E1_VENCREA)
	Else
		dDataReaj := dDataBase
	EndIf
	
	///nSaldo :=      (cPrefixo       ,cNumero    ,cParcela       ,cTipo       ,cNatureza      ,cCart,cCliFor      ,nMoeda  ,dData    ,dDataBaixa,cLoja,cFilTit,nTxMoeda,nTipoData)
	nSaldo := SaldoTit(QRY->E1_PREFIXO,QRY->E1_NUM,QRY->E1_PARCELA,QRY->E1_TIPO,QRY->E1_NATUREZ,"R",QRY->E1_CLIENTE,1,dDataReaj,MV_PAR36,SE1->E1_LOJA,,Iif(MV_PAR39==2,Iif(!Empty(SE1->E1_TXMOEDA),SE1->E1_TXMOEDA,RecMoeda(SE1->E1_EMISSAO,SE1->E1_MOEDA)),0),mv_par37)
	
	nValLiq 	:=  If (nQtdDesc > 0,(QRY->E1_SALDO - nImp + QRY->E1_SDACRES - QRY->E1_SDDECRE),;
	(QRY->E1_SALDO + QRY->E1_SDACRES - QRY->E1_SDDECRE))
	nValor	:= QRY->E1_VALOR
	If	QRY->E1_MOEDA <> 1
		
		nValLiq 	:= xMoeda(nValLiq,QRY->E1_MOEDA,1,If(cConvert=="1",QRY->E1_EMISSAO,dDataBase),2,Iif(QRY->E1_MOEDA==2,Iif(!Empty(QRY->E1_TXMOEDA),QRY->E1_TXMOEDA,nTxDia),1),1)
		nValor	:= xMoeda(nValor,QRY->E1_MOEDA,1,If(cConvert=="1",QRY->E1_EMISSAO,dDataBase),2,Iif(QRY->E1_MOEDA==2,Iif(!Empty(QRY->E1_TXMOEDA),QRY->E1_TXMOEDA,nTxDia),1),1)
		
	EndIf
	
	
	oSec1:Cell("E1_NUM"):Setvalue(cTit)//Clember 14/08/14
	oSec1:Cell("E1_TIPO"):Setvalue(QRY->E1_TIPO)
	oSec1:Cell("A1_NOME"):Setvalue(Alltrim(QRY->A1_NOME)) // Clember 14/08/14
	oSec1:Cell("E1_SALDO"):Setvalue(nValLiq)
	oSec1:Cell("E1_VALOR"):Setvalue(nValor)
	oSec1:Cell("E1_EMISSAO"):Setvalue(QRY->E1_EMISSAO)
	oSec1:Cell("E1_VENCREA"):Setvalue(QRY->E1_VENCREA)
	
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


aAdd(aRegs,	{cPerg, "01"	,"Prefixo de:"	   ,"Prefixo de:"	   ,"Prefixo de:"	   ,"mv_ch1", "C",  TamSX3("E1_PREFIXO")[1], 0, 0, "G", "", "mv_par01", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "02"	,"Prefixo até:"	,"Prefixo até:"	,"Prefixo até:"	,"mv_ch2", "C",  TamSX3("E1_PREFIXO")[1], 0, 0, "G", "", "mv_par02", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "03"	,"Título de:"     ,"Título de:"     ,"Título de:"     ,"mv_ch3", "C",  TamSX3("E1_NUM")[1], 0, 0, "G", "", "mv_par03", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "04"	,"Título até:"    ,"Título até:"    ,"Título até:"    ,"mv_ch4", "C",  TamSX3("E1_NUM")[1], 0, 0, "G", "", "mv_par04", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "05"	,"Parcela de:"    ,"Parcela de:"    ,"Parcela de:"    ,"mv_ch5", "C",  TamSX3("E1_PARCELA")[1], 0, 0, "G", "", "mv_par05", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "06"	,"Parcela até:"   ,"Parcela até:"   ,"Parcela até:"   ,"mv_ch6", "C",  TamSX3("E1_PARCELA")[1], 0, 0, "G", "", "mv_par06", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "07"	,"Tipo de:"       ,"Tipo de:"       , "Tipo de:"      ,"mv_ch7", "C",  TamSX3("E1_TIPO")[1], 0, 0, "G", "", "mv_par07", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "08"	,"Tipo até:"      ,"Tipo até:"      , "Tipo até:"     ,"mv_ch8", "C",  TamSX3("E1_TIPO")[1], 0, 0, "G", "", "mv_par08", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "09"	,"Cliente de:"    ,"Cliente de: "   ,"Cliente de: "   ,"mv_ch9", "C",  TamSX3("E1_CLIENTE")[1], 0, 0, "G", "", "mv_par09", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,"SA1"})
aAdd(aRegs,	{cPerg, "10"	,"Cliente até:"   ,"Cliente até: "  ,"Cliente até: "  ,"mv_ch10", "C", TamSX3("E1_CLIENTE")[1], 0, 0, "G", "", "mv_par10", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,"SA1"})
aAdd(aRegs,	{cPerg, "11"	,"Loja de:"       ,"Loja de:"       ,"Loja de:"       ,"mv_ch11", "C", TamSX3("E1_LOJA")[1], 0, 0, "G", "", "mv_par11", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "12"	,"Loja até:"      ,"Loja até:"      ,"Loja até:"      ,"mv_ch12", "C", TamSX3("E1_LOJA")[1], 0, 0, "G", "", "mv_par12", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "13"	,"Emissao de:"	   ,"Emissao de: "	,"Emissao de: "	,"mv_ch13", "D", 08                  , 0, 0, "G", "", "mv_par13", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "14"	,"Emissao até:"	,"Emissao até: "	,"Emissao até: "	,"mv_ch14", "D", 08                  , 0, 0, "G", "", "mv_par14", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "15"	,"Vencimento de:"	,"Vencimento de:"	,"Vencimento de:"	,"mv_ch15", "D", 08                  , 0, 0, "G", "", "mv_par15", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "16"	,"Vencimento até:","Vencimento até:","Vencimento até:","mv_ch16", "D", 08                  , 0, 0, "G", "", "mv_par16", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "17"	,"Natureza de:"	,"Natureza de:"	,"Natureza de:"	,"mv_ch17", "C", TamSX3("E1_NATUREZ")[1], 0, 0, "G", "", "mv_par17", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "18"	,"Natureza até:"	,"Natureza até:"	,"Natureza até:"	,"mv_ch18", "C", TamSX3("E1_NATUREZ")[1], 0, 0, "G", "", "mv_par18", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "19"	,"Considera RAs?" ,"Considera RAs?" ,"Considera RAs?" ,"mv_ch19", "C", 01                  , 0, 0, "C", "", "mv_par19", "Sim", "", "", "" ,"" ,"Nao" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "20"	,"Desconsiderar tipos:","Desconsiderar tipos:","Desconsiderar tipos:","mv_ch20", "C", 50   , 0, 0, "G", "", "mv_par20", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "21"	,"Convert. Mov.?" ,"Convert. Mov.?" ,"Convert. Mov.?" ,"mv_ch21", "C",    01                  , 0, 0, "C", "", "mv_par21", "Sim", "", "", "" ,"" ,"Nao" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,""})
aAdd(aRegs,	{cPerg, "22"	,"Filial de:"	   ,"Filial de:"	   ,"Filial de:"	   ,"mv_ch22", "C",  TamSX3("E1_FILIAL")[1], 0, 0, "G", "", "mv_par22", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,"SM0"})
aAdd(aRegs,	{cPerg, "23"	,"Filial até:" 	,"Filial até:" 	,"Filial até:" 	,"mv_ch23", "C",  TamSX3("E1_FILIAL")[1], 0, 0, "G", "", "mv_par23", "", "", "", "" ,"" ,"" ,"" ,"", "" ,"" ,"" ,"" ,"","" ,"" ,"" ,"" ,"SM0"})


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