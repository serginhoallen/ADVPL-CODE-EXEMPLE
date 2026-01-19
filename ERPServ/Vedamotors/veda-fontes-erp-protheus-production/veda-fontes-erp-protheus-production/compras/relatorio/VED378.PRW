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
ฑฑณFun…o    ณVED378   ณ Autor ณ Willian Wamser        ณ Data ณ02.12.2012ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณImpressao do Pedido de Vendas  - TmsPrinter                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณEspecifico Vedamotors                                       ณฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED378(nOpca,aPedido, lOnlyNews)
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
	PRIVATE cPerg	:= "VED378"
	PRIVATE nomeProg:= FunName()
	Private nTotal	:= 0
	Private nSubTot	:= 0
	Private nTotImp := 0
	Private nImpost := 0
	Private cPNota:=''

 	fAjusteSx1(cPerg)

    If(Pergunte(cPerg,.T.))
		///AjustaSx1()
		MV_PAR04:=1 /// Relat๓rio
		cPNota:=alltrim(StrTran(mv_par02,",","','"))
		/*If nOpca<>0
			Pergunte(cPerg,.T.)
			//	SetMVValue(cPerg, "MV_PAR04", 1)
			MV_PAR01:=2	/// Modelo Expedi็ใo
			MV_PAR04:=1 /// Relat๓rio
			MV_PAR05:=2 /// Relat๓rio
		Else
			If !Pergunte(cPerg,.T.)
				Return
			Endif
		Endif*/
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Variaveis utilizadas para parametros					  		ณ
		//ณ mv_par01				// Numero da PT                   		ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		wnrel := FunName()            //Nome Default do relatorio em Disco

		PRIVATE cTitulo := "Packing List"
		PRIVATE oPrn    := NIL
		PRIVATE oFont1  := NIL
		PRIVATE oFont2  := NIL
		PRIVATE oFont3  := NIL
		PRIVATE oFont4  := NIL
		PRIVATE oFont5  := NIL
		PRIVATE oFont6  := NIL
	//Private cPerg := "FATR05"
		Private nLastKey := 0
		Private nLin := 1650 // Linha de inicio da impressao das clausulas contratuais

		oFontT09 := TFont():New("Times New Roman",09,09,,.F.,,,,.T.,.F.)
		oFontT10 := TFont():New("Times New Roman",10,10,,.F.,,,,.T.,.F.)
		oFont08	 := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
		oFont08N := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
		oFont10	 := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
		oFont10N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
		oFont11  := TFont():New("Arial",11,11,,.F.,,,,.T.,.F.)
		oFont14	 := TFont():New("Arial",14,14,,.F.,,,,.T.,.F.)
		oFont16	 := TFont():New("Arial",16,16,,.F.,,,,.T.,.F.)
		oFont16N := TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
		oFont12  := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
		oFont12I := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.,.T.)  //italico
		oFont12N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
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
		if mv_par04 == 1	//Se relatorio
			oPrn := TMSPrinter():New(cTitulo)
			oPrn:SetPortrait() //SetLansCape()
			oPrn:SetpaperSize( DMPAPER_A4 )

			if .not. oPrn:Setup() // MOSTRA JANELA DE CONFIGURAวรO DE IMPRESSAO
				msgalert("IMPRESSAO CANCELADA.")
				return nil
			endif
		endif

		MsAguarde({|lEnd| C2INI(lOnlyNews)},"Aguarde...","Iniciando a impressใo do Packing List..",.T.)

		if mv_par04 == 1	//Se relatorio
			oPrn:Preview()
			oPrn:End()
		endif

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

	Local c
	Private aCabExcel := {}
	Private aIteExcel := {}
	Private cSequen :=""
	Private cMenParcial:=""

//Adicionado filtro na SC5 conforme parโmetros

	/*If nOpcao171<>0  /// Chamada da fun็ใo VED171
		For c:=1 to len(aPedido171)
			SC5->(DbSetOrder(1))
			If SC5->(DbSeek(xFilial("SC5")+aPedido171[c][1]))
				cSequen:=aPedido171[c][2]
				cSeqMax:=U_VDMaxZZ6(aPedido171[c][1])
				cMenParcial:=If(aPedido171[c][3]>0.or.cSequen<cSeqMax,"Parcial "+cSequen,If(cSequen<>"000001".and.cSequen==cSeqMax.and.aPedido171[c][3]==0,"Final "+cSequen,""))
				MsProcTxt("Imprimindo o pedido nr.: "+SC5->C5_NUM)
				ImpSC5(lOnlyNews,cSequen)
			Endif
		Next c
	Else*/

		DbSelectArea("SC5")
		DbSetOrder(13)
		DbGoTop()
		DbSeek(xFilial("SC5")+MV_PAR01)

		//	While SC5->(!EoF()) .And. C5_FILIAL == xFilial("SC5") //.And. C5_NUM <= MV_PAR0

			//If C5_NUM >= MV_PAR01
				MsProcTxt("Imprimindo o pedido nr.: "+SC5->C5_NUM)
				ImpSC5()
			//EndIf

		/*			SC5->(DbSkip())
		EndDo*/
	//Endif

	/*if mv_par04 == 2	//Se excel
		MsgRun("Favor Aguardar.....", "Exportando os Registros para o Excel",;
			{||DlgToExcel({{"GETDADOS",;
			cTitExcel,;
			aCabExcel,aIteExcel}})})
	endif*/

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
//Local lImprimiu:=.F.
Local cPedido:=""
Local aTotais:={}
Local i:=1
Local nCubagem:=0
Local nTotPsBrut:=0
Local nTotPsLiqu:=0
Local nTotCubage:=0

dbSelectArea("SC5")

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

nlinF := 52//43
nlinI := 52//52
nPagT := 1

nTotImp := 0 //Total de valor com impostos


//calcula total dos itens
nSubTot := 0
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nContT := 1
	//While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	
	//	/*If fVerSC9(SC6->C6_NUM,SC6->C6_ITEM)
	//	lImprimiu:=.T.
	//	nSubTot += SC6->C6_VALOR
	//	nContT++
	//	Endif*/

	//	dbSelectArea('SC6')
	//	DBSKIP()
	//ENDDO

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
//INDICE 07 Z06_FILIAL+Z06_PEDIDO+Z06_PALLET+Z06_CAIXA+Z06_PRODUT                                                                                                           

//cProdUlt:=SC6->C6_PRODUTO
cPedido:=SC6->C6_NUM
			

nPagT:=fCalTotPag(SC6->C6_NUM,nMax)

//imprime o cabe็alho
dbSelectArea("SC6")
dbSetOrder(01)
dbSeek(xFilial("SC6")+SC5->C5_NUM,.T.)
if mv_par04 == 1  //Se relatorio
	nPag := 1
	U_VD378PED('1', nPag, nPagT,,,,.F.)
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

/*While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM

	If fVerSC9(SC6->C6_NUM,SC6->C6_ITEM)
	
		_qtdimp := _alignvl( SC6->C6_QTDVEN )
		_prcimp := _alignvl( SC6->C6_PRCVEN, TamSx3("C6_PRCVEN")[1], TamSx3("C6_PRCVEN")[2] )
		_totimp := _alignvl( SC6->C6_VALOR )
		
		dbSelectArea('SB1');dbSetorder(1)
		dbSeek(xFilial('SB1')+SC6->C6_PRODUTO)
		dbSelectArea("SF4");dbSetOrder(1)
		dbSeek(xFilial("SF4")+SC6->C6_TES)
		
		nItemI++

	Endif
	dbSelectArea('SC6')
	SC6->(DBSKIP())

ENDDO*/
//nLin:=fItens(nLin,nMax,SC5->C5_NUM)
nLin:=fItens(nLin,nMax,SC5->C5_INVOICE)
//MaFisEnd()


	aTotais:=fRetTotais(mv_par01)

	/*
	1-Z06_PALLET
	2-QTDE_CAIXA
	3-Z06_PESOB
	4-Z06_PESOL
	5-Z06_ALTURA
	6-Z06_LARGUR
	7-Z06_COMPRI
	*/

if mv_par04 == 1 //.and. nCont > nMax-10
	SC6->(DbSkip(-1)) //Volta ao registro anterior
	oPrn:EndPage()
	//Inicia uma nova pagina
	oPrn:StartPage()
	nPag++
	U_VD378PED('1', nPag, nPagT,,,,.T.)
	nLin    :=1070//1030
endif
	nLin+=70
While(i<=Len(aTotais))

	if mv_par04 == 1	//Se relatorio
			
		if mv_par04 = 1 .and. nCont > nMax-20
			SC6->(DbSkip(-1)) //Volta ao registro anterior
			oPrn:EndPage()
			//Inicia uma nova pagina
			oPrn:StartPage()
			nPag++
			U_VD378PED('1', nPag, nPagT,,,,.T.)
			nLin    :=850
			SC6->(DbSkip())
			nCont:=1
		endif

		oPrn:Line(nLin,0050,nLin,2390)

		nLin+=40
		_totimp := _alignvl( nTotalItem )
		oPrn:Say(nLin,0060,"Pallet:"	,oFont12N)   //,oFont12N)
		oPrn:Say(nLin,0450,Str(aTotais[i][1]),	oFont12N)
		_totimp := _alignvl( nSubTot )
		oPrn:Say(nLin,1400,"Gross Weigth:"	,oFont10N)
		nTotPsBrut+=aTotais[i][8]
		oPrn:Say(nLin,2100,transform(aTotais[i][8], "@E 9,999,999.99")+" KG",	oFont10N)
		
		nLin+=70
		oPrn:Say(nLin,0060,"Boxes: "	,oFont10N)
		oPrn:Say(nLin,0450,Str(aTotais[i][2]),	oFont10N)
					
		oPrn:Say(nLin,1400,"Net Weigth: "	,oFont10N)
		nTotPsLiqu+=aTotais[i][4]
		oPrn:Say(nLin,2100,transform(aTotais[i][4], "@E 9,999,999.99")+" KG",	oFont10N)
		
		nLin+=70						
		oPrn:Say(nLin,0060,"Heigth:"	,oFont10N)   //,oFont12N)
		oPrn:Say(nLin,0450,transform(aTotais[i][5], "@E 9,999,999.99"),	oFont10N)
								
		nLin+=70			
		oPrn:Say(nLin,0060,"Width:"	,oFont10N)   //,oFont12N)
		oPrn:Say(nLin,0450,transform(aTotais[i][6], "@E 9,999,999.99"),	oFont10N)

		nLin+=70			
		oPrn:Say(nLin,0060,"Length:"	,oFont10N)   //,oFont12N)
		oPrn:Say(nLin,0450,transform(aTotais[i][7], "@E 9,999,999.99"),	oFont10N)

		nLin+=70			
		// ((B5_COMPR / 1000) *(B5_ESPESS / 1000) *(B5_LARG / 1000))
		nCubagem:=(aTotais[i][5])*(aTotais[i][6])*(aTotais[i][7])
		nTotCubage+=nCubagem
		oPrn:Say(nLin,0060,"Cubing: "	,oFont10N)   //,oFont12N)
		oPrn:Say(nLin,0450,transform(nCubagem, "@E 999,999.99")+" Mณ",	oFont10N)

		nLin+=100
		//nLin+=200
		nCont+=12
					
	endif
		i+=1
EndDo
	
	if mv_par04 == 1 .and. (nCont > nMax /*.or. nCont > (nMax)-28*/)
			SC6->(DbSkip(-1)) //Volta ao registro anterior
			oPrn:EndPage()
			//Inicia uma nova pagina
			oPrn:StartPage()
			nPag++
			U_VD378PED('1', nPag, nPagT,,,,.T.)
			nLin    :=850
			SC6->(DbSkip())
	endif
	
	oPrn:Line(nLin,0050,nLin,2390)
	nLin+=70
	
	oPrn:Say(nLin,0060,"Volume Features: "	,oFont14N)   //,oFont12N)
	
	nLin+=70
	oPrn:Say(nLin,0060,"Brand: "	,oFont10N)   //,oFont12N)
	oPrn:Say(nLin,0190,"VEDAMOTORS - BRASIL",	oFont10N)

	nLin+=70
	oPrn:Say(nLin,0060,"Quantity: "	,oFont10N)   //,oFont12N)
	oPrn:Say(nLin,0220,AllTrim(STR(Len(aTotais))),	oFont10N)

	nLin+=70
	oPrn:Say(nLin,0060,"Numbering: "	,oFont10N)   //,oFont12N)
	oPrn:Say(nLin,0270,"1 to "+AllTrim(STR(Len(aTotais))),	oFont10N)

	nLin+=70
	oPrn:Say(nLin,0060,"Description: "	,oFont10N)   //,oFont12N)
	oPrn:Say(nLin,0270,"PALLET",	oFont10N)

	nLin+=70
	oPrn:Say(nLin,0060,"Total Net Weight: "	,oFont10N)   //,oFont12N)
	oPrn:Say(nLin,0340,transform(nTotPsLiqu, "@E 9,999,999.999")+" KG",	oFont10N)

	nLin+=70
	oPrn:Say(nLin,0060,"Total Gross Weight: "	,oFont10N)   //,oFont12N)
	oPrn:Say(nLin,0400,transform(nTotPsBrut, "@E 9,999,999.999")+" KG",	oFont10N)

	nLin+=70
	oPrn:Say(nLin,0060,"Total Cubic Meters: "	,oFont10N)   //,oFont12N)
	oPrn:Say(nLin,0330,transform(nTotCubage, "@E 9,999,999.99")+" Mณ",	oFont10N)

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

User Function VD378PED( _layout, _pagatual, _pagtotal,cCompl,cParte, cSequen, lTotais)

	Local cModTransp:=""

	Default cSequen:=""
	Default cCompl:=""
	Default cParte:=""

	If _layout == '1'
		//oPrn:StartPage()
		/*cBitMap := "\images\vedamotors.bmp"
		oPrn:SayBitmap(0075,0140,cBitMap,1802,131)			// Imprime logo da Empresa: comprimento X altura*/

		cBitMap := "\images\logo.png"
		oPrn:SayBitmap(0070,0100,cBitMap,450,130)

		If !Empty(cMenParcial)
			oPrn:Say(0100,1965,(cMenParcial),oFont12N)
		Endif
		oPrn:Say(0195,1965,"Page:",oFont08N)
		oPrn:Say(0195,2085,str(_pagatual,3),oFont08)
		oPrn:Say(0195,2165,"Of",oFont08N)
		oPrn:Say(0195,2245,str(_pagtotal,3),oFont08)

		oPrn:Say(0270,0100, cTitulo,oFont16N)
		oPrn:Say(0270,0600/*0100*/, "Invoice:",oFont16N)
		oPrn:Say(0272,0835/*0335*/,OemToAnsi(SC5->C5_INVOICE),oFont16N)

		///	oPrn:Say(0290,1965,"Impressao:",oFont12N)
		oPrn:Say(0290,1300,"Date:",oFont12N) //1650
		oPrn:Say(0290,1400,Dtoc(date()),oFont12)
		//oPrn:Say(0290,2165,Subs(Time(),1,5),oFont12)

		//box dos dados do cliente
		oPrn:Say(0340,0100,"Importer:",oFont12N)
		oPrn:Say(0340,0255,OemToAnsi(SA1->A1_COD),oFont12)
		oPrn:Say(0340,0385,OemToAnsi(SubString(SA1->A1_NOME,1,38)),oFont12)
		oPrn:Say(0340,1300,"Consignee:",oFont12N) //1650
		oPrn:Say(0340,1520,OemToAnsi(SubString(Z29->Z29_NDESTI/*Z29->Z29_NCLIEN*/,1,38)),oFont12) 

		oPrn:Say(0390,0100,"Adress:",oFont12N)
		oPrn:Say(0390,0230,OemToAnsi(SA1->A1_END),oFont12)
		oPrn:Say(0390,1300,"Transport Mode:",oFont12N) //1650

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

		oPrn:Say(0390,1600,OemToAnsi(cModTransp),oFont12)

		oPrn:Say(0440,0100,"Neighborhood:",oFont12N)
		oPrn:Say(0440,0350,OemToAnsi(SA1->A1_BAIRRO),oFont12)
		oPrn:Say(0440,1300,"Place of departure:",oFont12N)   //1650
		oPrn:Say(0440,1650,OemToAnsi(Z29->Z29_LUGPAR),oFont12)

		oPrn:Say(0490,1300,"Payment Terms:",oFont12N) //1650
		oPrn:Say(0490,1600,OemToAnsi(Z29->Z29_TERPAG),oFont12)
		oPrn:Say(0490,0100,"City/Country:",oFont12N)
		oPrn:Say(0490,355,OemToAnsi(AllTrim(SA1->A1_MUN)+"/"+SYA->YA_DESCR),oFont12)

		oPrn:Say(0540,1300,"Incoterm:",oFont12N) //1650
		oPrn:Say(0540,1490,OemToAnsi(Z29->Z29_TPFRET),oFont12)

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
		ฑฑณ          ณ 03 nCol		Numero da coluna em centimentros	      	    ณฑฑ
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
		
		//box dos produtos
		if(!(lTotais))

			/*oPrn:Say(nLin,0100,OemToAnsi(str(QRYITENS->Z06_PALLET)),oFontT09)  //   oFont08)
			oPrn:Say(nLin,0600,OemToAnsi(QRYITENS->Z06_PEDIDO), oFontT09)
			oPrn:Say(nLin,0900,OemToAnsi(QRYITENS->Z06_CAIXA), oFontT09)
			oPrn:Say(nLin,1400,OemToAnsi(QRYITENS->Z06_PRODUT), oFontT09)
			oPrn:Say(nLin,1700,OemToAnsi(transform(QRYITENS->QTD_LIB, "@E 9,999,999.99")), oFontT09)
			oPrn:Say(nLin,2100,OemToAnsi(QRYITENS->C6_UM), oFontT09)*/

			oPrn:Box(0760,0050,0830,2390)
			oPrn:Say(0775,0100,"Pallet Number"		,oFont12N)
			oPrn:Say(0775,0600,"Order"		,oFont12N)
			oPrn:Say(0775,0900,"Box Number"		,oFont12N)
			oPrn:Say(0775,1400,"Code"		,oFont12N)
			oPrn:Say(0775,1700,"Quantity"		,oFont12N)
			oPrn:Say(0775,2100,"Meas. Unit."	,oFont12N)
		EndIf

	endif
return

//Revisใo 001 - FABRICIO E. RECHE - 11/07/2013 - 'Adaptado para buscar vแrios pedidos conforme parametros'
//Revisใo 002 - Crele e Leandro - 04/09/2013 - Ajustes gerais de lay out e impostos
//Revisใo 003 - Leandro Spiller - 15/10/2013 - AJuste na Quantidade para Residuos de Exporta็ใo - Debitado C6_QTDENT.
//Revisใo 004 - Leandro Spiller - 08/04/2015 - Ajuste no calculo de residuos.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED378   บAutor  ณMicrosiga           บ Data ณ  07/12/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por retornar os totais.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetTotais(cPedido)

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



/*	cQuery+=" SELECT "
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
	cQuery+="           (SELECT SUM(Z06_QTLIB) * B1_PESO FROM SB1010 B1 WHERE B1_COD = Z06_PRODUT AND B1.D_E_L_E_T_ ='' AND B1_FILIAL ='')  LIQUIDO, "
	cQuery+="           Z06_PALLET, "
	cQuery+=" 		  	Z06_LARGUR, "
	cQuery+=" 		  	Z06_COMPRI, "
	cQuery+=" 		  	Z06_ALTURA, "
	cQuery+="   		Z06_PESPAL "
	cQuery+="         FROM "+RetSqlName("Z06")+" "
	//cQuery+="         INNER JOIN "+RetSqlName("SB1")+" ON B1_COD = Z06_PRODUT AND B1_FILIAL ='' AND B1.D "
	cQuery+="         WHERE Z06_PEDIDO IN ("+cPedidos+") "
	cQuery+="         AND D_E_L_E_T_<>'*' "
	
	If(cPNota<>'' .AND. !Empty(cPNota))
		cQuery+="	AND Z06_NF IN ('"+cPNota+"') " 
	Else
		cQuery+="	AND Z06_NF='' " 
	EndIf

	cQuery+="         GROUP BY Z06_PEDIDO, "
	cQuery+="           Z06_CAIXA, "
	cQuery+="           Z06_PRODUT, "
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
	cQuery+="       AND D_E_L_E_T_ = ' ' "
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
	cQuery+="     SUM(BRUTO) AS BRUTO, "
	cQuery+="     SUM(LIQUIDO) LIQUIDO, "
	cQuery+="     COUNT(QTD) QTD, "
	cQuery+="     Z06_LARGUR, "
	cQuery+="     Z06_COMPRI, "
	cQuery+="     Z06_ALTURA, "
	cQuery+="     Z06_PESPAL "
	cQuery+=" FROM ( "
	cQuery+="         SELECT Z06_PRODCX, "
	cQuery+="             COUNT (Z06_PRODCX) QTD, "
	cQuery+="             (B5_COMPR / 1000) B5_COMPR, "
	cQuery+="             (B5_ESPESS / 1000) B5_ESPESS, "
	cQuery+="             (B5_LARG / 1000) B5_LARG, "
	cQuery+="             ROUND( "
	cQuery+="                 ( "
	cQuery+="                     (B5_COMPR / 1000) *(B5_ESPESS / 1000) *(B5_LARG / 1000) "
	cQuery+="                 ), "
	cQuery+="                 4 "
	cQuery+="             ) AS CUBAGEM_CAIXA, "
	cQuery+="             ROUND( "
	cQuery+="                 COUNT(Z06_PRODCX) *( "
	cQuery+="                     (B5_COMPR / 1000) *(B5_ESPESS / 1000) *(B5_LARG / 1000) "
	cQuery+="                 ), "
	cQuery+="                 4 "
	cQuery+="             ) AS CUBAGEM, "
	cQuery+="             ROUND(SUM(BRUTO), 4) BRUTO, "
	cQuery+="             ROUND(SUM(LIQUIDO), 4) LIQUIDO, "
	cQuery+="             Z06_CAIXA, "
	cQuery+="             Z06_PALLET, "
	cQuery+="             Z06_LARGUR, "
	cQuery+="             Z06_COMPRI, "
	cQuery+="             Z06_ALTURA, "
	cQuery+="             Z06_PESPAL "
	cQuery+="         FROM ( "
	cQuery+="                 SELECT Z06_PEDIDO, "
	cQuery+="                     Z06_CAIXA, "
	cQuery+="                     Z06_PRODCX, "
	cQuery+="                     BRUTO, "
	cQuery+="                     Z06_PALLET, "
	cQuery+="                     Z06_LARGUR, "
	cQuery+="                     Z06_COMPRI, "
	cQuery+="                     Z06_ALTURA, "
	cQuery+="                     Z06_PESPAL, "
	cQuery+="                     SUM(PESO_LIQUIDO) LIQUIDO "
	cQuery+="                 FROM ( "
	cQuery+="                         SELECT Z06_PEDIDO, "
	cQuery+="                             Z06_CAIXA, "
	cQuery+="                             Z06_PRODCX, "
	cQuery+="                             Z06_PESOB BRUTO, "
	cQuery+="                             Z06_PESOL LIQUIDO, "
	cQuery+="                             Z06_PALLET, "
	cQuery+="                             Z06_LARGUR, "
	cQuery+="                             Z06_COMPRI, "
	cQuery+="                             Z06_ALTURA, "
	cQuery+="                             Z06_PESPAL, "
	cQuery+="                             SUM(Z06_QTLIB) *(B1_PESO) AS PESO_LIQUIDO "
	cQuery+="                         FROM "+RetSqlName("Z06")+" Z06 "
	cQuery+="                             INNER JOIN SB1010 B1 ON B1_COD = Z06_PRODUT "
	cQuery+="                             AND B1_FILIAL = '' "
	cQuery+="                             AND B1.D_E_L_E_T_ = '' "
	cQuery+="         				  WHERE Z06_PEDIDO IN ("+cPedidos+") "
	cQuery+="         					  AND Z06.D_E_L_E_T_<>'*' "
	
	If(cPNota<>'' .AND. !Empty(cPNota))
		cQuery+="	AND Z06_NF IN ('"+cPNota+"') " 
	Else
		cQuery+="	AND Z06_NF='' " 
	EndIf
	
	cQuery+="                         GROUP BY Z06_PEDIDO, "
	cQuery+="                             Z06_CAIXA, "
	cQuery+="                             Z06_PRODCX, "
	cQuery+="                             Z06_PESOB, "
	cQuery+="                             Z06_PESOL, "
	cQuery+="                             Z06_CAIXA, "
	cQuery+="                             Z06_PALLET, "
	cQuery+="                             Z06_LARGUR, "
	cQuery+="                             Z06_COMPRI, "
	cQuery+="                             Z06_ALTURA, "
	cQuery+="                             Z06_PESPAL, "
	cQuery+="                             B1_PESO "
	cQuery+="                     ) AS INICIAL "
	cQuery+="                 GROUP BY Z06_PEDIDO, "
	cQuery+="                     Z06_CAIXA, "
	cQuery+="                     Z06_PRODCX, "
	cQuery+="                     BRUTO, "
	cQuery+="                     LIQUIDO, "
	cQuery+="                     Z06_CAIXA, "
	cQuery+="                     Z06_PALLET, "
	cQuery+="                     Z06_LARGUR, "
	cQuery+="                     Z06_COMPRI, "
	cQuery+="                     Z06_ALTURA, "
	cQuery+="                     Z06_PESPAL "
	cQuery+="             ) AS TAB "
	cQuery+="             INNER JOIN "+RetSqlName("SB5")+" ON B5_COD = Z06_PRODCX "
	cQuery+="             AND D_E_L_E_T_ <> '*' "
	cQuery+="             AND B5_FILIAL = '"+xFilial("SB5")+"' "
	cQuery+="         GROUP BY Z06_PEDIDO, "
	cQuery+="             Z06_PRODCX, "
	cQuery+="             B5_COMPR, "
	cQuery+="             B5_ESPESS, "
	cQuery+="             B5_LARG, "
	cQuery+="             Z06_CAIXA, "
	cQuery+="             Z06_PALLET, "
	cQuery+="             Z06_LARGUR, "
	cQuery+="             Z06_COMPRI, "
	cQuery+="             Z06_ALTURA, "
	cQuery+="             Z06_PESPAL "
	cQuery+="     ) AS TESTE "
	cQuery+=" GROUP BY Z06_PALLET, "
	cQuery+="     Z06_LARGUR, "
	cQuery+="     Z06_COMPRI, "
	cQuery+="     Z06_ALTURA, "
	cQuery+="     Z06_PESPAL "
	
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
ฑฑบPrograma  ณVED378   บAutor  ณMicrosiga           บ Data ณ  09/12/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna n๚mero de pแginas.		              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fCalTotPag(cPedido,nTotLinhas)

	Local cQuery:=""
	Local nCont:=1
	Local nPagT:=1
	Local aTotais:={}
	Local i:=1
	
	cQuery+="	SELECT "
 	cQuery+="		Z06_PEDIDO, "
 	cQuery+="		Z06_PRODUT, "
 	cQuery+="		Z06_PALLET, "
 	cQuery+="		Z06_CAIXA "
	cQuery+="	FROM "
 	cQuery+="		"+RetSqlName("Z06")+" Z06 "
	cQuery+="	INNER JOIN "+RetSqlName("SC5")+" SC5 ON "
	cQuery+="		SC5.C5_NUM = Z06.Z06_PEDIDO AND SC5.C5_FILIAL='"+xFilial("SC5")+"'
	cQuery+="	WHERE "
 	//cQuery+="		Z06.Z06_PEDIDO='"+cPedido+"' "
	 cQuery+="		SC5.C5_INVOICE='"+mv_par01+"' "
	cQuery+="		AND "
	cQuery+="		Z06.Z06_FILIAL='"+xFilial("Z06")+"' "
	cQuery+="   	AND Z06.D_E_L_E_T_<>'*' "
	
	If(cPNota<>'' .AND. !Empty(cPNota))
		cQuery+="	AND Z06.Z06_NF IN ('"+cPNota+"') " 
	Else
		cQuery+="	AND Z06.Z06_NF='' " 
	EndIf

	cQuery+="	GROUP BY  "
 	cQuery+="		Z06_PEDIDO, "
 	cQuery+="		Z06_PRODUT, "
 	cQuery+="		Z06_PALLET, "
 	cQuery+="		Z06_CAIXA "
	cQuery+="	ORDER BY "
 	cQuery+="		Z06_PALLET, "
 	cQuery+="		Z06_CAIXA, "
 	cQuery+="		Z06_PRODUT "
 
	If Select("QRYPAGES") <> 0 
		QRYPAGES->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYPAGES"

	While QRYPAGES->(!Eof())
		
		if(nCont>nTotLinhas)
				nPagT++
				nCont := 1
		endif
		nCont++	

		QRYPAGES->(Dbskip())

	EndDo

	aTotais:=fRetTotais(cPedido)

	While(i<=Len(aTotais))
		if(nCont>nTotLinhas-20)
				nPagT++
				nCont := 1
		endif
		nCont+=12
		i++
	EndDo

	If nCont > nTotLinhas//-10
		nPagT++
	EndIf

Return nPagT

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED378   บAutor  ณMicrosiga           บ Data ณ  09/12/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que imprime os itens.		            			  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fItens(nLin,nMax,cPedido)

	Local cQuery:=""
	Local nCont:=1
			
	cQuery+=" SELECT Z06_PEDIDO, "
	cQuery+="   Z06_PRODUT, "
	cQuery+="   Z06_PALLET, "
	cQuery+="   Z06_CAIXA, "
	//cQuery+="   SC6.C6_QTDVEN, "
	cQuery+="   SUM(Z06_QTLIB) QTD_LIB, "
	cQuery+="   SC6.C6_UM "
	cQuery+=" FROM "+RetSqlName("Z06")+" Z06 "
	
	cQuery+=" 	INNER JOIN "+RetSqlName("SC6")+" SC6 ON  "
	cQuery+=" 		SC6.C6_NUM = Z06.Z06_PEDIDO	AND	SC6.C6_PRODUTO = Z06.Z06_PRODUT	AND	SC6.C6_FILIAL='"+xFilial("SC6")+"' "
	
	cQuery+=" 	INNER JOIN "+RetSqlName("SC5")+" SC5 ON  "
	cQuery+=" 		SC5.C5_NUM = SC6.C6_NUM	AND SC5.C5_FILIAL='"+xFilial("SC5")+"' "
	
	//cQuery+=" WHERE Z06.Z06_PEDIDO = '"+cPedido+"' "
	cQuery+=" WHERE SC5.C5_INVOICE = '"+cPedido+"' "
	cQuery+="   AND Z06.Z06_FILIAL = '"+xFilial("Z06")+"' "
	cQuery+="   AND SC6.D_E_L_E_T_<>'*' "
	cQuery+="   AND SC5.D_E_L_E_T_<>'*' "
	cQuery+="   AND Z06.D_E_L_E_T_<>'*' "
	
	If(cPNota<>'' .AND. !Empty(cPNota))
		cQuery+="	AND Z06.Z06_NF IN ('"+cPNota+"') " 
	Else
		cQuery+="	AND Z06.Z06_NF='' " 
	EndIf

	cQuery+=" GROUP BY Z06_PEDIDO, "
	cQuery+="   Z06_PRODUT, "
	cQuery+="   Z06_PALLET, "
	cQuery+="   Z06_CAIXA, "
	cQuery+="   SC6.C6_QTDVEN, "
	cQuery+="   SC6.C6_UM "
	cQuery+=" ORDER BY Z06_PALLET, "
	cQuery+="   Z06_CAIXA, "
	cQuery+="   Z06_PRODUT "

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
			U_VD378PED('1', nPag, nPagT,,,,.F.)
			nLin    :=850
			nCont   := 1

		endif
					
		oPrn:Say(nLin,0100,OemToAnsi(str(QRYITENS->Z06_PALLET)),oFontT09)  //   oFont08)
		oPrn:Say(nLin,0600,OemToAnsi(QRYITENS->Z06_PEDIDO), oFontT09)
		oPrn:Say(nLin,0900,OemToAnsi(QRYITENS->Z06_CAIXA), oFontT09)
		oPrn:Say(nLin,1400,OemToAnsi(QRYITENS->Z06_PRODUT), oFontT09)
		oPrn:Say(nLin,1700,OemToAnsi(transform(QRYITENS->QTD_LIB, "@E 9,999,999.99")), oFontT09)
		oPrn:Say(nLin,2100,OemToAnsi(QRYITENS->C6_UM), oFontT09)

		nLin+=0040
		nCont++
		//nReg++
		
		QRYITENS->(Dbskip())

	EndDo

Return nLin
