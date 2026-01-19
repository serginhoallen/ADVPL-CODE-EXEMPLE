#INCLUDE "RWMAKE.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"

#define DMPAPER_A4 9
#define DMPAPER_A4SMALL 10

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณVED448   ณ Autor ณ Willian Wamser        ณ Data ณ04.11.2021ณ ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณImpressao Invoice Comercial - TmsPrinter 		              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณEspecifico Vedamotors                                       ณฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED448(nOpca,aPedido, lOnlyNews)
	***********************************************
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//LOCAL oDlg := NIL
	//LOCAL cString	:= "SC5"


	Default nOpca	:=0
	Default aPedido	:={}
	Default lOnlyNews:=.F.

	Private nOpcao171	:=nOpca    /// Na chamada do VED171 ้ repassado array com pedidos para impressใo
	Private aPedido171	:=aPedido

	PRIVATE titulo 	:= ""
	PRIVATE nLastKey:= 0
	PRIVATE cPerg	:= "VED448"
	PRIVATE nomeProg:= FunName()
	Private nTotal	:= 0
	Private nSubTot	:= 0
	Private nTotImp := 0
	Private nImpost := 0
	Private cPNota:=''
	Private nTotItens:=0

	fAjusteSx1(cPerg)

	If(Pergunte(cPerg,.T.))

		MV_PAR04:=1 /// Relat๓rio
		cPNota:=alltrim(StrTran(mv_par02,",","','"))

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Variaveis utilizadas para parametros					  		ณ
		//ณ mv_par01				// Numero da PT                   		ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		wnrel := FunName()            //Nome Default do relatorio em Disco

		PRIVATE cTitulo := "Commercial Invoice"
		PRIVATE oPrn    := NIL
		PRIVATE oFont1  := NIL
		PRIVATE oFont2  := NIL
		PRIVATE oFont3  := NIL
		PRIVATE oFont4  := NIL
		PRIVATE oFont5  := NIL
		PRIVATE oFont6  := NIL
		Private nLin := 1650 // Linha de inicio da impressao das clausulas contratuais

		oFontT09 := TFont():New("Times New Roman",09,09,,.F.,,,,.T.,.F.)
		oFontT10 := TFont():New("Times New Roman",10,10,,.F.,,,,.T.,.F.)
		oFont08	 := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
		oFont08N := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
		oFont10	 := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
		oFont10N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
		oFont11  := TFont():New("Arial",11,11,,.F.,,,,.T.,.F.)
		oFont11N  := TFont():New("Arial",11,11,,.T.,,,,.T.,.F.)
		oFont14	 := TFont():New("Arial",14,14,,.F.,,,,.T.,.F.)
		oFont16	 := TFont():New("Arial",16,16,,.F.,,,,.T.,.F.)
		oFont16N := TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
		oFont12  := TFont():New("Arial",12,12,,.F.,,,,.T.,.F.)
		oFont12I := TFont():New("Arial",12,12,,.F.,,,,.T.,.F.,.T.)  //italico
		oFont12N := TFont():New("Arial",12,12,,.T.,,,,.T.,.F.)
		oFont16N := TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
		oFont14N := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
		oFont06	 := TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
		oFont06N := TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)


		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Tela de Entrada de Dados - Parametros                        ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nLastKey  := IIf(LastKey() == 27,27,nLastKey)

		If nLastKey == 27
			Return
		Endif

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Inicio do lay-out / impressao                                ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

		oPrn := TMSPrinter():New(cTitulo)
		oPrn:SetPortrait()
		oPrn:SetpaperSize( DMPAPER_A4 )

		if .not. oPrn:Setup() // MOSTRA JANELA DE CONFIGURAวรO DE IMPRESSAO
			msgalert("IMPRESSAO CANCELADA.")
			return nil
		endif

		MsAguarde({|lEnd| C2INI(lOnlyNews)},"Aguarde...","Iniciando a impressใo da invoice comercial..",.T.)

		oPrn:Preview()
		oPrn:End()

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณC2VD001   บAutor  ณMicrosiga           บ Data ณ  08/17/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function C2INI(lOnlyNews)

	Private aCabExcel := {}
	Private aIteExcel := {}
	Private cSequen :=""
	Private cMenParcial:=""

	DbSelectArea("SC5")
	DbSetOrder(13)
	DbGoTop()
	DbSeek(xFilial("SC5")+MV_PAR01)

	MsProcTxt("Imprimindo o invoice comercial nr.: "+MV_PAR01)
	ImpSC5()

Return

/*/
	_____________________________________________________________________________
	ฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆ
	ฆฆ+-----------------------------------------------------------------------+ฆฆ
	ฆฆฆFun็เo    ฆ IMPRIMIR  ฆ Autor ฆ J.Marcelino Correa   ฆ Data ฆ03.06.2005ฆฆฆ
	ฆฆ+----------+------------------------------------------------------------ฆฆฆ
	ฆฆฆDescri็เo ฆ Impressao Pedido de Vendas   					          ฆฆฆ
	ฆฆ+----------+------------------------------------------------------------ฆฆฆ
	ฆฆฆUso       ฆ Pelkote                                                    ฆฆฆ
	ฆฆ+-----------------------------------------------------------------------+ฆฆ
	ฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆ
	ฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏ
/*/
STATIC FUNCTION ImpSC5(lOnlyNews,cSequen)

	Default cSequen:=""
	//Definicao dos layouts

	//se normal
	impPed01()


Return

/*/
	_____________________________________________________________________________
	ฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆ
	ฆฆ+-----------------------------------------------------------------------+ฆฆ
	ฆฆฆFun็เo    ฆ ORCAMENTO ฆ Autor ฆ J.Marcelino Correa   ฆ Data ฆ03.06.2005ฆฆฆ
	ฆฆ+----------+------------------------------------------------------------ฆฆฆ
	ฆฆฆDescri็เo ฆ Impressao 										          ฆฆฆ
	ฆฆ+----------+------------------------------------------------------------ฆฆฆ
	ฆฆฆUso       ฆ LAYOUT NORMAL                                              ฆฆฆ
	ฆฆ+-----------------------------------------------------------------------+ฆฆ
	ฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆฆ
	ฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏฏ
/*/
STATIC FUNCTION impPed01()
	Local cPedido:=""
	Local aTotais:={}
	Local nTotPsBrut:=0
	Local nTotPsLiqu:=0
	Local nTotCubage:=0
	Local i:=1
	Local cCodMoeda:=0
	Local cMoeda:=""
	Local aSegFrete:={}
	Local cTpFrete:=""
	Local aTotalItem:={}

	dbSelectArea("SC5")
	cCodMoeda:=SC5->C5_MOEDA

	dbSelectArea("SA1")
	dbSetOrder(01)
	dbSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)

	dbSelectArea("SA4")
	dbSetOrder(01)
	dbSeek(xFilial("SA4")+SC5->C5_TRANSP)

	dbSelectArea("SA3")
	dbSetOrder(01)
	dbSeek(xFilial("SA3")+SC5->C5_VEND1)

	dbSelectArea("DA0")
	dbSetOrder(01)
	dbSeek(xFilial("DA0")+SC5->C5_TABELA)

	dbSelectArea("SF4")
	dbSetOrder(01)
	dbSeek(xFilial("SF4")+SC6->C6_TES)

	dbSelectArea("SE4")
	dbSetOrder(01)
	dbSeek(xFilial("SE4")+SC5->C5_CONDPAG)

	dbSelectArea("SYA")
	dbSetOrder(01)
	dbSeek(xFilial("SYA")+SA1->A1_PAIS)

	dbSelectArea("Z29")
	dbSetOrder(01)
	dbSeek(xFilial("Z29")+SC5->C5_INVOICE)

	dbSelectArea("Z06")
	dbSetOrder(01)
	dbSeek(xFilial("Z06")+SC5->C5_NUM+SC6->C6_PRODUTO)

	If(cCodMoeda=1)
		cMoeda:="BRL"
	ElseIf(cCodMoeda=2)
		cMoeda:="USD"
	ElseIf(cCodMoeda=3)
		cMoeda:="UFRI"
	ElseIf(cCodMoeda=5)
		cMoeda:="EUR"
	ElseIf(cCodMoeda=6)
		cMoeda:="CNY"
	ElseIf(cCodMoeda=7)
		cMoeda:="CHF"
	ElseIf(cCodMoeda=8)
		cMoeda:="JPY"
	EndIf	
	
	nlinF := 52//43
	nlinI := 52//52
	nPagT := 1

	nTotImp := 0 //Total de valor com impostos


//calcula total dos itens
	nSubTot := 0
	dbSelectArea("SC6");dbSetOrder(1)
	dbSeek(xFilial("SC6")+SC5->C5_NUM)
	nContT := 1

	if mv_par04 == 1  //Se relatorio
		//Inicia uma nova pagina
		oPrn:StartPage()
	endif

	if nContT > nLinF .and. nContT == nLinI
		nMax := nLinF
	elseif nContT > nLinF .and. nContT > nLinI
		nMax := nLinI
	else
		nMax := nLinF
	endif

//Conta as paginas
	dbSelectArea("SC6");dbSetOrder(1)
	dbSeek(xFilial("SC6")+SC5->C5_NUM)
	nCont := 1

	dbSelectArea("Z06")
	dbSetOrder(06)
	dbSeek(xFilial("Z06")+SC6->C6_NUM+SC6->C6_PRODUTO)

	cPedido:=SC6->C6_NUM


//nPagT:=fCalTotPag(SC6->C6_NUM,nMax)

//imprime o cabe็alho
	dbSelectArea("SC6")
	dbSetOrder(01)
	dbSeek(xFilial("SC6")+SC5->C5_NUM,.T.)
	if mv_par04 == 1  //Se relatorio
		nPag := 1
		U_VD448PED('1', nPag, nPagT,,,,.F.,SC5->C5_MOEDA)
	endif

	cTipo2	:= "C"
	If SC5->C5_TIPO $ "DB"
		cTipo2 := 'F'
	EndIf

	dbSelectArea("SC6");dbSetOrder(1)
	dbSeek(xFilial("SC6")+SC5->C5_NUM)
	nLin    :=850//1030
	nIpifre := 	nTotIPI := 	nVlrIPI := 	nICMS := nTotICMS := nTotalGeral := nPesoItem := nTotalItem := nTotalNota := 0
	nCont   := 1
	nItemI	:= 1
	nTSubs	:= 0

	aTotalItem:=fItens(nLin,nMax,SC5->C5_INVOICE,SA1->A1_IDIOMA)
	nLin:=aTotalItem[1]
	
	aTotais:=fRetTotais()

	While(i<=Len(aTotais))
		nTotPsLiqu+=aTotais[i][4]
		nTotPsBrut+=aTotais[i][8]
		nCubagem:=(aTotais[i][5])*(aTotais[i][6])*(aTotais[i][7])
		nTotCubage+=nCubagem
		i+=1
	EndDo

	if mv_par04 == 1
		SC6->(DbSkip(-1)) //Volta ao registro anterior
		oPrn:EndPage()
		//Inicia uma nova pagina
		oPrn:StartPage()
		nPag++
		U_VD448PED('1', nPag, nPagT,,,,.T.,SC5->C5_MOEDA)
		nLin    :=850//1070
	endif
	//nLin+=70

	if mv_par04 == 1 .and. (nCont > nMax)
		SC6->(DbSkip(-1)) //Volta ao registro anterior
		oPrn:EndPage()
		//Inicia uma nova pagina
		oPrn:StartPage()
		nPag++
		U_VD448PED('1', nPag, nPagT,,,,.T.,SC5->C5_MOEDA)
		nLin    :=850
		SC6->(DbSkip())
	endif

	//VALORES TOTAIS

	aSegFrete:=fSegFrete(mv_par01)

	oPrn:Line(nLin,0050,nLin,2390)
	nLin+=35
	oPrn:Say(nLin,0100,"TOTAL VALUES"	,oFont14N)
	
	/*
	EXW — Ex Works — Na Origem (local de entrega nomeado);
	FCA — Free Carrier — Livre No Transportador (local de entrega nomeado);
	FAS — Free Alongside Ship — Livre Ao Lado Do Navio (porto de embarque nomeado);
	FOB — Free On Board — Livre A Bordo (porto de embarque nomeado);
	CPT — Carriage Paid To — Transporte Pago At้ (local de destino nomeado);
	CIP — Carriage And Insurance Paid To — Transporte E Seguro Pagos At้ (local de destino nomeado);
	CFR — Cost And Freight — Custo E Frete (porto de destino nomeado);
	CIF — Cost Insurance And Freight — Custo, Seguro E Frete (porto de destino nomeado);
	DAP — Delivered At Place — Entregue No Local (local de destino nomeado);
	DPU — Delivered At Place Unloaded — Entregue No Local Desembarcado (Local de destino nomeado); e
	DDP — Delivered Duty Paid — Entregue Com Direitos Pagos (local de destino nomeado).
	*/
	
	If(AT("CIP",Z29->Z29_TPFRET)>0)
		cTpFrete:="CIP"
	ElseIf(AT("EXW",Z29->Z29_TPFRET)>0)
		cTpFrete:="EXW"
	ElseIf(AT("CIF",Z29->Z29_TPFRET)>0)
		cTpFrete:="CIF"
	ElseIf(AT("FCA",Z29->Z29_TPFRET)>0)
		cTpFrete:="FCA"
	ElseIf(AT("FOB",Z29->Z29_TPFRET)>0)
		cTpFrete:="FOB"
	ElseIf(AT("FAS",Z29->Z29_TPFRET)>0)
		cTpFrete:="FAS"
	ElseIf(AT("CPT",Z29->Z29_TPFRET)>0)
		cTpFrete:="CPT"
	ElseIf(AT("CFR",Z29->Z29_TPFRET)>0)
		cTpFrete:="CFR"
	ElseIf(AT("DAP",Z29->Z29_TPFRET)>0)
		cTpFrete:="DAP"
	ElseIf(AT("DPU",Z29->Z29_TPFRET)>0)
		cTpFrete:="DPU"
	ElseIf(AT("DDP",Z29->Z29_TPFRET)>0)
		cTpFrete:="DDP"
	EndIf

	nLin+=70
	oPrn:Say(nLin,0100,"Total "+cTpFrete+":",oFont12N)   //,oFont12N)
	oPrn:Say(nLin,0400,cMoeda+" "+AllTrim(transform(nTotItens, "@E 9,999,999.99")),	oFont12)

	If(aSegFrete[2]>0)
		nLin+=70
		oPrn:Say(nLin,0100,"Freight:"	,oFont12N)   //,oFont12N)
		oPrn:Say(nLin,0400,cMoeda+" "+AllTrim(transform(aSegFrete[2], "@E 9,999,999.99")),	oFont12)
	EndIf
	
	If(aSegFrete[1]>0)
		nLin+=70
		oPrn:Say(nLin,0100,"Insurance:"	,oFont12N)   //,oFont12N)
		oPrn:Say(nLin,0400,cMoeda+" "+AllTrim(transform(aSegFrete[1], "@E 9,999,999.99")),	oFont12)
	EndIf

	nLin+=70
	oPrn:Line(nLin,0050,nLin,2390)
	
	nLin+=35
	oPrn:Say(nLin,0100,"* Goods produced in Vedamotors Brazil."	,oFont08N)   //,oFont12N)

	nLin+=70
	oPrn:Say(nLin,0100,"VOLUME FEATURES "	,oFont14N)
	If(Z29->Z29_AMOGAR<>'S')
		oPrn:Say(nLin,1300,"BANK INFORMATION "	,oFont14N)
	EndIf
	
	nLin+=70
	oPrn:Say(nLin,0100,"Brand: "	,oFont10N)   //,oFont12N)
	oPrn:Say(nLin,0230,"VEDAMOTORS - BRASIL",	oFont10)
	If(Z29->Z29_AMOGAR<>'S')
		oPrn:Say(nLin,1300,"Correspondent Bank: WELLS FARGO BANK N.A"	,oFont10N)   //,oFont12N)
	EndIf

	nLin+=70
	oPrn:Say(nLin,0100,"Quantity: "	,oFont10N)   //,oFont12N)
	oPrn:Say(nLin,0300,AllTrim(STR(Len(aTotais))),	oFont10)
	If(Z29->Z29_AMOGAR<>'S')
		oPrn:Say(nLin,1300,"375 Park Avenue / New York, NY 10152: "	,oFont10N)   //,oFont12N)
	EndIf

	nLin+=70
	oPrn:Say(nLin,0100,"Numbering: "	,oFont10N)   //,oFont12N)
	oPrn:Say(nLin,0320,"1 to "+AllTrim(STR(Len(aTotais))),	oFont10)
	If(Z29->Z29_AMOGAR<>'S')
		oPrn:Say(nLin,1300,"Acct Number: 2000192285155"	,oFont10N)   //,oFont12N)
	EndIf

	nLin+=70
	oPrn:Say(nLin,0100,"Description: "	,oFont10N)   //,oFont12N)
	oPrn:Say(nLin,0320,"PALLET",	oFont10)
	If(Z29->Z29_AMOGAR<>'S')
		oPrn:Say(nLin,1300,"SWIFT Code: PNBPUS3NNYC"	,oFont10N)   //,oFont12N)
	EndIF
	
	If(Z29->Z29_AMOGAR<>'S')
		oPrn:Line(nLin+55,1300,nLin+55,2390)
	EndIf

	nLin+=70
	oPrn:Say(nLin,0100,"Total Net Weight (KG): "	,oFont10N)   //,oFont12N)
	oPrn:Say(nLin,0550,transform(nTotPsLiqu, "@E 9,999,999.999")+" KG",	oFont10)
	If(Z29->Z29_AMOGAR<>'S')
		oPrn:Say(nLin,1300,"Beneficiary Bank / Account Name: BANCO SAFRA S/A"	,oFont10N)   //,oFont12N)
	EndIf

	nLin+=70
	oPrn:Say(nLin,0100,"Total Gross Weight (KG): "	,oFont10N)   //,oFont12N)
	oPrn:Say(nLin,0550,transform(nTotPsBrut, "@E 9,999,999.999")+" KG",	oFont10)
	If(Z29->Z29_AMOGAR<>'S')
		oPrn:Say(nLin,1300,"Acct Number: 0012701-9"	,oFont10N)   //,oFont12N)
	EndIf

	nLin+=70
	oPrn:Say(nLin,0100,"Total Cubic Meters: "	,oFont10N)   //,oFont12N)
	oPrn:Say(nLin,0575,transform(nTotCubage, "@E 9,999,999.99")+" Mณ",	oFont10)
	If(Z29->Z29_AMOGAR<>'S')
		oPrn:Say(nLin,1300,"SWIFT Code: SAFRBRSP"	,oFont10N)   //,oFont12N)
	EndIf
	
	nLin+=70
	If(Z29->Z29_AMOGAR<>'S')
		oPrn:Say(nLin,1300,"ABA: #026005092"	,oFont10N)   //,oFont12N)
	EndIf

	nLin+=70
	If(Z29->Z29_AMOGAR<>'S')
		oPrn:Say(nLin,1300,"IBAN: BR38 5816 0789 0006 7000 0127 019C 1"	,oFont10N)   //,oFont12N)
	ENDIF

	nLin+=140
	oPrn:Say(nLin,0420,"NOTE: I declare under law that all  the data that are in this invoice reflect the truth and the prices indicated are the"	,oFont08N)   //,oFont12N)
	nLin+=30
	oPrn:Say(nLin,0420,"real ones (or for paying). I declare in the same way that there aren't conversions that allow  change in these prices."	,oFont08N)   //,oFont12N)

	If(Z29->Z29_AMOGAR=='S')
		nLin+=140
		oPrn:Say(nLin,0650,"FREE OF CHARGE WITHOUT COMMERCIAL VALUE"	,oFont12N)   //,oFont12N)
	EndIf

	oPrn:EndPage()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤ-ฟฑฑ
ฑฑณFun…o    ณ AjustaSX1    ณAutor ณ  J.Marcelino Correa  ณ    03.06.2005 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤ-ดฑฑ
ฑฑณDescri…o ณ Ajusta perguntas do SX1                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fAjusteSx1(cPerg)

	U_XPutSx1(cPerg,"01","Invoice:","","","mv_ch1","G",10,0,1,"C","","Z29","","","mv_par01","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"02","Nota:","","","mv_ch2","G",50,0,1,"C","","","","","mv_par02","","","","","","","","","","","","","","","","",{""},{""},{""})
	//U_XPutSx1(cPerg,"02","Pedido ate                     :","","","mv_ch2","G",6,0,1,"C","","SC5","","","mv_par02","","","","","","","","","","","","","","","","",{""},{""},{""})

Return


/*
Alinha campos numericos para impressao a direita
*/
Static Function _alignvl( nCpoval, nTamanho, nDecimais )

	Default nTamanho := 12
	Default nDecimais:= 2

	_Cpoimp := AllTrim(Str(nCpoval, nTamanho, nDecimais))
	_ntam := 12 - len(_Cpoimp)
	if nCpoval > 1000
		_Cpoimp := repli(chr(32),(_ntam*2))+_Cpoimp
	else
		_Cpoimp := repli(chr(32),(_ntam*2)-1)+_Cpoimp
	endif

return( _Cpoimp )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณC2VD001   บAutor  ณMicrosiga           บ Data ณ  08/01/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Imprime cabe็alho                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD448PED( _layout, _pagatual, _pagtotal,cCompl,cParte, cSequen, lTotais,cCodMoeda)

	Local cModTransp:=""
	Local cMoeda:=""

	Default cSequen:=""
	Default cCompl:=""
	Default cParte:=""

	If _layout == '1'
		//oPrn:StartPage()
		//cBitMap := "\images\vedamotors.bmp"
		cBitMap := "\images\logo.png"
		oPrn:SayBitmap(0070,0100,cBitMap,450,130)			// Imprime logo da Empresa: comprimento X altura
		If !Empty(cMenParcial)
			oPrn:Say(0100,1965,(cMenParcial),oFont12N)
		Endif

		oPrn:Say(0200,0100,"VEDAMOTORS COMPONENTES TECNICOS LTDA",oFont12N)
		oPrn:Say(0250,0100,"Rod. BR 470, Nฐ 2795, Salto Pilใo - KM 129 - CEP 89182-000 - Lontras/SC - Brazil",oFont10)
		oPrn:Say(0300,0100,"Phone/Fax: +55 47 3411-0507",oFont10)
		oPrn:Say(0350,0100,"E-mail: export@vedamotors.com.br",oFont10)

		/*oPrn:Say(0075,1965,"Page:",oFont08N)
		oPrn:Say(0075,2085,str(_pagatual,3),oFont08)
		oPrn:Say(0075,2165,"Of",oFont08N)
		oPrn:Say(0075,2245,str(_pagtotal,3),oFont08)*/

		//oPrn:Say(0400,0100, cTitulo,oFont16N)
		oPrn:Say(0400,0100, "Commercial Invoice:",oFont16N)
		oPrn:Say(0400,0700,OemToAnsi(SC5->C5_INVOICE),oFont16N)

		oPrn:Say(0420,1300,"Date:",oFont10N) //1650
		oPrn:Say(0420,1400,Dtoc(date()),oFont10)
		
		//box dos dados do cliente
		oPrn:Say(0470,0100,"Importer:",oFont10N)
		oPrn:Say(0470,0255,OemToAnsi(SA1->A1_COD),oFont10)
		oPrn:Say(0470,0385,OemToAnsi(SubString(SA1->A1_NOME,1,38)),oFont10)
		oPrn:Say(0470,1300,"Consignee:",oFont10N) //1650
		oPrn:Say(0470,1520,OemToAnsi(SubString(Z29->Z29_NDESTI/*Z29->Z29_NCLIEN*/,1,38)),oFont10) 

		oPrn:Say(0520,0100,"Adress:",oFont10N)
		oPrn:Say(0520,0230,OemToAnsi(SA1->A1_END),oFont10)
		oPrn:Say(0520,1300,"Transport Mode:",oFont10N) //1650

		/*
		0-AEREO
		1-MARITIMO
		2-RODOVIARIO
		*/

		if(Z29->Z29_MODTRA="0")
			cModTransp:="By Air"
		ElseIf(Z29->Z29_MODTRA="1")
			cModTransp:="By Ocean"
		Elseif(Z29->Z29_MODTRA="2")
			cModTransp:="By Road"
		EndIf

		oPrn:Say(0520,1600,OemToAnsi(cModTransp),oFont10)

		oPrn:Say(0570,0100,"Neighborhood:",oFont10N)
		oPrn:Say(0570,0355,OemToAnsi(SA1->A1_BAIRRO),oFont10)
		oPrn:Say(0570,1300,"Place of departure:",oFont10N)   //1650
		oPrn:Say(0570,1650,OemToAnsi(Z29->Z29_LUGPAR),oFont10)

		oPrn:Say(0620,1300,"Payment Terms:",oFont10N) //1650
		oPrn:Say(0620,1600,OemToAnsi(Z29->Z29_TERPAG),oFont10)
		oPrn:Say(0620,0100,"City/Country:",oFont10N)
		oPrn:Say(0620,355,OemToAnsi(AllTrim(SA1->A1_MUN)+"/"+SYA->YA_DESCR),oFont10)

		oPrn:Say(0670,0100,"ID:",oFont10N) //1650
		oPrn:Say(0670,155,OemToAnsi(AllTrim(Z29->Z29_IDENTI)),oFont10)
		oPrn:Say(0670,1300,"Incoterm:",oFont10N) //1650
		oPrn:Say(0670,1490,OemToAnsi(Z29->Z29_TPFRET),oFont10)

		/*/
		ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
		ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
		ฑฑณFun…o    ณMSBAR       ณ Autor ณ ALEX SANDRO VALARIO ณ Data ณ  06/99   ณฑฑ
		ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
		ฑฑณDescri…o ณ Imprime codigo de barras                                   ณฑฑ
		ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
		ฑฑณParametrosณ 01 cTypeBar String com o tipo do codigo de barras          ณฑฑ
		ฑฑณ          ณ 				"EAN13","EAN8","UPCA" ,"SUP5"   ,"CODE128"    ณฑฑ
		ฑฑณ          ณ 				"INT25","MAT25,"IND25","CODABAR","CODE3_9"    ณฑฑ
		ฑฑณ          ณ 02 nRow		Numero da Linha em centimentros               ณฑฑ
		ฑฑณ          ณ 03 nCol		Numero da coluna em centimentros	      	  ณฑฑ
		ฑฑณ          ณ 04 cCode		String com o conteudo do codigo               ณฑฑ
		ฑฑณ          ณ 05 oPr		Obejcto Printer                               ณฑฑ
		ฑฑณ          ณ 06 lcheck	Se calcula o digito de controle               ณฑฑ
		ฑฑณ          ณ 07 Cor 		Numero  da Cor, utilize a "common.ch"         ณฑฑ
		ฑฑณ          ณ 08 lHort		Se imprime na Horizontal                      ณฑฑ
		ฑฑณ          ณ 09 nWidth	Numero do Tamanho da barra em centimetros     ณฑฑ
		ฑฑณ          ณ 10 nHeigth	Numero da Altura da barra em milimetros       ณฑฑ
		ฑฑณ          ณ 11 lBanner	Se imprime o linha em baixo do codigo         ณฑฑ
		ฑฑณ          ณ 12 cFont		String com o tipo de fonte                    ณฑฑ
		ฑฑณ          ณ 13 cMode		String com o modo do codigo de barras CODE128 ณฑฑ
		ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
		ฑฑณ Uso      ณ Impressฦo de etiquetas cขdigo de Barras para HP e Laser    ณฑฑ
		ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
		ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
		฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
		*/
		nPosBar	:= 5.4


		If(cCodMoeda=1)
			cMoeda:="BRL"
		ElseIf(cCodMoeda=2)
			cMoeda:="USD"
		ElseIf(cCodMoeda=3)
			cMoeda:="UFRI"
		ElseIf(cCodMoeda=5)
			cMoeda:="EUR"
		ElseIf(cCodMoeda=6)
			cMoeda:="CNY"
		ElseIf(cCodMoeda=7)
			cMoeda:="CHF"
		ElseIf(cCodMoeda=8)
			cMoeda:="JPY"
		EndIf

		//box dos produtos
		if(!(lTotais))

			oPrn:Box(730,0050,830,2370)
			oPrn:Say(0745,0150,"Code"			,oFont08N)
			oPrn:Say(0745,0400,"Discription"	,oFont08N)
			oPrn:Say(0745,1400,"NCM"			,oFont08N)

			oPrn:Say(0745,1550,"Country"		,oFont08N)
			oPrn:Say(0775,1550,"manufacturing"	,oFont08N)

			oPrn:Say(0745,1775,"Customer"		,oFont08N)
			oPrn:Say(0775,1775,"order"			,oFont08N)

			oPrn:Say(0745,1925,"UN"				,oFont08N)

			oPrn:Say(0745,1975,"Qty."			,oFont08N)
			oPrn:Say(0745,2075,"Unit. "+cMoeda	,oFont08N)
			oPrn:Say(0745,2225,"Tot. "+cMoeda	,oFont08N)
		EndIf

	endif
return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED448   บAutor  ณMicrosiga           บ Data ณ  08/11/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por retornar os totais.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSegFrete(cInvoice)

	Local cQuerySC5:=""
	Local nSeguro:=0
	Local nFrete:=0
	

	cQuerySC5+=" SELECT "
	cQuerySC5+="  SUM(C5_SEGURO) C5_SEGURO, "
	cQuerySC5+="  SUM(C5_FRETE) C5_FRETE "
	cQuerySC5+=" FROM "
	cQuerySC5+="  "+RetSqlName("SC5")+" "
	cQuerySC5+=" WHERE "
	cQuerySC5+="  D_E_L_E_T_<>'*' "
	cQuerySC5+="  AND "
	cQuerySC5+="  C5_FILIAL='"+xFilial("SC5")+"' "
	cQuerySC5+="  AND "
	cQuerySC5+="  C5_INVOICE='"+cInvoice+"' "


	If Select("QRYSC5") <> 0
		QRYSC5->(dbCloseArea())
	End

	cQuerySC5 := ChangeQuery(cQuerySC5)
	TCQUERY cQuerySC5 NEW ALIAS "QRYSC5"

	If(QRYSC5->(!Eof()))

		nSeguro:=QRYSC5->C5_SEGURO
		nFrete:=QRYSC5->C5_FRETE

		
	EndIf

Return {nSeguro,nFrete}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED448   บAutor  ณMicrosiga           บ Data ณ  07/12/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por retornar os totais.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetTotais()

	Local cQuerySC5:=""
	Local cQuery:=""
	Local aItens:={}
	Local cPedidos:=""

	cQuerySC5+=" SELECT "
	cQuerySC5+="  C5_NUM "
	cQuerySC5+=" FROM "
	cQuerySC5+="  "+RetSqlName("SC5")+" "
	cQuerySC5+=" WHERE "
	cQuerySC5+="  C5_INVOICE='"+MV_PAR01+"' "
	cQuerySC5+="  AND "
	cQuerySC5+="  D_E_L_E_T_<>'*' "
	cQuerySC5+="  AND "
	cQuerySC5+="  C5_FILIAL='"+xFilial("SC5")+"' "

	If Select("QRYSC5") <> 0
		QRYSC5->(dbCloseArea())
	End

	cQuerySC5 := ChangeQuery(cQuerySC5)
	TCQUERY cQuerySC5 NEW ALIAS "QRYSC5"
	While QRYSC5->(!Eof())

		cPedidos+="'"+QRYSC5->C5_NUM+"',"

		QRYSC5->(Dbskip())
	EndDo

	cPedidos:=SUBSTR(cPedidos,1,Len(cPedidos)-1)

	/*cQuery+=" SELECT "
	cQuery+=" 	Z06_PALLET, "
	cQuery+="   SUM(BRUTO) AS BRUTO, "
	cQuery+="   SUM(LIQUIDO) LIQUIDO, "
	//cQuery+="   BRUTO, "
	//cQuery+="   LIQUIDO, "
	cQuery+="   COUNT(QTD) QTD, "
	cQuery+="   Z06_LARGUR, "
	cQuery+="   Z06_COMPRI, "
	cQuery+="   Z06_ALTURA, "
	cQuery+="   Z06_PESPAL "
	cQuery+=" FROM ( "
	cQuery+="     SELECT Z06_PRODCX, "
	cQuery+="       COUNT (Z06_PRODCX) QTD, "
	cQuery+="       (B5_COMPR / 1000) B5_COMPR, "
	cQuery+="       (B5_ESPESS / 1000) B5_ESPESS, "
	cQuery+="       (B5_LARG / 1000) B5_LARG, "
	cQuery+="       ROUND( "
	cQuery+="         ((B5_COMPR / 1000) *(B5_ESPESS / 1000) *(B5_LARG / 1000)), "
	cQuery+="         4 "
	cQuery+="       ) AS CUBAGEM_CAIXA, "
	cQuery+="       ROUND( "
	cQuery+="         COUNT(Z06_PRODCX) *((B5_COMPR / 1000) *(B5_ESPESS / 1000) *(B5_LARG / 1000)), "
	cQuery+="         4 "
	cQuery+="       ) AS CUBAGEM, "
	cQuery+="       ROUND(SUM(BRUTO), 4) BRUTO, "
	cQuery+="       ROUND(SUM(LIQUIDO), 4) LIQUIDO, "
	cQuery+="       Z06_CAIXA, "
	cQuery+="       Z06_PALLET, "
	cQuery+=" 	  Z06_LARGUR, "
	cQuery+=" 	  Z06_COMPRI, "
	cQuery+=" 	  Z06_ALTURA, "
	cQuery+="   Z06_PESPAL "
	cQuery+="     FROM ( "
	cQuery+="         SELECT Z06_PEDIDO, "
	cQuery+="           Z06_CAIXA, "
	cQuery+="           Z06_PRODCX, "
	cQuery+="           Z06_PESOB BRUTO, "
	cQuery+="           Z06_PESOL LIQUIDO, "
	cQuery+="           Z06_PALLET, "
	cQuery+=" 		  	Z06_LARGUR, "
	cQuery+=" 		  	Z06_COMPRI, "
	cQuery+=" 		  	Z06_ALTURA, "
	cQuery+="   		Z06_PESPAL "
	cQuery+="         FROM "+RetSqlName("Z06")+" "
	cQuery+="         WHERE Z06_PEDIDO IN ("+cPedidos+") "
	cQuery+="         AND D_E_L_E_T_<>'*' "*/

	/*If(cPNota<>'' .AND. !Empty(cPNota))
		cQuery+="	AND Z06_NF IN ('"+cPNota+"') "
	Else
		//	cQuery+="	AND Z06_NF='' "
	EndIf*/

	/*cQuery+="         GROUP BY Z06_PEDIDO, "
	cQuery+="           Z06_CAIXA, "
	cQuery+="           Z06_PRODCX, "
	cQuery+="           Z06_PESOB, "
	cQuery+="           Z06_PESOL, "
	cQuery+="           Z06_CAIXA, "
	cQuery+="           Z06_PALLET, "
	cQuery+=" 		  Z06_LARGUR, "
	cQuery+=" 		  Z06_COMPRI, "
	cQuery+=" 		  Z06_ALTURA, "
	cQuery+="   	  Z06_PESPAL "
	cQuery+="       ) AS TAB "
	cQuery+="       INNER JOIN "+RetSqlName("SB5")+" ON B5_COD = Z06_PRODCX "
	cQuery+="       AND D_E_L_E_T_ <>'*' "
	cQuery+="       AND B5_FILIAL = '"+xFilial("SB5")+"' "
	cQuery+="     GROUP BY "
	cQuery+="	    Z06_PEDIDO, "
	cQuery+=" 	    Z06_PRODCX, "
	cQuery+="       B5_COMPR, "
	cQuery+="       B5_ESPESS, "
	cQuery+="       B5_LARG, "
	cQuery+="       Z06_CAIXA, "
	cQuery+="       Z06_PALLET, "
	cQuery+=" 	  Z06_LARGUR, "
	cQuery+=" 	  Z06_COMPRI, "
	cQuery+=" 	  Z06_ALTURA, "
	cQuery+="     Z06_PESPAL "
	cQuery+="   ) AS TESTE "
	cQuery+=" GROUP BY Z06_PALLET, "
	cQuery+=" 		 Z06_LARGUR, "
	cQuery+=" 		 Z06_COMPRI, "
	cQuery+=" 		 Z06_ALTURA, "
	cQuery+="   	 Z06_PESPAL "*/

	cQuery+=" SELECT Z06_PALLET, "
	cQuery+="        SUM(BRUTO) AS BRUTO, "
	cQuery+="        SUM(LIQUIDO) LIQUIDO, "
	cQuery+="        COUNT(QTD) QTD, "
	cQuery+="        Z06_LARGUR, "
	cQuery+="        Z06_COMPRI, "
	cQuery+="        Z06_ALTURA, "
	cQuery+="        Z06_PESPAL "
	cQuery+=" FROM "
	cQuery+="   (SELECT Z06_PRODCX, "
	cQuery+="           COUNT (Z06_PRODCX) QTD, "
	cQuery+="                 (B5_COMPR / 1000) B5_COMPR, "
	cQuery+="                 (B5_ESPESS / 1000) B5_ESPESS, "
	cQuery+="                 (B5_LARG / 1000) B5_LARG, "
	cQuery+="                 ROUND(((B5_COMPR / 1000) *(B5_ESPESS / 1000) *(B5_LARG / 1000)),4) AS CUBAGEM_CAIXA, "
	cQuery+="                 ROUND(COUNT(Z06_PRODCX) *((B5_COMPR / 1000) *(B5_ESPESS / 1000) *(B5_LARG / 1000)), 4) AS CUBAGEM, "
	cQuery+="                 ROUND(SUM(BRUTO), 4) BRUTO, "
	cQuery+="                 ROUND(SUM(LIQUIDO), 4) LIQUIDO, "
	cQuery+="                 Z06_CAIXA, "
	cQuery+="                 Z06_PALLET, "
	cQuery+="                 Z06_LARGUR, "
	cQuery+="                 Z06_COMPRI, "
	cQuery+="                 Z06_ALTURA, "
	cQuery+="                 Z06_PESPAL "
	cQuery+="    FROM "
	cQuery+="      (SELECT       Z06_PEDIDO, "
	cQuery+="              Z06_CAIXA, "
	cQuery+="              Z06_PRODCX, "
	cQuery+="              BRUTO, "
	cQuery+="              Z06_PALLET, "
	cQuery+="              Z06_LARGUR, "
	cQuery+="              Z06_COMPRI, "
	cQuery+="              Z06_ALTURA, "
	cQuery+="              Z06_PESPAL, "
	cQuery+="                     SUM(PESO_LIQUIDO) LIQUIDO FROM ( "
	cQuery+=" SELECT Z06_PEDIDO, "
	cQuery+="              Z06_CAIXA, "
	cQuery+="              Z06_PRODCX, "
	cQuery+="              Z06_PESOB BRUTO, "
	cQuery+="              Z06_PESOL LIQUIDO, "
	cQuery+="              Z06_PALLET, "
	cQuery+="              Z06_LARGUR, "
	cQuery+="              Z06_COMPRI, "
	cQuery+="              Z06_ALTURA, "
	cQuery+="              Z06_PESPAL, "
	cQuery+="                     SUM(Z06_QTLIB)*(B1_PESO) AS PESO_LIQUIDO "
	cQuery+="       FROM Z06010 Z06 INNER JOIN "+RetSqlName("SB1")+" B1 ON B1_COD = Z06_PRODUT AND B1_FILIAL ='"+xFilial("SB1")+"' AND B1.D_E_L_E_T_ <>'*' "
	cQuery+="       WHERE "
	cQuery+="          Z06.D_E_L_E_T_<>'*' "
	cQuery+="         AND Z06_PEDIDO IN ("+cPedidos+") "

	If(cPNota<>'' .AND. !Empty(cPNota))
		cQuery+="	AND Z06_NF IN ('"+cPNota+"') "
	else
		cQuery+="	AND Z06_NF = '' " 
	EndIf

	cQuery+="       GROUP BY Z06_PEDIDO, "
	cQuery+="                Z06_CAIXA, "
	cQuery+="                Z06_PRODCX, "
	cQuery+="                Z06_PESOB, "
	cQuery+="                Z06_PESOL, "
	cQuery+="                Z06_CAIXA, "
	cQuery+="                Z06_PALLET, "
	cQuery+="                Z06_LARGUR, "
	cQuery+="                Z06_COMPRI, "
	cQuery+="                Z06_ALTURA, "
	cQuery+="                Z06_PESPAL,  "
	cQuery+="                        B1_PESO) AS INICIAL "
	cQuery+="                     GROUP BY  Z06_PEDIDO, "
	cQuery+="                       Z06_CAIXA, "
	cQuery+="                       Z06_PRODCX, "
	cQuery+="                       BRUTO, "
	cQuery+="                       LIQUIDO, "
	cQuery+="                       Z06_CAIXA, "
	cQuery+="                       Z06_PALLET, "
	cQuery+="                       Z06_LARGUR, "
	cQuery+="                       Z06_COMPRI, "
	cQuery+="                       Z06_ALTURA, "
	cQuery+="                       Z06_PESPAL) AS TAB "
	cQuery+="    INNER JOIN "+RetSqlName("SB5")+" ON B5_COD = Z06_PRODCX "
	cQuery+="    AND D_E_L_E_T_ <>'*' "
	cQuery+="    AND B5_FILIAL = '"+xFilial("SB5")+"' "
	cQuery+="    GROUP BY Z06_PEDIDO, "
	cQuery+="             Z06_PRODCX, "
	cQuery+="             B5_COMPR, "
	cQuery+="             B5_ESPESS, "
	cQuery+="             B5_LARG, "
	cQuery+="             Z06_CAIXA, "
	cQuery+="             Z06_PALLET, "
	cQuery+="             Z06_LARGUR, "
	cQuery+="             Z06_COMPRI, "
	cQuery+="             Z06_ALTURA, "
	cQuery+="             Z06_PESPAL) AS TESTE "
	cQuery+=" GROUP BY Z06_PALLET, "
	cQuery+="          Z06_LARGUR, "
	cQuery+="          Z06_COMPRI, "
	cQuery+="          Z06_ALTURA, "
	cQuery+="          Z06_PESPAL "

	If Select("QRYTOTAIS") <> 0
		QRYTOTAIS->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYTOTAIS"

	While QRYTOTAIS->(!Eof())

		aadd(aItens,{QRYTOTAIS->Z06_PALLET,QRYTOTAIS->QTD,QRYTOTAIS->BRUTO,QRYTOTAIS->LIQUIDO,QRYTOTAIS->Z06_ALTURA,QRYTOTAIS->Z06_LARGUR,QRYTOTAIS->Z06_COMPRI,QRYTOTAIS->Z06_PESPAL})

		QRYTOTAIS->(Dbskip())
	EndDo

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED448   บAutor  ณMicrosiga           บ Data ณ  09/12/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que imprime os itens.		            			  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fItens(nLin,nMax,cInvoice,cIdioma)

	Local cQuery:=""
	Local nCont:=1
	
	cQuery+=" SELECT CAMPO, "
	cQuery+="   C9_PRODUTO, "
	cQuery+="   B1_DESC DESC_PORTUGUES, " 
	cQuery+="   B1_DESESP DESC_ESPANHOL," 
	cQuery+="   B1_DESING DESC_INGLES,  " 
	cQuery+="   B1_POSIPI NCM, "
	cQuery+="   C5_FRETE, "
	cQuery+="   C5_SEGURO, "
	cQuery+="   CASE "
	cQuery+="     WHEN B1_PAISDES = '' THEN 'BRAZIL' "
	cQuery+="     ELSE B1_PAISDES "
	cQuery+="   END AS PAIS, "
	cQuery+="   C6_NUMPCOM, "
	cQuery+="   C6_UM, "
	cQuery+="   SUM(C9_QTDLIB) QTD, "
	cQuery+="   C6_PRCVEN PRC_UNIT, "
	cQuery+="   ROUND( "
	cQuery+="     C6_PRCVEN +( "
	cQuery+="       ( "
	cQuery+="         (SUM(C9_QTDLIB) * C6_PRCVEN / VALOR) * C5_FRETE + C5_SEGURO "
	cQuery+="       ) / C9_QTDLIB "
	cQuery+="     ), "
	cQuery+="     4 "
	cQuery+="   ) PRC_UNIT_PFS, "
	cQuery+="   SUM(C9_QTDLIB) * C6_PRCVEN AS V_TOT_PROD, "
	cQuery+="   ROUND( "
	cQuery+="     ( "
	cQuery+="       (SUM(C9_QTDLIB) * C6_PRCVEN / VALOR) * C5_FRETE + C5_SEGURO "
	cQuery+="     ), "
	cQuery+="     4 "
	cQuery+="   ) AS V_TOT_FRET, "
	cQuery+="   ROUND( "
	cQuery+="     ( "
	cQuery+="       (SUM(C9_QTDLIB) * C6_PRCVEN / VALOR) * C5_FRETE + C5_SEGURO "
	cQuery+="     ) + SUM(C9_QTDLIB) * C6_PRCVEN, "
	cQuery+="     4 "
	cQuery+="   ) AS V_TOT_GRL "
	cQuery+=" FROM( "
	cQuery+="     SELECT C6_NUM, "
	cQuery+="       C9_PRODUTO, "
	cQuery+="       C6_UM, "
	cQuery+="       C9_QTDLIB, "
	cQuery+="       C6_QTDLIB, "
	cQuery+="       C6_QTDVEN, "
	cQuery+="       B1_PESO, "
	cQuery+="       C5_FRETE, "
	cQuery+="       B1_POSIPI, "
	cQuery+="       B1_DESC, "
	cQuery+="       C6_PRCVEN, "
	cQuery+="       C5_SEGURO, "
	cQuery+="       CASE "
    cQuery+="       	WHEN B1_POSIPI='84849000' OR B1_POSIPI='84842000' THEN '' "
	cQuery+="       	WHEN B1_POSIPI!='84849000' AND B1_POSIPI!='84842000' AND B1_ORIGEM IN ('0', '5') THEN '*' "
	cQuery+="       	WHEN B1_ORIGEM NOT IN ('0', '5') THEN '' "
	cQuery+="           ELSE ' ' "
    cQuery+="       END AS CAMPO, "
	cQuery+="       C6_TES, "
	cQuery+="       B1_ORIGEM, "
	cQuery+="       ( "
	cQuery+="         SELECT SUM(VALOR) VALOR "
	cQuery+="         FROM ( "
	cQuery+="             SELECT C9_PRODUTO, "
	cQuery+="               SUM(C9_QTDLIB) * C6_PRCVEN VALOR "
	cQuery+="             FROM "+RetSqlName("SC9")+" C9 "
	cQuery+="               INNER JOIN "+RetSqlName("SC6")+" C6 ON C6_NUM = C9_PEDIDO "
	cQuery+="               AND C6_PRODUTO = C9_PRODUTO "
	cQuery+="               AND C6_FILIAL = '"+xFilial("SC6")+"' "
	cQuery+="               AND C6.D_E_L_E_T_ <> '*' "
	cQuery+="               INNER JOIN "+RetSqlName("SC5")+" C5 ON C5_NUM = C6_NUM "
	cQuery+="               AND C6_CLI = C5_CLIENT "
	cQuery+="               AND C6_LOJA = C5_LOJACLI "
	cQuery+="               AND C5_FILIAL = '"+xFilial("SC5")+"' "
	cQuery+="               AND C5.D_E_L_E_T_ <> '*' "
	cQuery+="               INNER JOIN "+RetSqlName("SB1")+" B1 ON B1_COD = C9_PRODUTO "
	cQuery+="               AND B1_FILIAL = '"+xFilial("SB1")+"' "
	cQuery+="               AND B1.D_E_L_E_T_ <> '*' "
	cQuery+="             WHERE C5_INVOICE = '"+cInvoice+"'"
	If(cPNota<>'' .AND. !Empty(cPNota))
		cQuery+="	AND C6_NOTA IN ('"+cPNota+"') " 
	else
		cQuery+="	AND C6_NOTA = '' " 
	EndIf
	cQuery+="               AND C9.D_E_L_E_T_ <> '*' "
	cQuery+="             GROUP BY C9_PRODUTO, "
	cQuery+="               C6_PRCVEN "
	cQuery+="           ) AS TAB "
	cQuery+="       ) AS VALOR, "
	cQuery+="       B1_PAISDES, "
	cQuery+="   	C6.C6_NUMPCOM, "
	cQuery+="       B1_DESESP, "
	cQuery+="       B1_DESING "
	cQuery+="     FROM "+RetSqlName("SC9")+" C9 "
	cQuery+="       INNER JOIN "+RetSqlName("SC6")+" C6 ON C6_NUM = C9_PEDIDO "
	cQuery+="       	AND C6_PRODUTO = C9_PRODUTO "
	cQuery+="       	AND C6_FILIAL = '"+xFilial("SC6")+"' "
	cQuery+="       	AND C6.D_E_L_E_T_ <> '*' "
	cQuery+="       INNER JOIN "+RetSqlName("SC5")+" C5 ON C5_NUM = C6_NUM "
	cQuery+="       	AND C6_CLI = C5_CLIENT "
	cQuery+="       	AND C6_LOJA = C5_LOJACLI "
	cQuery+="       	AND C5_FILIAL = '"+xFilial("SC5")+"' "
	cQuery+="       	AND C5.D_E_L_E_T_ <> '*' "
	cQuery+="       INNER JOIN "+RetSqlName("SB1")+" B1 ON B1_COD = C9_PRODUTO "
	cQuery+="       	AND B1_FILIAL = '"+xFilial("SB1")+"' "
	cQuery+="       	AND B1.D_E_L_E_T_ <> '*' "
	cQuery+="       INNER JOIN "+RetSqlName("Z29")+" Z29 ON
	cQuery+="       	Z29.Z29_CODIGO = C5.C5_INVOICE AND Z29.D_E_L_E_T_<>'*' AND Z29.Z29_FILIAL='"+xFilial("Z29")+"'
	cQuery+="     WHERE C5_INVOICE = '"+cInvoice+"' "
	
	If(cPNota<>'' .AND. !Empty(cPNota))
		cQuery+="	AND C6_NOTA IN ('"+cPNota+"') " 
	else
		cQuery+="	AND C6_NOTA = '' " 
	EndIf
	
	cQuery+="       AND C9.D_E_L_E_T_ <> '*' "
	cQuery+="   ) AS TAB "
	cQuery+=" GROUP BY C6_NUM, "
	cQuery+="   C9_PRODUTO, "
	cQuery+="   C6_UM, "
	cQuery+="   B1_DESC, "
	cQuery+="   B1_POSIPI, "
	cQuery+="   C6_PRCVEN, "
	cQuery+="   CAMPO, "
	cQuery+="   B1_PESO, "
	cQuery+="   VALOR, "
	cQuery+="   C5_FRETE, "
	cQuery+="   C9_QTDLIB, "
	cQuery+="   C5_SEGURO, "
	cQuery+="   B1_PAISDES, "
	cQuery+="   C6_NUMPCOM, "
	cQuery+="   B1_DESESP, "
	cQuery+="   B1_DESING "
	cQuery+=" ORDER BY "
	cQuery+="   C6_NUMPCOM,C9_PRODUTO "

	If Select("QRYITENS") <> 0
		QRYITENS->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYITENS"

	While QRYITENS->(!Eof())

		if mv_par04 == 1 .and. nCont > nMax

			oPrn:EndPage()
			//Inicia uma nova pagina
			oPrn:StartPage()
			nPag++
			U_VD448PED('1', nPag, nPagT,,,,.F.,SC5->C5_MOEDA)
			nLin    :=850
			nCont   := 1

		endif

		oPrn:Say(nLin,0100,QRYITENS->CAMPO,oFont08)  //   oFont08)

		oPrn:Say(nLin,0150,QRYITENS->C9_PRODUTO,oFont08)  //   oFont08)
		
		/*
		1 - PORTUGUES
		2 - INGLES
		3 - ESPANHOL
		4 - ITALIANO
		*/

		If(cIdioma=='1')
			oPrn:Say(nLin,0400,SUBSTR(QRYITENS->DESC_PORTUGUES,1,60), oFont08)
		ElseIf(cIdioma=='2' .or. cIdioma=='4')
			oPrn:Say(nLin,0400,SUBSTR(QRYITENS->DESC_INGLES,1,60), oFont08)
		ElseIf(cIdioma=='3')
			oPrn:Say(nLin,0400,SUBSTR(QRYITENS->DESC_ESPANHOL,1,60), oFont08)
		EndIf

		oPrn:Say(nLin,1400,QRYITENS->NCM, oFont08)

		oPrn:Say(nLin,1550,QRYITENS->PAIS, oFont08)
		oPrn:Say(nLin,1775,QRYITENS->C6_NUMPCOM, oFont08)
		oPrn:Say(nLin,1925,QRYITENS->C6_UM, oFont08)

		oPrn:Say(nLin,1975,cValToChar(QRYITENS->QTD), oFont08)
		oPrn:Say(nLin,2075,transform(QRYITENS->PRC_UNIT, "@E 9,999,999.99"), oFont08)
		oPrn:Say(nLin,2225,transform(QRYITENS->V_TOT_GRL, "@E 9,999,999.99"), oFont08)

		nTotItens+=QRYITENS->V_TOT_GRL

		nLin+=0040
		nCont++
		//nReg++

		QRYITENS->(Dbskip())

	EndDo

Return {nLin,nTotItens}
