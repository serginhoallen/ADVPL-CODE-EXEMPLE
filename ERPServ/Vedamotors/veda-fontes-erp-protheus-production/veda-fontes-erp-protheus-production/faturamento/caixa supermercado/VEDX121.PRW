#include "rwmake.ch"
#include "topconn.ch"
#INCLUDE "SET.CH"
#INCLUDE "protheus.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#Include "fileio.ch"

#define DS_MODALFRAME   128

User Function VEDX121()
***********************
Private bMostra:=.T.

U_VEDX121L()

Return

User Function VEDX121N()
***********************
Private bMostra:=.F.

U_VEDX121L()

Return

/**********************************************************************************************************************************************************
Data...........: 12.08.2006
Descricao…: PROGRAMA PARA LIBERACAO DE PEDIDOS - CONFERENCIA E LIBERACAO NA EMBALAGEM
***********************************************************************************************************************************************************/


User Function VEDX121L()
************************
Private lSldSepar:=SuperGetMV("VD_C121SEP",.F.,.T.)   //// Define se debita quantidade jแ separada do produto e nใo liberado do estoque do saldo disponํvel
Private nSldEst	:=0
Private nReserva:=0
Private nSepara	:=0

Private oDialog121

private aHeader	:= {}
private aCols 	:= {}

Private nNumCxMax:=0
Private lBlqCxMax:=.F.

Private cC9VDLIBES:="N"

Private lDigQtd := .F.
Private nQtdEmb := 0
Private cTpEan

Private lEInd	:=.F.    //// Utilizado para identificar pedidos do tipo Industria (com produtos do tipo Industria)
Private lOffRoad:=.F.

Private n7Semaforo:=0
Private cFile

aColsPED		:= {}
aInt			:= {}
aInternos		:= {}
aCabec			:= {}

Private cNum 			:= space(06)
Private cSeq 			:= space(06)
Private cAgreg
Private lCkxSepara:=.F.
cLocFis			:= space(20)
cProduto		:= space(16)
cDescPro   		:= space(100)
nQtdPed			:= 0.00
nQtdLib			:= 0.00
nCliente		:= Space(50)
cEstado			:= Space(02)
nTotSep			:= 0.00
nMax			:= 0
nMax2			:= 0
nLinha			:= 0

cNumAux			:= space(06)
cProdutoAux		:= space(16)
cDescProAux		:= space(100)
nQtdPedAux		:= 0.00
nQtdPendAux		:= 0.00
nQtdLibAux		:= 0.00
cEAN14			:= ''

cPedDtIni		:= "" //armazena a data inicio da separacao do pedido
cProdDtIni		:= ""
cPrdDtIni		:= ""

Private oNum, oCliente, nQdisp, oCaixa, oPL, cTrCod, cTranspo, oSeq
nQdisp := 0.00
cEntreg := space (10)

Private nQtPed := 0, nQtLib := 0, aPrdPend := {}

AADD(aHeader,{ "Sep." 			, "SEP"		, 	"@!"        ,  1, 0, '' , "๛", "C", "" } )
AADD(aHeader,{ "It.Ped." 	, "ITEM"		, "@!"        ,  3, 0, '' , "๛", "C", "" } )
AADD(aHeader,{ "C๓d.Produto" 	, "PRODUTO"		, "@!"        ,  15, 0, '' , "๛", "C", "" } )
AADD(aHeader,{ "Loc.Fis." 		, "cLocFis"   	, "@!",20,0,'',"๛","C","" } )
AADD(aHeader,{ "Qtd.Ped." 		, "nQtdPed"   	, "@E 999999.99",10,2,'',"๛","N","" } )
AADD(aHeader,{ "Qtd.Pend." 		, "nQtdPend"   	, "@E 999999.99",10,2,'',"๛","N","" } )
AADD(aHeader,{ "Qtd.Lib." 		, "nQtdLib"   	, "@E 999999.99",10,2,'',"๛","N","" } )
AADD(aHeader,{ "Desc.Produto" 	, "cDescPro"   	, "@!",100,0,'',"๛","C","" } )


lpri	:= .T.
lpris	:= .T.

@ 000,000 TO 550,800 DIALOG oDialog121 TITLE "Libera็ใo de Pedidos - C๓d.Barras"

//CABEวALHO
@ 005,005 SAY "Nr. Pedido: " OF oDialog121 PIXEL
@ 004,050 MSGET oNum VAR cNum Picture "@!" Size 40,10  OF oDialog121 PIXEL Valid ValidaNumPed(cNum,cSeq,1)
@ 004,095 MSGET oSeq VAR cSeq Picture "@!" Size 40,10  OF oDialog121 PIXEL Valid ValidaNumPed(cNum,cSeq,2)


@ 005,140 SAY "Cliente: " OF oDialog121 PIXEL
@ 004,165 MSGET oCliente VAR nCliente When .F. Size 130,10 OF oDialog121 PIXEL

If bMostra
	@ 005,297/*330*/ BUTTON "Libera Pedido"	SIZE 55,10 OF oDialog121 Pixel Action _Mata410(.F.)
EndIf

oCkxSepara := TCheckBox():New(006,354,'M. Separados',{||lCkxSepara},oDialog121,100,210,,{|| fCgCkxSepa()},,,,,,.T.,,,)

nMax  := Len(aHeader)
nMax2 := Len(aCols)

@ 020,005 TO 230, 395 MULTILINE DELETE object oPed

@ 235,162 SAY "Total de Itens separados: " OF oDialog121 PIXEL
@ 235,225 MSGET oTotSep VAR nTotSep Picture "@E 99,999.99" When .F. Size 40,10 OF oDialog121 PIXEL

//@ 215,10  BUTTON "ORD"	        SIZE 30,20 Action ORDE()
@ 235,005 BUTTON "Imp. Packing List"	SIZE 55,15 OF oDialog121 Pixel Action ImpPAC()
@ 255,005 BUTTON "Imp. Diferencas"		SIZE 55,15 OF oDialog121 Pixel Action ImpDIF()
@ 235,065 BUTTON "Imp. Estoque"			SIZE 55,15 OF oDialog121 Pixel Action u_VEDX121R(cNum)
@ 255,065 BUTTON "Imp. Etiquetas"		SIZE 55,15 OF oDialog121 Pixel Action ImpEtq(cNum)

@ 255,200 BUTTON "Separacao"			SIZE 55,15 OF oDialog121 Pixel Action MostraSep()
@ 255,260 BUTTON "Gravar"				SIZE 55,15 OF oDialog121 Pixel Action fbtnGravar()//_Mata410(.T.)
@ 255,320 BUTTON "Fechar"				SIZE 55,15 OF oDialog121 Pixel Action Close(oDialog121)

//@ 215,280 BMPBUTTON TYPE 1 ACTION _Mata410()
//@ 215,310 BMPBUTTON TYPE 2 ACTION Close(oDialog121)

ACTIVATE DIALOG oDialog121 CENTERED

FClose(n7Semaforo)

If !Empty(cFile)
	FErase(cFile)
Endif
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณWillian Wamser      บ Data ณ  02/06/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelos eventos OnChange do componente     บฑฑ
ฑฑบ          ณbotใo gravar.                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnGravar()
	Local lErro:=.F.
	
	lErro:=fValNumCai(cNum)
	
	If(!lErro)
		_Mata410(.T.)
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณWillian Wamser      บ Data ณ  02/06/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel por validar as caixas antes de gravar.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValNumCai(cPedido)

	Local cQuery:=""
	Local cquery2:=""
	Local nUltCaixa:=0
	Local i:=1
	Local lErro:=.F.

	cQuery+="	SELECT  TOP 1 "
	cQuery+="		ZL_CAIXA "
	cQuery+="	FROM "
	cQuery+="		"+RetSqlName("SZL")+" "
	cQuery+="	WHERE "
	cQuery+="		D_E_L_E_T_<>'*' "
	cQuery+="		AND "
	cQuery+="		ZL_FILIAL='"+xFilial("SZL")+"' "
	cQuery+="		AND "
	cQuery+="		ZL_PEDIDO='"+cPedido+"' "
	cQuery+="	ORDER BY "
	cQuery+="		CAST(ZL_CAIXA AS INT) DESC "

	If Select("QRYSZL1") <> 0
		QRYSZL1->(dbCloseArea())
	Endif
	
	TCQUERY cQuery NEW ALIAS "QRYSZL1"
	
	If QRYSZL1->(!Eof())
		nUltCaixa:=Val(QRYSZL1->ZL_CAIXA)
		While(i<=nUltCaixa .and. lErro=.F.)
			
			cQuery2:=""
			cQuery2+="	SELECT "
			cQuery2+="		ZL_CAIXA "
			cQuery2+="	FROM "
			cQuery2+="		"+RetSqlName("SZL")+" "
			cQuery2+="	WHERE "
			cQuery2+="		D_E_L_E_T_<>'*' "
			cQuery2+="		AND "
			cQuery2+="		ZL_FILIAL='"+xFilial("SZL")+"' "
			cQuery2+="		AND "
			cQuery2+="		ZL_PEDIDO='"+cPedido+"' "
			cQuery2+="		AND "
			cQuery2+="		ZL_CAIXA='"+cValTochar(i)+"' "

			If Select("QRYSZL2") <> 0
				QRYSZL2->(dbCloseArea())
			Endif
	
			TCQUERY cQuery2 NEW ALIAS "QRYSZL2"
	
			lErro:=QRYSZL2->(Eof())
			
			i+=1
		
		EndDo

		If(lErro) //Se nใo encontrou falta de caixa
			Aviso("ATENวรO","Por favor, verifique a sequ๊ncia de caixas, a caixa "+cValToChar(i-1)+" nใo existe.",{"Ok"})
		EndIf
	Endif

Return lErro


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณWillian Wamser      บ Data ณ  24/02/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelos eventos OnChange do componente     บฑฑ
ฑฑบ          ณoCkxSepara.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCgCkxSepa()
	
	If (lCkxSepara=.F.)
		lCkxSepara:=.T.
	Else
		lCkxSepara:=.F.
	EndIf
	
	ValidaNumPed(cNum,cSeq,2)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  04/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ValidaNumPed(cNumPed,cSeqA,nOpcao)
*************************************************
//Fun็ใo de valida็ใo da digita็ใo do nr. do pedido
Local lRet

lEInd	:=.F.    //// Utilizado para identificar pedidos do tipo Industria (com produtos do tipo Industria)
lOffRoad:=.F.

If Empty(cNumPed)
	cNum:=space(06)
	cSeq:=space(06)
	aCols:={}
	Return .T.
Endif

If RunNotExc(xFilial("SC5"),cNumPed)
	U_fMsgBlq3("Pedido em Separa็ใo","Este pedido jแ estแ em processo de separa็ใo por ","outro CAIXA!")
	Return .F.
Endif

DbSelectArea("SC5")
SC5->(DbSetOrder(1))

if !SC5->(DbSeek(xFilial("SC5")+cNumPed))
	U_fMsgBlq3("Libera็ใo de Pedidos","Pedido nใo existe na base.")
	cNum := cNumPed
	dlgRefresh(oDialog121)
	oPed:Refresh()
	Return .F.
Endif


If nOpcao<>1 /// Valida apenas pedido (Chamada com sequencial)
	
	cAgreg:=fBuscaAgreg(cNumPed,1)
	
	/*
	If Empty(cAgreg)
	cAgreg:="0001"
	Else
	cAgreg:=soma1(cAgreg)   /// Separa na pr๓xima sequencia
	Endif
	*/
	
	
	
	/////
	If !lRet.and.Empty(cSeqA)
		cSeq:=fBuscaSeq(cNum)
		cSeqA:=cSeq
		If Empty(cSeqA)
			U_fMsgBlq3("Sequencia INVมLIDA","Pedido precisa ser REIMPRESSO ou SEQUENCIA NรO EXISTE!.")
			dlgRefresh(oDialog121)
			oPed:Refresh()
			Return .F.
		Endif
	Endif
	
	/// Verifica se pedido foi alterado e libera็๕es da SC9 perdidas
	lRet:=fRelibera(cNum)
	
	If lRet
		
		
		nQtPed := 0
		aCols:={}
		
		ZZ6->(DBSetOrder(4))
		If !ZZ6->(DBSeek(xFilial("ZZ6")+cNumPed+cSeqA))
			U_fMsgBlq3("Sequencia INVมLIDA","Pedido precisa ser REIMPRESSO ou SEQUENCIA NรO EXISTE!.")
			dlgRefresh(oDialog121)
			oPed:Refresh()
			Return .F.
		Endif
		
		cQry := "SELECT B1_COD C6_PRODUTO, "
		cQry += "	B1_DESC AS DESCPRO, "
		cQry += "	B1_LOCFIS AS LOCFIS, "
		cQry += "	C6_QTDVEN AS QTDPED, "
		cQry += "	(SELECT SUM(C9_QTDLIB) FROM "+RetSqlName("SC9")+" C9 WHERE C9_FILIAL = C6_FILIAL AND C9_PEDIDO = C6_NUM AND C9_ITEM = C6_ITEM  AND C9_PRODUTO = B1_COD AND  "
		cQry += " 		C9_NFISCAL = '' AND C9_BLCRED = '' AND C9_VDLIBES <> 'S' AND C9_VEDSEQ='"+cSeqA+"' AND C9.D_E_L_E_T_ <> '*') AS QTDPEND, C6_ITEM , B1_GRVENDA "
		cQry += "FROM "+RetSqlName("SC6")+" C6, "+RetSqlName("SB1")+" B1  "
		cQry += "WHERE "
		cQry += "	C6_FILIAL =  '" + xFilial("SC6") + "' AND "
		cQry += "	C6_NUM = '" + cNumPed + "'  AND "
///		cQry += "	C6_PRODUTO = B1_COD AND C6_FILIAL = B1_FILIAL AND " /// Corre็ใo Fabricio 21/11/2017
		cQry += "	B1_FILIAL='"+xFilial("SB1")+"' AND B1_COD=C6_PRODUTO  AND "  
		cQry += "	C6_BLQ <> 'R' AND "
		cQry += "	(SELECT SUM(C9_QTDLIB) FROM "+RetSqlName("SC9")+" C9 WHERE C9_FILIAL = C6_FILIAL AND C9_PEDIDO = C6_NUM AND C9_ITEM = C6_ITEM  AND C9_PRODUTO = B1_COD AND  "
		cQry += " 		C9_NFISCAL = '' AND C9_BLCRED = '' AND C9_BLEST=' ' AND C9_VDLIBES <> 'S' AND C9_VEDSEQ='"+cSeqA+"' AND C9.D_E_L_E_T_ <> '*' ) > 0 AND  "
		cQry += "	B1.D_E_L_E_T_ <> '*' AND C6.D_E_L_E_T_ <> '*'  "
		cQry += "ORDER BY LOCFIS, C6_ITEM "
		
		If Select("QRY") <> 0
			dbSelectArea("QRY")
			dbCloseArea("QRY")
		Endif
		
		TCQUERY cQry NEW ALIAS "QRY"
		
		If  QRY->(Eof())
			///			MsgBox("Pedido Totalmente Faturado, Bloqueado ou Liberado.","Libera็ใo de Pedidos","INFO")
			U_fMsgBlq3("Libera็ใo de Pedidos","Pedido Totalmente Faturado, Bloqueado ou Liberado.")
			dlgRefresh(oDialog121)
			oPed:Refresh()
			Return .F.
		Endif
		
		SZV->(DBSetOrder(1))
		While QRY->(!EOF())
			aAdd(aCols,{space(01),QRY->C6_ITEM,QRY->C6_PRODUTO,QRY->LOCFIS,QRY->QTDPED,QRY->QTDPEND,0,QRY->DESCPRO,.F.})
			nQtPed += QRY->QTDPED
			If QRY->B1_GRVENDA=="99-IND"
				lEInd	:=.T.
			ElseIf SZV->(DBSeek(xFilial("SZV")+QRY->B1_GRVENDA))
				If SZV->ZV_OFFROAD=="S"
					lOffRoad:=.T.
				Endif
			Endif
			QRY->(DbSkip())
		End
		
		ASORT(aCols,1,1)         

		//********************************* NOVO 22/02/2008 *************************************************************
		aColsPED := aCols
		CarregaPL()
		dlgRefresh(oDialog121)
		oPed:Refresh()
		//***************************************************************************************************************
		
		
		SC5->(DBSetOrder(1))
		SC5->(DBSeek(xFilial("SC5")+cNum))
		
		cEntreg := SC5->C5_ENTREG
		cTrCod  := SC5->C5_TRANSP
		
		SA1->(DBSetOrder(1))
		SA1->(DBSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI))
		
		nCliente := SA1->A1_NOME
		cEstado	 := SA1->A1_EST
		
		If Alltrim(SA1->A1_COD)$ SuperGetMV("VD_CLISEPQ",.F.,"")
			lDigQtd:=.T.
		Else
			lDigQtd:=.F.
		Endif
		
		nNumCxMax:=SA1->A1_VDMAXVL
		lBlqCxMax:=.F.
		
		SA4->(DbSetOrder(1))
		If SA4->(DbSeek(xFilial("SA4")+SC5->C5_TRANSP))
			cTranspo  := SA4->A4_NREDUZ
		Else
			cTranspo  :=""
		Endif
		//** OBTENDO DATA/HORA INICIO DA SEPARACAO DO PEDIDO
		cPedDtIni := DataHoraAtu()
		//*************************************************
		lRet:=.T.
		
	Endif
Else
	cSeq:=Space(6)
	nQtPed := 0
	aCols:={}
	dlgRefresh(oDialog121)
	oPed:Refresh()
	
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  04/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ          
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function _Mata410(bVlQtd)
********************************
	Local cQuery, cQrySZL
	Local cQuerySC9
	Local aRecSZL:={}
	Local cProdSZL:=""
	Local aVerifica:=fVerPend(cNum)
	Local i
	Local nQtdeLib:=0
	Local lReturnTsc:=.T.

	///cAgreg	:=" "

	If !aVerifica[1] /// Itens pendentes neste sequencia
		Return .F.
	ElseIf !aVerifica[2]  /// Itens pendentes em outra  sequencia
		fLimpaTela()
	Endif

	If aVerifica[2].and. aVerifica[1] .and. MSGBOX("Confirma Libera็ใo?","Libera็ใo de Pedidos","YESNO")
		
		If !fVerCXAberta()
			Return .F.
		Endif
		
		If U_fVerDiv(cNum,cSeq)
			
			If !VldCaixa()
				If !MSGBOX("Continua com a libera็ใo do pedidos?","Confirma Libera็ใo?","YESNO")
					Return .F.
				Endif
			Endif
			
			If !bVlQtd .AND. nTotSep > 0
				U_fMsgBlq3("Inconsist๊ncia","Para liberar parcialmente o saldo do pedido utilize a ","op็ใo de separa็ใo e confirme efetuando a grava็ใo da libera็ใo do pedido.")
				Return .F.
			EndIf
			
			If !bVlQtd
				if !MSGBOX("Esta rotina irแ liberar todo o saldo do pedido. Confirma?","Libera็ใo de Pedidos","YESNO")
					Return .F.
				EndIf
			EndIf
			
			nQtdeLib:=fQtdLibera()

			//conout("nQtPed: "+cValToChar(nQtPed))
			//conout("nQtdeLib: "+cValToChar(nQtdeLib))

			If nQtPed > nQtdeLib//nQtLib
				MsgBox("Pedido separado com quantidade menor que a liberada ou n๚mero mแximo de volumes.","Libera็ใo de Pedidos","INFO")
				fGeraEmail(cNum,aPrdPend,.f.)
			Endif
			
			If Empty(cAgreg)
				
				cQuerySC9:=" SELECT MAX(C9_AGREG) AGREG "
				cQuerySC9+=" FROM "+RetSqlTab("SC9")+" WHERE C9_FILIAL='"+xFilial("SC9")+"' AND C9_PEDIDO='"+cNum+"' "
				cQuerySC9+=" 	AND "+RetSqlDel("SC9")
				
				If Select("QRYSC9") <> 0
					QRYSC9->(dbCloseArea())
				Endif
				
				TCQUERY cQuerySC9 NEW ALIAS "QRYSC9"
				
				If Empty(QRYSC9->AGREG)
					cAgreg:="0001"
				Else
					cAgreg:=Soma1(QRYSC9->AGREG)
				Endif
				
			Endif
			
			cQrySZL:=" SELECT ZL_PRODUTO, ZL_PEDIDO, ZL_QTDLIB, SZL.R_E_C_N_O_ REG FROM "+RetSqlTab("SZL")
			cQrySZL+=" WHERE "+RetSqlFil("SZL")+" AND ZL_PEDIDO='"+cNum+"' AND "+RetSqlDel("SZL")+" ORDER BY ZL_PRODUTO "
			
			If Select("QSZL") <> 0
				dbSelectArea("QSZL")
				dbCloseArea("QSZL")
			Endif
			
			TCQUERY cQrySZL NEW ALIAS "QSZL"
			
			Begin Transaction
			
			While QSZL->(!Eof())
				
				nQtL:=0
				aRecSZL:={}
				cProdSZL:=QSZL->ZL_PRODUTO
				
				While QSZL->(!Eof()).and.cProdSZL==QSZL->ZL_PRODUTO
					
					nQtL+=QSZL->ZL_QTDLIB
					aadd(aRecSZL,QSZL->REG)
					QSZL->(DBSkip())
				End
				
				
				SC6->(DbSetOrder(2))
				SC6->(DbSeek(xFilial("SC6")+cProdSZL+cNum))
				
				SC9->(dbSetorder(1))
				SC9->(dbseek(xFilial("SC9")+SC6->C6_NUM+SC6->C6_ITEM))
				
				While SC9->(!EOF()) .And. SC9->C9_FILIAL = SC6->C6_FILIAL .And. SC9->C9_PEDIDO == SC6->C6_NUM .And. SC9->C9_ITEM == SC6->C6_ITEM .And. nQtL > 0
					If Empty(SC9->C9_BLCRED) .and. SC9->C9_VDLIBES<>'S'  .And. Empty(SC9->C9_NFISCAL)
						If nQtL >= SC9->C9_QTDLIB
							Reclock("SC9",.F.)
							SC9->C9_VDLIBES:="S"
							SC9->(MSUnlock())
							nQtL-=SC9->C9_QTDLIB
							/*
							Else
							nSldQtd:=SC9->C9_QTDLIB - nQtL
							Begin Transaction
							nVlrCred := 0
							SC9->(A460Estorna(,,@nVlrCred))
							cC9VDLIBES:="S"
							MaLibDoFat(SC6->(RecNo()),nQtL,.T.,.T.,.F.,.F.,.F.,.F.)
							SC6->(MaLiberOk({SC9->C9_PEDIDO},.F.))
							cC9VDLIBES:="N"
							MaLibDoFat(SC6->(RecNo()),nSldQtd,.T.,.T.,.F.,.T.,.F.,.F.)
							SC6->(MaLiberOk({SC9->C9_PEDIDO},.F.))
							End Transaction
							nQtL:=0
							*/
						EndIf
					EndIf
					SC9->(dbSkip())
				End
				
				If nQtL<>0
					DisarmTransaction()
					U_fMsgBlq3("Itens com PROBLEMAS","Os seguintes itens apresentam diverg๊ncias entre separa็ใo e libera็ใo de FATURAMENTO. Verifique c/o PCP! ","Item: "+cProdSZL)
					lReturnTsc:=.F.
					//Return .F.
				Endif
				
				If(lReturnTsc)
					For i:=1 to len(aRecSZL)
						SZL->(DBGoto(aRecSZL[i]))
						Reclock("SZL",.F.)
						SZL->(DBDelete())
						SZL->(MSUnlock())
					Next i
				EndIf
				
			End
			
			End Transaction

			If(!lReturnTsc)
				Return .F.
			EndIf

			// Tratativa registros antigos antes de preencher Agreg jแ na grava็ใo
			cQry:=" UPDATE "+RetSqlName("Z06")+" SET Z06_STATUS = 'L' "
			cQry+=" , Z06_DTLBEX = '"+DTOS(DDATABASE)+"' "
			If !Empty(cAgreg)
				cQry+=" ,Z06_AGREG = '"+cAgreg+"' "
			Endif
			cQry+=" WHERE Z06_FILIAL = '"+xFilial("Z06")+"' AND Z06_PEDIDO = '"+cNum+"' AND Z06_STATUS <> 'F' "
			If !Empty(cAgreg)
				cQry+=" AND Z06_AGREG = ' ' "
			Endif
			
			TCSQLExec(cQry)
			/// Fim tratativa registros antigos
			
			cQry:=" UPDATE "+RetSqlName("Z06")+" SET Z06_STATUS = 'L', Z06_DTLBEX = '"+DTOS(DDATABASE)+"' "
			cQry+=" WHERE Z06_FILIAL = '"+xFilial("Z06")+"' AND Z06_PEDIDO = '"+cNum+"' AND Z06_STATUS <> 'F' "
			cQry+=" AND Z06_AGREG = '"+cAgreg+"' "
			
			TCSQLExec(cQry)
			
			If !Empty(cAgreg)
				
				cQry:=" UPDATE "+RetSqlName("SC9")+" SET C9_AGREG = '"+cAgreg+"' "
				cQry+=" WHERE C9_FILIAL = '"+xFilial("SC9")+"' AND C9_PEDIDO = '"+cNum+"' AND C9_AGREG = ' ' "
				cQry+=" 		AND C9_VDLIBES='S' AND C9_NFISCAL=' '  AND D_E_L_E_T_<>'*'  "
				///		cQry+=" 		AND C9_BLEST=' ' AND C9_NFISCAL=' '  AND D_E_L_E_T_<>'*'  "
				
				TCSQLExec(cQry)
				
				///		cAgreg:=fBuscaAgreg(cNum,2)
				
			Endif

			U_fInfObs(cNum,.T.)  /// Informa็ใo do pedido
			
			MsgBox("Produtos Liberados com Sucesso.","Liberacao","INFO")
			
			fLimpaTela()
			
		Endif
		
	Endif

Return .t.

Static Function fQtdLibera()
	
	Local nQtLib:=0

	dbSelectArea("SZL")
	dbSetOrder(1)
	dbSeek(xFilial("SZL")+cNum)
	While SZL->(!EOF()) .And. SZL->ZL_PEDIDO == cNum
		
		
		
		nQtLib += SZL->ZL_QTDLIB
		SZL->(dbSkip())
	EndDo

Return	nQtLib

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  06/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ImpDIF()

dlgRefresh(oDialog121)

cSavCur1:="";cSavRow1:="";cSavCol1:="";cSavCor1:="";cSavScr1:="";CbTxt:=""
CbCont:="";cabec1:="";cabec2:="";wnrel:=""
nOrdem:=0
tamanho:="M"  //M=132 colunas, P=80 colunas, G=220 colunas
titulo :="LIBERACAO PEDIDOS - DIFERENCAS PEDIDO X LIBERACAO"
cDesc1 :="Este relatorio emite a relacao dos produtos com diferencas em relacao ao pedidos original"
cDesc2 :=""
cDesc3 :=""
cString:="SC5"
aReturn:={ "Especial", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog:="VED121"
nLastKey:= 0


cbText   := space(10)
cbCont   := 0
//           		  10		20		  30		40		  50		60		  70		80		  90		100		  110		120		  130
//           1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
cabec1  :=  "ENTREGA: "+DTOC(cEntreg)+"  -  CLIENTE: "+cEstado+" / "+SubStr(nCliente,1,31)+ "  -  TRANSP: "+ cTranspo
cabec2	:=  "ITEM   CODIGO               DESCRICAO PRODUTO                      QTD. PED.   QTD. LIB.     DIF.     OBSERVAวีES"

wnrel   := "DF"+cNum

li          := 80
m_pag		:= 1
wnrel 		:= SetPrint(cString,wnrel,,titulo,cDesc1,cDesc2,cDesc3,.T.,{},.T.,Tamanho,,.T.)

If LastKey() == 27 .or. nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If LastKey() == 27 .OR. nLastKey == 27
	Return
Endif

titulo 	:= "DIFERENCAS PEDIDO X LIBERACAO. PEDIDO NR.: " + cNum

RptStatus({|| ImpDIFRel() })

Return

Static Function ImpDIFRel()
lin   := 9
cReg  := space(06)
cabec(titulo,cabec1,cabec2,nomeprog,tamanho)

DbSelectArea("SC6")
DbSetOrder(1)
DbGotop()
DbSeek(xFilial("SC6")+cNum)

While !EOF() .AND. SC6->C6_NUM = cNum
	if (BuscaQtdPed(SC6->C6_PRODUTO)-BuscaQtdLibaCols(SC6->C6_PRODUTO)) > 0
		@ lin, 001 PSAY SC6->C6_ITEM
		@ lin, 007 PSAY SC6->C6_PRODUTO
		@ lin, 022 PSAY Substr(DescSB1(SC6->C6_PRODUTO),1,40) //busca a descricao do produto
		@ lin, 064 PSAY BuscaQtdPed(SC6->C6_PRODUTO)  PICTURE "@E 999,999.99"  //qtd vendida - qtd ja liberada em sc9 - qtd faturada
		@ lin, 073 PSAY BuscaQtdLibaCols(SC6->C6_PRODUTO)  PICTURE "@E 999,999.99" // qtd liberada na operacao corrente
		@ lin, 085 PSAY BuscaQtdPed(SC6->C6_PRODUTO)-BuscaQtdLibaCols(SC6->C6_PRODUTO) PICTURE "@E 999,999.99"  //diferencas
		@ lin, 099 PSAY "_____________________________"  //observa็๕es
		
		DbSelectArea("SB1")
		DbSetOrder(1)
		lin++
		if lin > 72
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
			lin := 9
		endif
	endif
	DbSelectArea("SC6")
	DbSkip()
End


Set Device To Screen

If aReturn[5] == 1
	Set Printer TO
	dbCommitall()
	ourspool(wnrel)
Endif
MS_FLUSH()
Return

Static Function DescSB1(produto)
cDescSB1 := ""
DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+produto)
cDescSB1 := SB1->B1_DESC
Return(cDescSB1)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  06/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function BuscaQtdPed(produto)
Local i
nQtd := 0
For i:=1 to len(aCols)
	if produto == substr(aCols[i,3],1,15)
		nQtd := aCols[i,6]
		exit
	endif
Next i

Return(nQtd)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  06/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function BuscaQtdLibaCols(produto)
Local i
nQtd := 0
For i:=1 to len(aCols)
	if produto == substr(aCols[i,3],1,15)
		nQtd := aCols[i,7]
		exit
	endif
Next i

Return(nQtd)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  04/12/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

//*************************** EXIBE JANELA PARA SEPARACAO DE PEDIDOS ************************************************************
Static function MostraSep()
***************************
DBSelectArea("SZL")
Private cMarca   	:= 	GetMark()
Private nPesLibAux	:=	fSomaPeso()[1]
Private _cViewBip 	:= ''
Private oViewBip
Private nQtBip 		:= 0
Private oQtdEmb
///Private oCaixa
Private aCampos 	:= {}
Private oPL
Private lLibEdtCX:=.F.
Private lLibEdtPt:=.F.
Private cCaixa := fGetMaxCx(2)
Private cPalletTel:=Space(5)
///Private oCaixa

If cCaixa=="00"
	//cCaixa:="01"
	cCaixa:="1"
Endif

DEFINE FONT oBold    NAME "Arial" SIZE 0, -14 BOLD

Set Key VK_F4 TO MT010F4()

//Resolucao de Tela
aSize		:= MsAdvSize( .F. )
aObjects := {}
AAdd( aObjects, { 100, 35,  .t., .f., .t. } )
AAdd( aObjects, { 100, 100 , .t., .t. } )
AAdd( aObjects, { 100, 50 , .t., .f. } )
aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj  := MsObjSize( aInfo, aObjects)

AADD(aCampos,{ "ZL_OK"		 	,, "", ""})
AADD(aCampos,{ "ZL_PRODUTO" 	,, "Produto", ""})
AADD(aCampos,{ "ZL_PALLET" 		,, "Pallet", ""   	} )
AADD(aCampos,{ "ZL_CAIXA" 		,, "Caixa", ""   	} )
AADD(aCampos,{ "ZL_QTPED"		,, "Qtd.Pedida","@E 999999.99"})
AADD(aCampos,{ "ZL_QTDLIB"		,, "Qtd.Lib.", "@E 999999.99" } )
AADD(aCampos,{ "ZL_DESC"		,, "Desc.Produto", "" } )

//Definicao do semaforo
aCor_ZL := {}
//aAdd(aCor_ZL,{"SZL->ZL_QTDLIB == SZL->ZL_QTPED","BR_VERDE"	})
//aAdd(aCor_ZL,{"SZL->ZL_QTDLIB <> SZL->ZL_QTPED","BR_VERMELHO"})
aAdd(aCor_ZL,{"u_C2VLDEXP()","BR_VERDE"	})
aAdd(aCor_ZL,{"!(u_C2VLDEXP())","BR_VERMELHO"})

dbSelectArea("SZL")
//dbSetOrder(2)
cMuda:=" ZL_FILIAL=='"+xFilial("SZL")+"' .and. ZL_PEDIDO == '"+cNum+"' .AND. ZL_SEQ=='"+cSeq+"'"
///cMuda:=" ZL_FILIAL=='"+xFilial("SZL")+"' .and. ZL_PEDIDO == '"+cNum+"' " ////.AND. POSICIONE('SC9',13,xFilial('SC9')+ZL_PRODUTO+ZL_PEDIDO+'"+cSeq+"','C9_VEDSEQ')=='"+cSeq+"'"
///cMuda:=" ZL_FILIAL=='"+xFilial("SZL")+"' .and. ZL_PEDIDO == '"+cNum+"' .AND. POSICIONE('SC9',12,xFilial('SC9')+ZL_PRODUTO+ZL_PEDIDO,'C9_VEDSEQ')=='"+cSeq+"'"
//cMuda:="ZL_PEDIDO == '"+cNum+"' .AND. ZL_LIB == ' '"
Set Filter To &cMuda
dbSetOrder(3)
dbGotop()

///DEFINE MSDIALOG oPL TITLE "Montagem Packing List" FROM If( FlatMode(), 0, aSize[7] ),0 TO aSize[6],aSize[5] PIXEL OF oMainWnd
DEFINE MSDIALOG oPL TITLE "Montagem Packing List" FROM If( FlatMode(), 0, aSize[7] ),0 TO aSize[6],aSize[5] Pixel Style DS_MODALFRAME
                         
///DEFINE MsDialog oDlg1 From 060,018 To 586,1007 Title cTitulo Pixel Style DS_MODALFRAME

@ 005,314/*250*/ SAY "Qtd.Pendente" OF oPL PIXEL FONT oBold
oNqtdPed 					:= TSAY():Create(oPL)
oNqtdPed:cName 				:= "oNqtdPed"
oNqtdPed:cCaption 			:= "0.00"
oNqtdPed:nLeft 		   		:= 695//550
oNqtdPed:nTop 		   		:= 030
oNqtdPed:nWidth 			:= 120
oNqtdPed:nHeight 			:= 34
oNqtdPed:lShowHint 			:= .F.
oNqtdPed:lReadOnly 			:= .F.
oNqtdPed:Align 				:= 0
oNqtdPed:lVisibleControl 	:= .T.
oNqtdPed:lWordWrap 			:= .F.
oNqtdPed:lTransparent 		:= .F.

@ 005,003 SAY "Pallet: " OF oPL PIXEL FONT oBold
@ 015,003 MSGET oPallet VAR cPalletTel Picture "@!" Size 25,10  OF oPL PIXEL Valid fVldPallet(cPalletTel) When lLibEdtPt

@ 005,035 SAY "Caixa: " OF oPL PIXEL FONT oBold
@ 015,035 MSGET oCaixa VAR cCaixa Picture "@!" Size 25,10  OF oPL PIXEL Valid VldCaixa(cCaixa) When lLibEdtCX

@ 005,100 SAY "C๓d.Produto: " OF oPL PIXEL FONT oBold
@ 015,100 MSGET oProdutoAux VAR cProdutoAux Picture "@!" Size 60,10 OF oPL PIXEL F3 "SB1" Valid ValidaProduto(cProdutoAux,cNum, @cDescProAux, @cEAN14) 

@ 005,162 SAY "Desc.Produto" OF oPL PIXEL FONT oBold
@ 015,162 MSGET oDescPro VAR cDescProAux Picture "@!" Size 150,10 OF oPL PIXEL WHEN .F.

@ 005,374 SAY "Qtd.Separada" OF oPL PIXEL FONT oBold
@ 015,374 MSGET oQtdLibAux VAR nQtdLibAux Picture "@E 99,999.99" Size 60,10 OF oPL PIXEL WHEN .F.

If lDigQtd
	@ 030,255/*190*/ SAY "Qtd.Embalagem" OF oPL PIXEL FONT oBold
	@ 040,255/*190*/ MSGET oQtdEmb VAR nQtdEmb Picture "@E 99,999.99" Size 60,10 OF oPL PIXEL Valid ValidaQtdLib(@nQtdEmb,2)
Endif

@ 030,374 SAY "Peso Separado" OF oPL PIXEL FONT oBold
@ 040,374 MSGET oPesLibAux VAR nPesLibAux Picture "@E 99,999.99" Size 60,10 OF oPL PIXEL WHEN .F.

/*@ 005,420 SAY "Historico: " OF oPL PIXEL FONT oBold
oViewBip := tMultiget():new( 017, 410, {|u|if(Pcount()>0,_cViewBip:=u,_cViewBip)} , oPL, (aPosObj[3,4]-410), aPosObj[3,3]-20, oBold , , , , , .T.,,,,,,.T. )*/

oBrow := MsSelect():New("SZL","ZL_OK","",aCampos,.F.,@cMarca,{60,5,aPosObj[3,3]-20,950},,,,,aCor_ZL) // NO LUGAR DE 950 DE LARGURA O ORIGINAL ERA 400, FIZ ISSO PARA OCUPAR O ESPAวO DO CAMPO HISTำRICO ACIMA COMENTADO.

//Bot๕es do cabe็alho
@ 35,003 			  BUTTON "Nova Caixa"  		SIZE 55,15 OF oPL Pixel Action fNovaCX(cCaixa)
@ 35,060 			  BUTTON "Edita Caixa"  	SIZE 55,15 OF oPL Pixel Action fLibCaixa(.T.)
@ 35,117 			  BUTTON "Edita Pallet"  	SIZE 55,15 OF oPL Pixel Action fLbPallet(.T.)
@ 35,174 			  BUTTON "Reabrir Pallet"  	SIZE 55,15 OF oPL Pixel Action fReaPallet()

//Bot๕es do rodap้
@ aPosObj[3,3]-15,100 BUTTON "Finaliza Caixa"	SIZE 55,15 OF oPL Pixel Action fFinalCX()
@ aPosObj[3,3]-15,160 BUTTON "Deletar"			SIZE 55,15 OF oPL Pixel Action DeletarPL()
@ aPosObj[3,3]-15,220 BUTTON "Confirmar"		SIZE 55,15 OF oPL Pixel Action (CarregaPL(),Close(oPL))
@ aPosObj[3,3]-15,280 BUTTON "Etiqueta"			SIZE 55,15 OF oPL Pixel Action EtiquetaPL()
@ aPosObj[3,3]-15,340 BUTTON "Fechar"			SIZE 55,15 OF oPL Pixel Action (ValidaNumPed(cNum,cSeq,2)/*CarregaPL()*/,Close(oPL))

msgCliEspe(cNum)

ACTIVATE DIALOG oPL CENTERED ON INIT (oBrow:oBrowse:GoTop(),oBrow:oBrowse:Refresh(),oProdutoAux:SetFocus())

Set Key VK_F4 TO

dbSelectArea("SZL")
Set Filter To

Return

/*/{Protheus.doc} msgCliEspe
	(Fun็ใo que mostra a mensagem de )
	@type  Static Function
	@author user Willian Wamser
	@since 07/08/2024
	@version 1.0.0
	@param cPedido, String, C๓digo do pedido a ser pesquisado
/*/
Static Function msgCliEspe(cPedido)
	
	DbSelectArea("SC5")
	DbSetOrder(1)
	DbSeek(xFilial("SC5")+AllTrim(cPedido))
	
	U_cliEsEmb(SC5->C5_CLIENTE,SC5->C5_LOJACLI)

Return 

Static Function fDesmarSZL()

    dbSelectArea( "SZL" )
	//DbSetOrder(1)
	DbSeek(xFilial("SZL"+cNum))
    dbGotop()

    While SZL->(!EoF() .AND. SZL->ZL_PEDIDO = cNum)
	 	if SZL->(Marked("ZL_OK"))
        	
			RecLock( "SZL", .F. )
            	SZL->ZL_OK:= ""
            msUnLock()
          	
          	dbSelectArea( "SZL" )
          	
		EndIf
		SZL->(dbSkip())
    EndDo
	dbGotop()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณWillian Wamser      บ Data ณ  02/03/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo utilizada no evento OnClick do botใo Reabrir Pallet.บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fReaPallet()
	
	fJRbPallet()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VEDX121    บAutor  ณWillian Wamser    บ Data ณ  02/03/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณJanela de reabrir pallet.									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fJRbPallet()
	**************************
	Local cPallet:= Space(10)

	oMainWnd:ReadClientCoords()
	oJanela:= msDialog():New(0,0,057,365,"Reabrir Pallet",,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oPallet := TGet():New(04,5,bSetGet(cPallet),oJanela,105,14,,,,,,,,.T.,,,{||.T.},,,,.F.,,,,,,,,,,'Pallet',1)
	oBtnReabri := TButton():New(10,118,"&Reabrir",oJanela,{||fBtnReabri(cPallet) },30,16 ,,,,.T.)
	oCancelar := TButton():New(10,150,"&Cancelar",oJanela,{|| oJanela:End()},30,16 ,,,,.T.)

	Activate msDialog oJanela Centered
	
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VEDX121    บAutor  ณWillian Wamser    บ Data ณ  02/03/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo do evento OnClick do componente oBtnReabri.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnReabri(cPallet)

	If(Empty(cPallet) .or. cPallet=='')
		Aviso("Reabrir Pallet","Por favor, preencha o campo pallet.",{"Ok"})	
		oPallet:SetFocus()
	ElseIf(!fVRbPallet(cPallet))
		oPallet:SetFocus()
	Else
		fAbrPallet(AllTrim(cPallet))
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  02/03/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se pallet informado existe para pedido informado. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVRbPallet(cPallet)
********************************

	Local cQuery:=""
	Local lRet		:=.T.
	Local aAutoriza
	Default cCaixa:=""
	
	cQuery+=" SELECT "
	cQuery+="     Z06_PALLET,Z06_PALENC "
	cQuery+=" FROM "+RetSqlName("Z06")+" Z06 "
	cQuery+=" WHERE  "
	cQuery+=" 	Z06.Z06_FILIAL='"+xFilial("Z06")+"' "
	cQuery+=" 	AND Z06.D_E_L_E_T_ <> '*' "
	cQuery+=" 	AND Z06.Z06_PEDIDO='"+cNum+"' "
	cQuery+=" 	AND Z06.Z06_PALLET='"+cPallet+"' "
	cQuery+=" 	AND Z06.Z06_NF = '' " 
	cQuery+=" GROUP BY Z06.Z06_PALLET,Z06_PALENC "
	
	If Select("QRYZ0603") <> 0
		QRYZ0603->(dbCloseArea())
	Endif
	
	TCQUERY cQuery NEW ALIAS "QRYZ0603"
	
	If QRYZ0603->(!Eof())
		If(QRYZ0603->Z06_PALENC='S')
			Aviso("Inconsistencia","O pallet informado jแ foi encerrado. Insira a senha do supervisor para proceder com a reabertura do pallet.",{"Ok"})
			aAutoriza:=fGetSetUser()
			lRet:=aAutoriza[1]
		EndIf
	Else
		Aviso("Inconsistencia","Verifique o pallet desejado, o mesmo nใo existe neste pedido.",{"Ok"})
		lRet:=.F.
	Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor Willian Wamser           บ Data ณ  02/03/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criada para reabrir o pallet jแ finalizado.		  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAbrPallet(nPallet)

	Local cUpdate:=""
	Local nStatusDel:=0
	
	If(Aviso("Confirma็ใo","Voc๊ deseja reabrir o pallet "+nPallet+"?",{"Sim","Nao"})==1)
	
		DBSelectArea("SC5")
		DbsetOrder(1)
		dbseek(xFilial("SC5")+cNum)

		cUpdate+=" UPDATE "
		cUpdate+=" "+RetSqlName("Z06")+" "
		cUpdate+=" SET "
		cUpdate+=" 	Z06_PALENC='N' "
		cUpdate+=" WHERE "
		cUpdate+="  Z06_FILIAL='"+xFilial("SC6")+"' "
		//cUpdate+="  AND Z06_PEDIDO='"+cNum+"' "
		cUpdate+="  AND Z06_AGREG='"+cAgreg+"' "
		cUpdate+="  AND Z06_PALLET='"+nPallet+"' "
		cUpdate+="  AND D_E_L_E_T_ <> '*' "
		cUpdate+="  AND Z06_PEDIDO IN ( "
		cUpdate+="  	SELECT "
		cUpdate+="  	 C5_NUM "
		cUpdate+="  	FROM "
		cUpdate+="  	 "+RetSqlName("SC5")+" "
		cUpdate+="  	WHERE "
		cUpdate+="  	 C5_INVOICE='"+SC5->C5_INVOICE+"' AND D_E_L_E_T_<>'*' AND C5_FILIAL='"+xFilial("SC5")+"') " 
		
		nStatusDel := TCSqlExec(cUpdate)

		If (nStatusDel < 0)
			
			FWLogMsg("INFO", /*cTransactionId*/, "VEDX121", /*cCategory*/, /*cStep*/, /*cMsgId*/, "fAbrPallet(): " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
			//conout("fAbrPallet(): " + TCSQLError())
			
			FWLogMsg("INFO", /*cTransactionId*/, "VEDX121", /*cCategory*/, /*cStep*/, /*cMsgId*/, "cUpdate= "+cUpdate, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
			//conout("cUpdate= "+cUpdate)
		
		Else
			Aviso("Reabrir Pallet","O Pallet "+nPallet+" foi reaberto.",{"Ok"})
			oJanela:End()
		Endif
	Else
		Aviso("Reabrir Pallet","Opera็ใo abortada.",{"Ok"})
	EndIf

Return

//*************************** EXIBE JANELA PARA SEPARACAO DE PEDIDOS ************************************************************

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  06/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function DeletarPL()
***************************
Local lAutoriza:=.F.
Local aAutoriza:={}

If Aviso("Confirma็ใo","Tem certeza que deseja apagar os itens marcados?",{"Sim","Nao"})==1
	SZL->(DBGotop())  /// Neste momento a tabela SZL estแ filtrada apenas com  o pedido que estแ sendo separado na tela
	While SZL->(!Eof())
		If SZL->ZL_OK==cMarca /// Marcado para dele็ใo
			Z06->(dbSeek(xFilial('Z06')+SZL->ZL_PEDIDO+SZL->ZL_PRODUTO+SZL->ZL_CAIXA))
			//If Empty(Z06->Z06_PRODCX)
				Begin Transaction 
					While Z06->(!eof()) .and. Z06->Z06_FILIAL == xFilial('Z06') .and. Z06->Z06_PEDIDO == SZL->ZL_PEDIDO .and.;
						Z06->Z06_PRODUT == SZL->ZL_PRODUTO .and. Z06->Z06_CAIXA == SZL->ZL_CAIXA
						If !Empty(Z06->Z06_PRODCX) //Z06->Z06_PRODCX<> nil .and. Z06->Z06_PRODCX<>''
							If !lAutoriza 
	        					U_fMsgBlq3("Caixa Fechada","A caixa "+Z06->Z06_CAIXA+" jแ estแ fechada e nใo pode ser excluida!","Verifique com o SUPERVISOR!")
								aAutoriza:=fGetSetUser()
								lAutoriza:=aAutoriza[1]
                                If !lAutoriza
								   	DisarmTransaction()
		        					U_fMsgBlq3("Caixa Fechada","A caixa "+Z06->Z06_CAIXA+" jแ estแ fechada e nใo pode ser excluida!","SENHA DO SUPERVISOR INVALIDA!")
									dbSelectArea("SZL")
									dbSetOrder(3)
	 								cMuda:=" ZL_FILIAL=='"+xFilial("SZL")+"' .and. ZL_PEDIDO == '"+cNum+"' .AND. ZL_SEQ=='"+cSeq+"'"
									//cMuda:=" ZL_FILIAL=='"+xFilial("SZL")+"' .and. ZL_PEDIDO == '"+cNum+"' "///.AND. POSICIONE('SC9',13,xFilial('SC9')+ZL_PRODUTO+ZL_PEDIDO+'"+cSeq+"','C9_VEDSEQ')=='"+cSeq+"'"
									Set Filter To &cMuda
									dbGotop()
									Return
							   	Endif
						   	Endif
						Endif
						
							Z06->(recLock('Z06', .F.))
							If lAutoriza
						   		Z06->Z06_LOG:="EXC.CAIXA - USR "+aAutoriza[2]
							Endif
							Z06->(dbDelete())
							Z06->(msUnlock('Z06'))
							Z06->(dbSkip())
						
					EndDo
					
						dbSelectArea("SZL")
						RecLock("SZL",.F.)
						szl->(dbDelete())
						SZL->(MsUnlock())
					
	            End Transaction 

			cCaixa:=fGetMaxCx(2)

		Endif
		SZL->(DBSKip())
	End
	dbSelectArea("SZL")
	dbSetOrder(3)
	cMuda:=" ZL_FILIAL=='"+xFilial("SZL")+"' .and. ZL_PEDIDO == '"+cNum+"' .AND. ZL_SEQ='"+cSeq+"'"
	///cMuda:=" ZL_FILIAL=='"+xFilial("SZL")+"' .and. ZL_PEDIDO == '"+cNum+"' .AND. POSICIONE('SC9',12,xFilial('SC9')+ZL_PRODUTO+ZL_PEDIDO,'C9_VEDSEQ')=='"+cSeq+"'"
	///cMuda:=" ZL_FILIAL=='"+xFilial("SZL")+"' .and. ZL_PEDIDO == '"+cNum+"' "///.AND. POSICIONE('SC9',13,xFilial('SC9')+ZL_PRODUTO+ZL_PEDIDO+'"+cSeq+"','C9_VEDSEQ')=='"+cSeq+"'"
	//cMuda:="ZL_PEDIDO == '"+cNum+"' .AND. ZL_LIB = ' '"
	Set Filter To &cMuda
	dbGotop()
	
Endif

///  CarregaPL() Retirado em 12/06/2018 teste performance
SZL->(dbSetOrder(3))
SZL->(dbGotop())
//dlgRefresh(oPL)
oBrow:oBrowse:GoTop()
oBrow:oBrowse:Refresh()
SetFocus(oBrow:oBrowse:hWnd)

oProdutoAux:SetFocus()
//oProdutoAux:SetFocus()
//dlgRefresh(oDialog121)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณWillian Wamser    บ Data ณ  23/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fcgPallet(aAutoriza)
***************************
	If Aviso("Confirma็ใo","Tem certeza que deseja alterar o pallet?",{"Sim","Nao"})==1
		SZL->(DBGotop())  /// Neste momento a tabela SZL estแ filtrada apenas com  o pedido que estแ sendo separado na tela
		While SZL->(!Eof())
			If SZL->ZL_OK==cMarca /// Marcado para Sele็ใo
				
				Z06->(dbSeek(xFilial('Z06')+SZL->ZL_PEDIDO+SZL->ZL_PRODUTO+SZL->ZL_CAIXA))
				//Aviso("Aviso","teste: "+Z06->Z06_CAIXA+" | "+str(Z06->Z06_PALLET),{"Ok"})
				
				fPalletZ06(1,str(SZL->ZL_PALLET),cAgreg,aAutoriza[2],SZL->ZL_CAIXA,SZL->ZL_PRODUTO)
					
			Endif
			SZL->(DBSKip())
		EndDo
		dbSelectArea("SZL")
		dbSetOrder(3)
		cMuda:=" ZL_FILIAL=='"+xFilial("SZL")+"' .and. ZL_PEDIDO == '"+cNum+"' .AND. ZL_SEQ='"+cSeq+"'"
		
		Set Filter To &cMuda
		dbGotop()
	Else
		Aviso("Confirma็ใo","Opera็ใo abortada.",{"Ok"})
	Endif

	///  CarregaPL() Retirado em 12/06/2018 teste performance
	SZL->(dbSetOrder(3))
	SZL->(dbGotop())
	//dlgRefresh(oPL)
	oBrow:oBrowse:GoTop()
	oBrow:oBrowse:Refresh()
	SetFocus(oBrow:oBrowse:hWnd)

	//oProdutoAux:SetFocus()
	//dlgRefresh(oDialog121)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  08/03/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CarregaPL()
Local i
local j:=1
//zerando valor liberado para recalculo
nTotSep := 0

For i:=1 to len(aColsPED)
	aColsPED[i,1] := ''
	aColsPED[i,7] := 0
Next i
nQtLib := 0
aPrdPend := {}
For i:=1 to len(aColsPED)
	
	dbSelectArea("SZL")
	dbSetOrder(1)
	dbSeek(xFilial("SZL")+cNum+alltrim(aColsPED[i,3]))
	While SZL->(!EOF()) .And. SZL->ZL_PEDIDO == cNum .and. alltrim(aColsPED[i,3]) == Alltrim(SZL->ZL_PRODUTO)
		aColsPED[i,1] := '*'
		aColsPED[i,7] := aColsPED[i,7] + SZL->ZL_QTDLIB
		
		nQtLib += SZL->ZL_QTDLIB
		SZL->(dbSkip())
	EndDo
	
	If aColsPED[i,1] == '*'
		nTotSep ++
	EndIf

	if aColsPED[i][6] > aColsPED[i][7]
		aadd(aPrdPend, {aColsPED[i][3], aColsPED[i][6]-aColsPED[i][7]})
	endif
		
Next i

If(lCkxSepara=.F.)
	While(j<=len(aColsPED))
		If(aColsPED[j][1] == "*" .AND. (aColsPED[j][6]-aColsPED[j][7]=0))
			ADEL( aColsPED,j)
			aSize(aColsPED,len(aColsPED)-1)
			j:=0
		EndIf
	 j+=1
	EndDo
EndIf

aCols := aColsPED

dlgRefresh(oDialog121)
Return


/* realiza a impressao da etiqueta */
Static Function EtiquetaPL()

Local lAdjustToLegacy := .F.
Local lDisableSetup  := .T.
Local oPrinter
Local cLocal        := "\spool"
Local cCodINt25 	:= "34190184239878442204400130920002152710000053475"
Local cCodEAN 		:= "1234567890123"
LOCAL cPorta 		:= "LPT2:9600,n,8,1"
Local cModelo 		:= "ARGOX"
Local lTratamento 	:= .F.
local _nQuant 		:= 0
Local nEtiq 		:= 1
Local nOpca  		:= 0

dbSelectArea("SZL")
dbSetOrder(3)
cMuda:=" ZL_FILIAL=='"+xFilial("SZL")+"' .and. ZL_PEDIDO == '"+cNum+"' .AND. ZL_SEQ=='"+cSeq+"'"
///cMuda:=" ZL_FILIAL=='"+xFilial("SZL")+"' .and. ZL_PEDIDO == '"+cNum+"' .AND. POSICIONE('SC9',12,xFilial('SC9')+ZL_PRODUTO+ZL_PEDIDO,'C9_VEDSEQ')=='"+cSeq+"'"
///cMuda:=" ZL_FILIAL=='"+xFilial("SZL")+"' .and. ZL_PEDIDO == '"+cNum+"' "//// .AND. POSICIONE('SC9',13,xFilial('SC9')+ZL_PRODUTO+ZL_PEDIDO+'"+cSeq+"','C9_VEDSEQ')=='"+cSeq+"'"
Set Filter To &cMuda
dbGotop()

lImpEtq := .F.
While SZL->(!eof())
	
	if SZL->(Marked("ZL_OK"))
		lImpEtq := .T.
		exit
	endif
	
	SZL->(dbSkip())
End
SZL->(dbGotop())

if lImpEtq
	
	if lTratamento
		oPrinter := FWMSPrinter():New("etiqueta_separacao.rel",, lAdjustToLegacy,cLocal, lDisableSetup, , , , , , .F., )
		
		oFont1 := TFont():New( "Courier New", , 24, .T.)
		oFont2 := TFont():New( "Courier New", , 18, .F.)
		oFont3 := TFont():New( "Courier New", , 18, .T.)
		oFont4 := TFont():New( "Courier New", , 28, .T.)
	endif
	
	While SZL->(!eof())
		
		if SZL->(Marked("ZL_OK"))
			cCdPrd := SZL->ZL_PRODUTO
			SC5->(dbSetOrder(1))
			SC5->(dbSeek(xFilial('SC5')+cNum))
			SA7->(dbSetOrder(1))
			if SA7->(dbSeek(xFilial('SA7')+SC5->C5_CLIENTE+SC5->C5_LOJACLI+cCdPrd))
				cCdPrd := SA7->A7_PRODUTO
			endif
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(xFilial('SB1')+SZL->ZL_PRODUTO))
			cCdPrd 	:= SB1->B1_COD
			cDescP 	:= SB1->B1_DSCP1
			cDescE 	:= SB1->B1_DSCESP1
			cDescI 	:= SB1->B1_DSCIN1
			cDescA 	:= SB1->B1_APLIC
			cDescT 	:= SB1->B1_DESITA
			cCodBar := Posicione('SB1', 1, xFilial('SB1')+SZL->ZL_PRODUTO, 'B1_YCODEAN')
			cCodBar := iif(empty(cCodbar), Posicione('SB1', 1, xFilial('SB1')+SZL->ZL_PRODUTO, 'B1_CODBAR'), cCodBar)
			_nQuant := SZL->ZL_QTDLIB
			
			//Quantidade de etiquetas e altera็ใo de quantidade
			DEFINE MSDIALOG oDlg2Etq TITLE OemToAnsi("Produto: " + SZL->ZL_PRODUTO + " - " + SB1->B1_DSCP1) From 0,0 TO 200,480 OF oMainWnd PIXEL
			oTPanel1:= TPanel():New(0,0,"",oDlg2Etq,NIL,.T.,.F.,NIL,NIL,0,32,.T.,.F.)
			oTPanel1:Align:= CONTROL_ALIGN_TOP
			@ 004,006 SAY "Qtde Sugerida: "                                                     SIZE 070,007 PIXEL OF oTPanel1 PIXEL
			@ 004,106 SAY "Qtde a ser Impressa: "                                               SIZE 090,007 PIXEL OF oTPanel1 PIXEL
			@ 018,006 SAY "Qtde Etiquetas: "                                                    SIZE 070,007 PIXEL OF oTPanel1 PIXEL
			@ 003,046 MSGET SZL->ZL_QTDLIB    WHEN .F.   PICTURE PesqPict("SZL","ZL_QTDLIB")    SIZE 030,007 PIXEL OF oTPanel1 PIXEL
			@ 003,166 MSGET _nQuant           WHEN .T.   PICTURE PesqPict("SZL","ZL_QTDLIB")    SIZE 030,007 PIXEL OF oTPanel1 PIXEL
			@ 018,046 MSGET nEtiq             WHEN .T.   VALID (nEtiq>=1.and.nEtiq<=99)         SIZE 030,007 PIXEL OF oTPanel1 PIXEL
			
			@ 050,006 BMPBUTTON TYPE 01 ACTION (nOpca:=1,Close(oDlg2Etq))
			@ 050,046 BMPBUTTON TYPE 02 ACTION (nOpca:=0,Close(oDlg2Etq))
			
			ACTIVATE DIALOG oDlg2Etq CENTERED
			
			if (nOpca == 1)
				
				if lTratamento
					oPrinter:Say( 15, 19, alltrim(cCdPrd), oFont4,, CLR_BLACK)
					oPrinter:Say( 25, 19, cDescP, oFont2,, CLR_BLACK)
					oPrinter:Say( 35, 19, cDescE, oFont2,, CLR_BLACK)
					oPrinter:Say( 45, 19, cDescI, oFont2,, CLR_BLACK)
					oPrinter:Say( 55, 19, cDescA, oFont2,, CLR_BLACK)
					oPrinter:Say( 65, 19, "Qtd: "+StrZero(_nQuant,5), oFont4,, CLR_BLACK)
					oPrinter:FWMSBAR("EAN13" /*cTypeBar*/,6/*nRow*/ ,7/*nCol*/ ,cCodBar  /*cCode*/,oPrinter/*oPrint*/,/*lCheck*/,/*Color*/,/*lHorz*/, /*nWidth*/,/*nHeigth*/,/*lBanner*/,/*cFont*/,/*cMode*/,.F./*lPrint*/,/*nPFWidth*/,/*nPFHeigth*/,/*lCmtr2Pix*/)
				else
					MSCBPRINTER(cModelo,cPorta,Nil,)
					MSCBCHKSTATUS(.F.)
					MSCBBEGIN(nEtiq,1)
					//	MSCBBOX(03,02,80,50)
					MSCBSAY(03,42,cCdPrd,"N","2","2,2")
					MSCBSAY(03,35,cDescP,"N","2","2,2")
					MSCBSAY(03,30,cDescE,"N","2","1,2")
					MSCBSAY(03,25,cDescI,"N","2","1,2")
					MSCBSAY(03,20,cDescA,"N","2","1,2")
					MSCBSAY(03,12,"Qtd: " + StrZero(_nQuant,5),"N","2","1,2")
					
					//	MSCBSAYBAR(10,05,AllTrim(cCodBar),"N","E",15,.F.,.T.,,,2,1.5,.F.) // c๓digo de barras
					MSCBSAYBAR(20,05,AllTrim(CCODBAR),"N","F",8,.F.,.T.,,,1,3,.F.)
					
					/*
					MSCBSAYBAR(<nXmm>,<nYmm>,<cConteudo>,<cRotacao>,<cTypePrt>,<nAltura>, ;
					<lDigVer>,<lLinha>,<lLinBaixo>,<cSubSetIni>,<nLargura>,<nRelacao>, ;
					<lCompacta>,<lSerial>,<cIncr>,<lZerosL>)
					
					Parโmetros
					nXmm             = Posi็ใo X em Milํmetros
					nYmm             = Posi็ใo Y em Milํmetros
					cConteudo         = String a ser impressa
					cRota็ใo          = String com o tipo de Rota็ใo
					cTypePrt          = String com o Modelo de C๓digo de Barras
					Zebra:
					2 - Interleaved 2 of 5
					3 - Code 39
					8 - EAN 8
					E - EAN 13
					U - UPC A
					9 - UPC E
					C - CODE 128
					Allegro:
					D - Interleaved 2 of 5
					A - Code 39
					G - EAN 8
					F - EAN 13
					B - UPC A
					C - UPC E
					E - CODE 128
					Eltron:
					2   - Interleaved 2 of 5
					3   - Code 39
					E80 - EAN 8
					E30 - EAN 13
					UA0 - UPC A
					UE0 - UPC E
					1   - CODE 128
					
					[nAltura]        = Altura do c๓digo de Barras em Milํmetros
					*[ lDigver]      = Imprime dํgito de verifica็ใo
					[lLinha]         = Imprime a linha de c๓digo
					*[lLinBaixo]     = Imprime a linha de c๓digo acima das barras
					[cSubSetIni]     = Utilizado no code128
					[nLargura]      = Largura da barra mais fina em pontos default 3
					[nRelacao]      = Rela็ใo entre as barras finas e grossas em pontos default 2
					[lCompacta]     = Compacta o c๓digo de barra
					[lSerial]     = Serializa o c๓digo
					[cIncr]        = Incrementa quando for serial positivo ou negativo
					*[lZerosL]      = Coloca zeros a esquerda no numero serial
					
					
					*/
					MSCBEND()
					MSCBCLOSEPRINTER()
				endif
			endif
		endif
		
		if lTratamento
			oPrinter:EndPage()
			oPrinter:StartPage()
		endif
		
		SZL->(dbSkip())
	End
	SZL->(dbGotop())
	
	if lTratamento
		
		//oPrinter:FWMSBAR("INT25" /*cTypeBar*/,1/*nRow*/ ,1/*nCol*/, cCodINt25/*cCode*/,oPrinter/*oPrint*/,.T./*lCheck*/,/*Color*/,.T./*lHorz*/,0.02/*nWidth*/,0.8/*nHeigth*/,.T./*lBanner*/,"Arial"/*cFont*/,NIL/*cMode*/,.F./*lPrint*/,2/*nPFWidth*/,2/*nPFHeigth*/,.F./*lCmtr2Pix*/)
		//oPrinter:FWMSBAR("EAN13" /*cTypeBar*/,5/*nRow*/ ,1/*nCol*/ ,cCodEAN  /*cCode*/,oPrinter/*oPrint*/,/*lCheck*/,/*Color*/,/*lHorz*/, /*nWidth*/,/*nHeigth*/,/*lBanner*/,/*cFont*/,/*cMode*/,.F./*lPrint*/,/*nPFWidth*/,/*nPFHeigth*/,/*lCmtr2Pix*/)
		oPrinter:Setup()
		if oPrinter:nModalResult == PD_OK
			oPrinter:Preview()
		EndIf
	endif
endif

	oProdutoAux:SetFocus()
	fDesmarSZL()

Return
/* Fim da impressao */

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  11/26/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ValidaQtdLib(nQtdLibAux,nChamada,lCombo)
********************************************************
//Crele - 11/09/2012
//C2 Consultoria - 06/08/2013 - Qtde da embalagem
/*Crele - 15/07/2014 - Identificar tipo do codigo de barras */
Local aRetorno:={}
Default nChamada:=1
Default lCombo:=.F.

SB1->(DBSetOrder(1))
SB1->(DBSeek(xFilial("SB1")+Padr(cProdutoAux,15)))

If (!lDigQtd .or. nChamada==1 ).and.!lCombo
	
	cTpEan := 'O'   //EAN13
	if substr(cEAN14,14,1) $ "12345678"
		cTpEan		:= 'T'	//EAN14
		cCpoB5		:= substr(cEAN14,14,1)
		//cProdutoAux := substr(cProdutoAux,1,13)+space(2)
		cProdutoAux := Padr(cProdutoAux,15)
		
///		nQtdEmb := POSICIONE("SB5", 1, XFILIAL("SB5")+Substr(cProdutoAux,1,15), "B5_EAN14"+cCpoB5)
		//nQtdEmb := POSICIONE("SB5", 1, XFILIAL("SB5")+SB1->B1_COD, "B5_EAN14"+cCpoB5)
		aRetorno := U_RQdEAN14(SB1->B1_COD,cEAN14,2)
		If(aRetorno[1]) //Se EAN Vแlido
			nQtdEmb:=aRetorno[2]
		Else
			//cProdutoAux:="                "//space(16)
			cProdutoAux:=Criavar("B1_COD",.F.)
			oProdutoAux:SetFocus()
			Return .F.
		EndIf
		
	else
///		nQtdEmb := POSICIONE("SB1", 1, XFILIAL("SB1")+Substr(cProdutoAux,1,15), "B1_QE")
		nQtdEmb := SB1->B1_QE
///		_cUm := POSICIONE("SB1", 1, XFILIAL("SB1")+Substr(cProdutoAux,1,15), "B1_UM")
		_cUm := SB1->B1_UM
		nQtdEmb := iif(_cUm == 'ML' .and. empty(nQtdEmb), nQtdPedAux, nQtdEmb)
	endif
	
	If nChamada==1.and.lDigQtd
		oQtdEmb:SetFocus()
		oQtdEmb:Refresh()
		oPL:Refresh()
	Endif
	
Endif

If (lDigQtd .and. nChamada==2) .or. (!lDigQtd .and. nChamada==1)
	
	nQtdSomaPL := SomaPL()
	//nQtdSomaPL++  //acrescenta mais 1
	If !lCombo
		nQtdSomaPL += iif(empty(nQtdEmb), 1, nQtdEmb)
	Else
		nQtdSomaPL += nQtdLibAux
	Endif
	
	if !Empty(cProdutoAux)
		if (nQtdSomaPL > nQtdPedAux)
			///			Aviso("Quantidade Pedido Ultrapassada","Quantidade separada para este item maior que o pedido!",{"VOLTAR"})
			U_fMsgBlq3("Inconsistencia","Quantidade separada para este item maior que o pedido!","(Qtd.Embalagem.: "+Transf(iif(empty(nQtdEmb), 1, nQtdEmb),"@E 99,999.99")+")")
			cDescProAux := ""
			oDescPro:Refresh()
			nQtdLibAux := 0
			oQtdLibAux:Refresh()
			Return .F.
		else
			
			_time := time()
			_time := strtran(_time,":","")
			dbSelectArea("SZL");dbSetOrder(1)
			if dbSeek(xFilial("SZL")+cNum+substr(cProdutoAux,1,15)+cCaixa)
				RecLock("SZL",.F.)
				//SZL->ZL_QTDLIB  := SZL->ZL_QTDLIB + 1               
				If !lCombo
					SZL->ZL_QTDLIB  := SZL->ZL_QTDLIB + iif(empty(nQtdEmb), 1, nQtdEmb)
                Else
					SZL->ZL_QTDLIB  := SZL->ZL_QTDLIB + nQtdLibAux
                Endif
				SZL->ZL_DTITEMF := DataHoraAtu()
				SZL->ZL_ORDEMBI := strzero(99999999999999 - val(dtos(msDate())+_time),14)
				SZL->ZL_DITEMF2 := DtHoraAtu2()
				SZL->(MsUnlock())
			else
				RecLock("SZL",.T.)
				SZL->ZL_FILIAL  := xFilial("SZL")
				SZL->ZL_PEDIDO  := cNum
				SZL->ZL_PRODUTO := cProdutoAux
				SZL->ZL_QTPED   := POSICIONE("SC6", 2, XFILIAL("SC6")+Substr(cProdutoAux,1,15)+cNum, "C6_QTDVEN")
				//SZL->ZL_QTDLIB  := 1
				If !lCombo
					SZL->ZL_QTDLIB  := iif(empty(nQtdEmb), 1, nQtdEmb)
                Else
					SZL->ZL_QTDLIB  := SZL->ZL_QTDLIB + nQtdLibAux
                Endif

				SZL->ZL_DESC    := SB1->B1_DESC
				SZL->ZL_CAIXA   := cCaixa
				SZL->ZL_DTITEM  := cProdDtIni
				SZL->ZL_SEQ 	:= cSeq
				SZL->ZL_DTITEMF := DataHoraAtu()
				SZL->ZL_ORDEMBI := strzero(99999999999999 - val(dtos(msDate())+_time),14)
				SZL->ZL_DITEM2  := cPrdDtIni
				SZL->ZL_DITEMF2 := DtHoraAtu2()
				SZL->(MsUnlock())
			Endif
			
			/* Crele - 15/07/2014 - Gravar dados na nova tabela */
			Z06->(recLock('Z06', .T.))
			Z06->Z06_FILIAL  := xFilial("Z06")
			Z06->Z06_PEDIDO  := cNum
			Z06->Z06_PRODUT  := cProdutoAux
			Z06->Z06_QTPED   := SZL->ZL_QTPED
			If !lCombo
				Z06->Z06_QTLIB   := iif(empty(nQtdEmb), 1, nQtdEmb)
			Else
				Z06->Z06_QTLIB   := nQtdLibAux
			Endif	
			Z06->Z06_DESC    := SB1->B1_DESC
			Z06->Z06_CAIXA   := cCaixa
			Z06->Z06_DITEM   := cProdDtIni
			Z06->Z06_DITEMF  := DataHoraAtu()
			Z06->Z06_USERNM	 := cUserName
			Z06->Z06_EAN	 := cTpEan
			Z06->Z06_DTIT	 := cPrdDtIni
			Z06->Z06_DTITF   := DtHoraAtu2()
			Z06->Z06_AGREG	 := cAgreg
			Z06->Z06_STATUS	 := 'S' /// Separado
			Z06->Z06_PALENC	 := 'N' /// Separado
			Z06->(msUnlock('Z06'))
			
			
			/* Fim */
			///nPesLibAux	+= POSICIONE("SB1", 1, XFILIAL("SB1")+Substr(cProdutoAux,1,15), "B1_PESO")*iif(empty(nQtdEmb), 1, nQtdEmb)
			If !lCombo
				nPesLibAux	:=	fSomaPeso()[1]
				nQtdLibAux 	:= iif(empty(nQtdEmb), 1, nQtdEmb)
				oQtdLibAux:Refresh()
				oPesLibAux:Refresh()
			Endif

		endif
		
		//Atualizar historico
		if nQtBip > 50
			nQtBip := 0
			_cViewBip := ""
		endif
		nQtBip++

		If !lCombo
		
			_cxViewBip := cProdutoAux + ' - Qtd.Sep.: ' + str(iif(empty(nQtdEmb), 1, nQtdEmb), 6, 2) + chr(13) + chr(10)
			_cxViewBip += alltrim(SB1->B1_DESC) + chr(13) + chr(10) + '-----------------------------------------------------------------------------------------' + chr(13) + chr(10) + _cViewBip
			_cViewBip := _cxViewBip
			
			cProdutoAux := space(16)
			/// CarregaPL() Retirado em 12/06/2018 teste performance
			SZL->(dbSetOrder(3))
			SZL->(dbgotop())
			oBrow:oBrowse:GoTop()
			oBrow:oBrowse:Refresh()
			oProdutoAux:SetFocus()

		Endif
	else
		oBrow:oBrowse:GoTop()
		oBrow:oBrowse:Refresh()
	endif
	
Endif

//Conout("Final da valida็ใo da quantidade "+time())
FWLogMsg("INFO", /*cTransactionId*/, "VEDX121", /*cCategory*/, /*cStep*/, /*cMsgId*/, "Final da valida็ใo da quantidade "+time(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)

Return(.T.)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  08/03/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRefresh()
**************************
dlgRefresh(oDialog121)

Return(.T.)

/*/{Protheus.doc} CsPedD12
	(Fun็ใo que consulta o item de um pedido na D12 (Servi็os do WMS), para ver se jแ foi executado.)
	@type  Static Function
	@author Willian Wamser
	@since 05/10/2022
	@version 1.0.0
	@param cPedido, String, C๓digo do pedido
	@param cProduto, String, C๓digo do produto
	@return lRetorno, L๓gico, Retorna se o registro existe na D12.
/*/
Static Function CsPedD12(cPedido,cProduto)

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+=" SELECT "
	cQuery+=" 	R_E_C_N_O_ RECNO "
	cQuery+=" FROM "
	cQuery+=" "+RetSqlName("D12")
	cQuery+=" WHERE "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	D12_FILIAL='"+xFilial("D12")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D12_DOC='"+cPedido+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D12_PRODUT='"+cProduto+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D12_STATUS IN ('1','3') "

	If Select("QRYD12") > 0
		dbSelectARea("QRYD12")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYD12"

	lRetorno:=QRYD12->(!Eof())

Return lRetorno



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  11/26/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ValidaProduto(cProVal,cNumPed, cDescProAux, cEAN14)
*******************************************************************
Local cQrySA7
Local aEstrut	:={}
Local lRet
Local lRetCMB
Local lNilvel1	:=.T.
Local i
Local cBCKcProdutoAux
Local lValidaD12:=.F.

lValidaD12:=SuperGetMV("VDX121VD12",.F.,.F.)

SC6->(DBSetOrder(2)) //// Produto + NumPed
///Conout("Antes da valida็ใo do produto "+time())
//VERIFICA SE O PRODUTO EXISTE NO CADASTRO SB1

If Alltrim(cProVal)=="7899641015022" ///// Ajuste temporแrio etiquetas impressas erradas produto VS05700010001 em 13/03/2018
	cProVal:="7899641815028"
Endif

if !Empty(cProVal) .and. !(cProVal==space(16))//VALIDA O EXIT DO GET

	lTemB1  := .F.
	cSeekB1 := ''
	
	_cProVal := cProVal
	cEAN14	 := cProVal
	If(AllTrim(cProVal)<>'S4102500060441Z')
		If substr(cEAN14,14,1) $ "12345678"   //// Trata-se de um c๓digo EAN14
			cProVal := Padr(substr(_cProVal,1,13),15)
		Endif
	Endif

	SB1->(DBOrderNickName("SB1VD02"))
	
	If SB1->(DBSeek(xFilial("SB1")+Padr(cProVal,15)))
		lTemB1   := .T.
		cProVal:=SB1->B1_COD
		cProdutoAux :=Padr(SB1->B1_COD,16)
		SB1->(DbSetOrder(1))
	Else
		SB1->(DbSetOrder(1))
		If SB1->(DbSeek(xFilial("SB1")+PADR(cProVal,15)))
			lTemB1 := .T.
		Else
			/// Inicio altera็ใo 28/07/2015 para buscar c๓digo do produto do cliente na SA7 (Realizada identa็ใo total do fonte via Ctrl + Shift + I)
			
			SC5->(DBSetOrder(1))
			If SC5->(DBSeek(xFilial("SC5")+cNumPed))
				
				cQrySA7 :=" SELECT A7_PRODUTO FROM "+RetSqlName("SA7")
				cQrySA7 +=" WHERE A7_FILIAL =  '" + xFilial("SA7") + "'  AND A7_CODCLI = '" +PADR(cProVal,15)+ "'  AND A7_CLIENTE='"+SC5->C5_CLIENTE+"' AND D_E_L_E_T_ <> '*' "
				
				If Select("QRYSA7") <> 0
					QRYSA7->(dbCloseArea())
				Endif
				
				TCQUERY cQrySA7 NEW ALIAS "QRYSA7"
				
				If QRYSA7->(!Eof())
					SB1->(DBSetOrder(1))
					If SB1->(DBSeek(xFilial("SB1")+QRYSA7->A7_PRODUTO))
						cProVal:=SB1->B1_COD
						lTemB1 := .T.
					Endif
				Endif
				
				QRYSA7->(dbCloseArea())
				
			Endif
			
			/// Final da altera็ใo 28/07/2015 para buscar c๓digo do produto do cliente na SA7
			
		endif
	endif
	
	If lTemB1.and.SB1->B1_PESO=0
		U_fMsgBlq3("Peso nใo cadastrado","Produto informado nใo possui peso cadastrado!")
	Endif
	
	if !(lTemB1)
		U_fMsgBlq3("Libera็ใo de Pedidos","Produto nใo existe no Cadastro(SB1)")
		Return .F.
	Else
		If(lValidaD12 .and. U_ProCrWms(SB1->B1_COD))
			If(!CsPedD12(cNumPed,SB1->B1_COD))
				Aviso("Libera็ใo de Pedidos","O produto de c๓digo '"+AllTrim(SB1->B1_COD)+"' ainda nใo teve o apanhe de mercadoria concluํdo no WMS. Por favor, verifique com o responsแvel.",{"Ok"})
				Return .F.
			EndIf		
		EndIf		

		If Subs(SB1->B1_COD,1,5)<>"COMBO"
			// ************* Verifica se o item estแ na sequencia do pedido que estแ sendo separada
		
			If !SC6->(DBSeek(xFilial("SC6")+SB1->B1_COD+cNumPed))
				U_fMsgBlq3("Libera็ใo de Pedidos","Produto nใo encontrado para este pedido de vendas!")
				///		MsgBox("Produto nใo encontrado para este pedido de vendas!","Libera็ใo de Pedidos","INFO")
				Return .F.
			Endif
			
			//cQry := "SELECT C9_PRODUTO, C9_QTDLIB FROM "+RetSqlName("SC9")+" WHERE C9_FILIAL='"+xFilial("SC9")+"' AND C9_PEDIDO ='"+cNumPed+"' AND C9_PRODUTO='"+SB1->B1_COD+"' AND C9_VEDSEQ='"+cSeq+"' AND C9_NFISCAL=' '  AND C9_BLEST=' '  AND D_E_L_E_T_ = ' '  "
			cQry := "SELECT SUM(C9_QTDLIB) C9_QTDLIB FROM "+RetSqlName("SC9")+" WHERE C9_FILIAL='"+xFilial("SC9")+"' AND C9_PEDIDO ='"+cNumPed+"' AND C9_PRODUTO='"+SB1->B1_COD+"' AND C9_VEDSEQ='"+cSeq+"' AND C9_NFISCAL=' '  AND C9_BLEST=' '  AND D_E_L_E_T_ = ' '  "
			
			If Select("QRY") <> 0
				dbSelectArea("QRY")
				dbCloseArea()
			Endif                                     
			TCQUERY cQry NEW ALIAS "QRY"
			
			If QRY->(Eof())
				U_fMsgBlq3("Libera็ใo de Pedidos","Produto nใo encontrado nesta sequ๊ncia","de separa็ใo! Verifique o formulแrio impresso!")
				Return .F.
			Endif
	
			nQtdPedAux :=  QRY->C9_QTDLIB//// Quantidade liberada na SC9
			oNqtdPed:cCaption := Transform(nQtdPedAux,"@E 9,999.999")
	
			cDescProAux := SB1->B1_DESC
			oDescPro:Refresh()

			cProVal := _cProVal
			cProdDtIni := DataHoraAtu()
			cPrdDtIni  := DtHoraAtu2()
			cProdutoAux:= SB1->B1_COD
					
			If !ValidaQtdLib(@nQtdLibAux,1)
				Return .F.
			Endif
			
		Else
			lBckDigQtd:=lDigQtd
			lDigQtd:=.T.
			cBCKcProdutoAux:=cProdutoAux
			cRevAtu:=SB1->B1_REVATU
			cDescAux:=SB1->B1_DESC
			Private nEstru:=0
			aEstrut := Estrut(SB1->B1_COD,1,lNilvel1) /// aEstrut[i][3]=Componente   , aEstrut[i][4] Quantidade , aEstrut[i][8] Recno SG1

			lRetCMB:=.T.
			i:=1
			
			Begin Transaction 
			
			While lRetCMB .and. i<=len(aEstrut)
				SB1->(DBSeek(xFilial("SB1")+aEstrut[i][3]))
				SG1->(DBGoto(aEstrut[i][8]))
				If SG1->G1_REVFIM>=cRevAtu
				
					cProVal := _cProVal
					cProdDtIni := DataHoraAtu()
					cPrdDtIni  := DtHoraAtu2()
					cProdutoAux:= SB1->B1_COD
		
					cQry := "SELECT C9_PRODUTO, C9_QTDLIB FROM "+RetSqlName("SC9")+" WHERE C9_FILIAL='"+xFilial("SC9")+"' AND C9_PEDIDO ='"+cNumPed+"' AND C9_PRODUTO='"+SB1->B1_COD+"' AND C9_VEDSEQ='"+cSeq+"' AND C9_NFISCAL=' '  AND C9_BLEST=' '  AND D_E_L_E_T_ = ' '  "
					
					If Select("QRY") <> 0
						dbSelectArea("QRY")
						dbCloseArea()
					Endif                                     
					TCQUERY cQry NEW ALIAS "QRY"
	
					nQtdPedAux :=  QRY->C9_QTDLIB//// Quantidade liberada na SC9
					If nQtdPedAux<>0
						lRetCMB:=ValidaQtdLib(aEstrut[i][4],2,.T.)
					Else
						lRetCMB:=.F.
					Endif	
				Endif
				i++
			End
			
			If !lRetCMB  
				DisarmTransaction()
				U_fMsgBlq3("Libera็ใo de Pedidos","Problemas na baixa do produto COMBO","Verifique as quantidades do pedido de vendas!")
			Endif
				
			End Transaction

			lDigQtd:=lBckDigQtd

			If lRetCMB  

				nPesLibAux	:=	fSomaPeso()[1]
				oQtdLibAux:Refresh()
				oPesLibAux:Refresh()

				_cxViewBip := cBCKcProdutoAux + ' - Qtd.Sep.: ' + str(1, 6, 2) + chr(13) + chr(10)
				_cxViewBip += alltrim(cDescAux) + chr(13) + chr(10) + '-----------------------------------------------------------------------------------------' + chr(13) + chr(10) + _cViewBip
				_cViewBip := _cxViewBip
				
				cProdutoAux := space(16)
				/// CarregaPL() Retirado em 12/06/2018 teste performance
				oBrow:oBrowse:GoTop()
				oBrow:oBrowse:Refresh()
				oProdutoAux:SetFocus()
			
			Endif
			

		Endif
		
	Endif
	
Else
	cProdutoAux:=Criavar("B1_COD",.F.)
Endif //IF QUE VALIDA O EXIT DO GET

//Conout("Final da valida็ใo do produto "+time())
FWLogMsg("INFO", /*cTransactionId*/, "VEDX121", /*cCategory*/, /*cStep*/, /*cMsgId*/, "Final da valida็ใo do produto "+time(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)


Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  11/26/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function SomaPL()
************************
Local cQry	:=""
nSoma := 0

cQry += " SELECT SUM(Z06_QTLIB) QTDLIB FROM "+RetSqlTab("Z06")+" WHERE Z06_FILIAL='"+xFilial("Z06")+"' AND Z06_PEDIDO='"+cNum+"' AND Z06_AGREG='"+cAgreg+"' AND Z06_NF=' ' AND Z06_PRODUT='"+cProdutoAux+"' AND "+RetSqlDel("Z06")

If Select("QRYCONT") <> 0
	QRYCONT->(dbCloseArea())
Endif

TCQUERY cQry NEW ALIAS "QRYCONT"

nSoma:=QRYCONT->QTDLIB

/*
dbSelectArea("Z06")
dbSetOrder(1)
dbGotop()
While Z06->(!EOF())
If AllTrim(Z06->Z06_PRODUT) == AllTrim(cProdutoAux)
nSoma += Z06->Z06_QTLIB
EndIf
SZL->(dbSkip())
EndDo

Z06->(dbSeek(xFilial('Z06')+SZL->ZL_PEDIDO+SZL->ZL_PRODUTO,.T.))
while Z06->(!eof()) .and. Z06->Z06_FILIAL == xFilial('Z06') .and. Z06->Z06_PEDIDO == SZL->ZL_PEDIDO
If AllTrim(Z06->Z06_PRODUT) == AllTrim(cProdutoAux)
nSoma += Z06->Z06_QTLIB
EndIf
Z06->(dbSkip())
end

dbSelectArea("SZL")
dbSetOrder(1)
dbGotop()
While SZL->(!EOF())
If AllTrim(SZL->ZL_PRODUTO) == AllTrim(cProdutoAux)
nSoma += SZL->ZL_QTDLIB
EndIf
SZL->(dbSkip())
EndDo
*/


Return(nSoma)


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

Static Function ImpPAC
**********************

U_VEDR121(.F.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  11/30/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChamada externa ao relatorio de packing list                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VEDR121(lParam,aNotaI,lPorNF)
*******************************************
Local cPerg		:="VEDR121"
Local i

Default lParam 	:=	.T.
Default aNotaI:={}
Default lPorNF:=.F.

If lParam
	AjustSX1(cPerg)
	If Pergunte(cPerg,.T.)
		Private cNum :=MV_PAR01
		Private cNota:=MV_PAR02
	Else
		Return
	Endif
ElseIf !lPorNF
	Private cNota:=" "
	dlgRefresh(oDialog121)
Else
	cNum:=""
Endif

cSavCur1:="";cSavRow1:="";cSavCol1:="";cSavCor1:="";cSavScr1:="";CbTxt:=""
CbCont:="";cabec1:="";cabec2:="";cabec3:="";wnrel:=""
nOrdem:=0
tamanho:="M"  //M=132 colunas, P=80 colunas, G=220 colunas
titulo :="LIBERACAO PEDIDOS - DIFERENCAS PEDIDO X LIBERACAO"
cDesc1 :="Este relatorio emite a relacao dos produtos com diferencas em relacao ao pedidos original"
CDesc2 :=""
cDesc3 :=""
cString:="SC5"
aReturn:={ "Especial", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog:="VED121"
nLastKey:= 0

cbText   := space(10)
cbCont   := 0
//			          10		20		  30	   40   	 50		   60		 70 	   80         90        100       110       120
//           1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
cabec1	:=  "NR. PALETE    CAIXA      CำD. PRODUTO            QUANTIDADE EAN  |    NR. PALETE    CAIXA      CำD. PRODUTO         QUANTIDADE EAN"
cabec2	:= ""
wnrel    	:= "PL"+cNum

li          := 80
m_pag		:= 1

wnrel 		:= SetPrint(cString,wnrel,,titulo,cDesc1,cDesc2,cDesc3,.T.,{},.T.,Tamanho,,.T.)

If LastKey() == 27 .or. nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If LastKey() == 27 .OR. nLastKey == 27
	Return
Endif

titulo 	:= "PACKING LIST (GERAL) PEDIDO NR.: " + cNum


If lPorNF
	
	For i:=1 to len(aNotaI)
		
		RptStatus({|| ImpPACPorNF(aNotaI[i][1]) })
		
	Next i
Else
	RptStatus({|| ImpPACRel2(cNum,cNota) })
	
Endif


Set Device To Screen

If aReturn[5] == 1
	Set Printer TO
	dbCommitall()
	ourspool(wnrel)
Endif
MS_FLUSH()


Return


Static Function ImpPACPorNF(cNotaI)
************************************
Local	cQuery:=" SELECT DISTINCT Z06_PEDIDO, Z06_NF FROM "+RetSqlTab("Z06")
cQuery+=" WHERE "
cQuery+="    "+RetSqlFil("Z06")+" AND "
cQuery+="    Z06_NF='"+cNotaI+"' AND "
cQuery+="    "+RetSqlDel("Z06")+"  "

If Select("QRYZ06Z") <> 0
	dbSelectArea("QRYZ06Z")
	dbCloseArea("QRYZ06Z")
Endif

TCQUERY cQuery NEW ALIAS "QRYZ06Z"

While QRYZ06Z->(!Eof())
	ImpPACRel2(QRYZ06Z->Z06_PEDIDO,QRYZ06Z->Z06_NF,.T.)
	QRYZ06Z->(DBSkip())
End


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

Static Function ImpPACRel()
****************************
Local lin   := 8
Local cReg  := space(06)

cabec(titulo,cabec1,cabec2,nomeprog,tamanho)

dbSelectArea("SZL")
Set Filter To
dbSetOrder(2)
cCaixaAnt := ""
bCol2 := .F.
dbGotop()
dbSeek(xFilial("SZL")+cNum)
While SZL->(!EOF()) .And. SZL->ZL_PEDIDO = cNum
	
	If SZL->ZL_CAIXA <> cCaixaAnt
		If bCol2
			lin ++
		EndIf
		bCol2 := .F.
	EndIf
	
	If !bCol2
		@ lin, 015 PSAY SZL->ZL_CAIXA
		@ lin, 025 PSAY SZL->ZL_PRODUTO
		@ lin, 049 PSAY SZL->ZL_QTDLIB PICTURE "@E 999,999.99"
		@ lin, 064 PSAY "|"
	Else
		@ lin, 085 PSAY SZL->ZL_CAIXA
		@ lin, 095 PSAY SZL->ZL_PRODUTO
		@ lin, 119 PSAY SZL->ZL_QTDLIB PICTURE "@E 999,999.99"
		lin++
	EndIf
	
	bCol2 := !bCol2
	
	if lin > 72
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
		lin := 8
	endif
	cCaixaAnt := SZL->ZL_CAIXA
	SZL->(dbSkip())
EndDo

//quebrando a pแgina para impressใo das caixas
cCaixaAnt := ""
bCol2 := .F.
dbSelectArea("SZL")
dbSetOrder(2)
dbSeek(xFilial("SZL")+cNum)
While SZL->(!EOF()) .And. SZL->ZL_PEDIDO = cNum
	
	titulo 	:= "PACKING LIST CAIXA: " + SZL->ZL_CAIXA
	
	if (SZL->ZL_CAIXA <> cCaixaAnt .OR. lin > 72)
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
		lin := 8
		bCol2 := .F.
	endif
	
	If !bCol2
		@ lin, 015 PSAY SZL->ZL_CAIXA
		@ lin, 025 PSAY SZL->ZL_PRODUTO
		@ lin, 049 PSAY SZL->ZL_QTDLIB PICTURE "@E 999,999.99"
		@ lin, 064 PSAY "|"
	Else
		@ lin, 085 PSAY SZL->ZL_CAIXA
		@ lin, 095 PSAY SZL->ZL_PRODUTO
		@ lin, 119 PSAY SZL->ZL_QTDLIB PICTURE "@E 999,999.99"
		lin++
	EndIf
	
	cCaixaAnt := SZL->ZL_CAIXA
	bCol2 := !bCol2
	
	SZL->(dbSkip())
EndDo

Set Device To Screen

If aReturn[5] == 1
	Set Printer TO
	dbCommitall()
	ourspool(wnrel)
Endif
MS_FLUSH()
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

Static Function ImpPACRel2(cPedido,cNotaF,lPorNF)
*************************************************
Local lin   := 8
Local cReg  := space(06)
Local cQuery:=""
Local cCaixaAnt := ""
Local bCol2 := .F.
Local 	nTPesoB:=0
Local	nTPesoL:=0
Default lPorNF:=.F.

cQuery:=" SELECT DISTINCT Z06_AGREG FROM "+RetSqlTab("Z06")
cQuery+=" WHERE "
cQuery+="    "+RetSqlFil("Z06")+" AND "
cQuery+="    Z06_PEDIDO='"+cPedido+"' AND "
cQuery+="    Z06_NF='"+cNotaF+"' AND "
cQuery+="    "+RetSqlDel("Z06")+"  "
cQuery+=" ORDER BY  Z06_AGREG "

If Select("QRYZ06A") <> 0
	dbSelectArea("QRYZ06A")
	dbCloseArea("QRYZ06A")
Endif

TCQUERY cQuery NEW ALIAS "QRYZ06A"


While QRYZ06A->(!Eof())
	
	titulo 	:= "PACKING LIST (GERAL) PEDIDO NR.: " + cPedido +If(!Empty(QRYZ06A->Z06_AGREG)," SEQUENCIA : "+QRYZ06A->Z06_AGREG," ")
	
	cQuery:=" SELECT  Z06_CAIXA,  Z06_PRODUT, SUM(Z06_QTLIB) Z06_QTLIB, "


	cQuery+=" CASE WHEN Z06_EAN='T' THEN 'EAN14' "
  	cQuery+=" ELSE 'EAN13' "
  	cQuery+=" END Z06_EAN "

	cQuery+=" FROM "+RetSqlTab("Z06")

	cQuery+=" WHERE "
	cQuery+="    "+RetSqlFil("Z06")+" AND "
	cQuery+="    Z06_PEDIDO='"+cPedido+"' AND Z06_AGREG='"+QRYZ06A->Z06_AGREG+"' AND Z06_NF='"+cNotaF+"' AND "
	cQuery+="    "+RetSqlDel("Z06")+"  "
	cQuery+=" GROUP BY   Z06_CAIXA, Z06_PRODUT,Z06_EAN "
	cQuery+=" ORDER BY   Z06_CAIXA, Z06_PRODUT "
	
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
	
	If Select("QRYZ06") <> 0
		dbSelectArea("QRYZ06")
		dbCloseArea("QRYZ06")
	Endif
	
	TCQUERY cQuery NEW ALIAS "QRYZ06"
	
	While QRYZ06->(!EOF())
		
		If QRYZ06->Z06_CAIXA <> cCaixaAnt
			If bCol2
				lin ++
			EndIf
			bCol2 := .F.
		EndIf
		
		If !bCol2
			@ lin, 015 PSAY QRYZ06->Z06_CAIXA
			@ lin, 025 PSAY QRYZ06->Z06_PRODUT
			@ lin, 049 PSAY QRYZ06->Z06_QTLIB PICTURE "@E 999,999.99"
			@ lin, 060 PSAY QRYZ06->Z06_EAN
			@ lin, 065 PSAY "|"
		Else
			@ lin, 085 PSAY QRYZ06->Z06_CAIXA
			@ lin, 095 PSAY QRYZ06->Z06_PRODUT
			@ lin, 116 PSAY QRYZ06->Z06_QTLIB PICTURE "@E 999,999.99"
			@ lin, 127 PSAY QRYZ06->Z06_EAN 
			lin++
		EndIf
		
		bCol2 := !bCol2
		
		if lin > 72
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
			lin := 8
		endif
		cCaixaAnt := QRYZ06->Z06_CAIXA
		QRYZ06->(dbSkip())
	EndDo
	
	//quebrando a pแgina para impressใo das caixas
	cCaixaAnt := ""
	bCol2 := .F.
	
	If !lPorNF
		
		cQuery:=" SELECT  Z06_CAIXA,  SUM(Z06_QTLIB) Z06_QTLIB, AVG(Z06_PESOL) Z06_PESOL,  AVG(Z06_PESOB) Z06_PESOB FROM "+RetSqlTab("Z06")
		cQuery+=" WHERE "
		cQuery+="    "+RetSqlFil("Z06")+" AND "
		cQuery+="    Z06_PEDIDO='"+cPedido+"' AND Z06_AGREG='"+QRYZ06A->Z06_AGREG+"' AND Z06_NF='"+cNotaF+"'  AND "
		cQuery+="    "+RetSqlDel("Z06")+"  "
		cQuery+=" GROUP BY   Z06_CAIXA "
		cQuery+=" ORDER BY   Z06_CAIXA "
		
		If Select("QRYZ06") <> 0
			dbSelectArea("QRYZ06")
			dbCloseArea("QRYZ06")
		Endif
		
		TCQUERY cQuery NEW ALIAS "QRYZ06"
		
		cCaixaAnt 	:= ""
		bCol2		:=.F.
		Lin		:= 73
		//			              10		20	     30	      40   	    50		   60		 70 	   80         90        100       110       120
		//               1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		cabec1	:=  "NR. PALETE    CAIXA      QUANTIDADE    P.LIQUIDO       P.BRUTO  |     NR. PALETE    CAIXA      QUANTIDADE    P.LIQUIDO       P.BRUTO"
		cabec2	:= ""
		
		titulo 	:= "PACKING LIST - TOTAIS POR CAIXA PEDIDO " + cPedido+If(!Empty(QRYZ06A->Z06_AGREG)," SEQUENCIA : "+QRYZ06A->Z06_AGREG," ")
		nTPesoB:=0
		nTPesoL:=0
		
		While QRYZ06->(!EOF())
			
			if lin > 72
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho)
				lin := 8
			endif
			
			If !bCol2
				@ lin, 015 PSAY QRYZ06->Z06_CAIXA
				@ lin, 024 PSAY QRYZ06->Z06_QTLIB PICTURE "@E 999,999.99"
				@ lin, 038 PSAY QRYZ06->Z06_PESOL PICTURE "@E 999,999.99"
				@ lin, 052 PSAY QRYZ06->Z06_PESOB PICTURE "@E 999,999.99"
				@ lin, 064 PSAY "|"
			Else
				@ lin, 086 PSAY QRYZ06->Z06_CAIXA
				@ lin, 095 PSAY QRYZ06->Z06_QTLIB PICTURE "@E 999,999.99"
				@ lin, 108 PSAY QRYZ06->Z06_PESOL PICTURE "@E 999,999.99"
				@ lin, 122 PSAY QRYZ06->Z06_PESOB PICTURE "@E 999,999.99"
				lin++
			EndIf
			
			bCol2 := !bCol2
			nTPesoB+=QRYZ06->Z06_PESOB
			nTPesoL+=QRYZ06->Z06_PESOL
			
			QRYZ06->(dbSkip())
		End
		
	Endif
	
	QRYZ06A->(dbSkip())
	
End

If !lPorNF
	If nTPesoB+nTPesoL<>0
		
		lin+=3
		@ lin, 001 PSAY "PESO LIQUIDO TOTAL"
		@ lin, 030 PSAY nTPesoL PICTURE "@E 999,999.99"
		lin++
		@ lin, 001 PSAY "PESO BRUTO TOTAL"
		@ lin, 030 PSAY nTPesoB PICTURE "@E 999,999.99"
		
	Endif
Endif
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

Static Function DataHoraAtu()
//** OBTENDO DATA E HORA ATUAL
cQr := "SELECT CONVERT(VARCHAR, GETDATE(), 109) AS DATAHORA"
If Select("QRY") <> 0
	dbSelectArea("QRY")
	dbCloseArea("QRY")
Endif

TCQUERY cQr NEW ALIAS "QRY"

cDataHora := QRY->DATAHORA
//*************************************************
Return cDataHora

Static Function DtHoraAtu2()
//** OBTENDO DATA E HORA ATUAL
cQr := "SELECT CONVERT(VARCHAR, GETDATE(), 121) AS DATAHORA"
If Select("QRY") <> 0
	dbSelectArea("QRY")
	dbCloseArea("QRY")
Endif

TCQUERY cQr NEW ALIAS "QRY"

cDataHora := QRY->DATAHORA
//*************************************************
Return cDataHora


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  05/05/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ImpETQ(_numped)
*******************************

u_VED50D(_numped)

return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  11/30/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Legenda MSSelect                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
/* C2 Consultoria - 06/08/2013 - Validacao por produto e nao por caixa */
User Function C2VLDEXP()
***********************
LOCAL lRET 	:= .F.
Local aSave	:=SaveArea1({"SC6","SC9"})
Local cQry	:=""

cQry += " SELECT SUM(Z06_QTLIB) QTDLIB FROM "+RetSqlTab("Z06")+" WHERE Z06_FILIAL='"+xFilial("Z06")+"' AND Z06_PEDIDO='"+SZL->ZL_PEDIDO+"' AND Z06_PRODUT='"+SZL->ZL_PRODUTO+"' AND Z06_NF=' ' AND "+RetSqlDel("Z06")

If Select("QRYCONT") <> 0
	QRYCONT->(dbCloseArea())
Endif

TCQUERY cQry NEW ALIAS "QRYCONT"

cQry := " SELECT SUM(C9_QTDLIB) QTDLIB FROM "+RetSqlTab("SC9")+" WHERE C9_FILIAL='"+xFilial("SC9")+"' AND C9_PEDIDO='"+SZL->ZL_PEDIDO+"' AND C9_PRODUTO='"+SZL->ZL_PRODUTO+"' "
cQry += " 				AND C9_VDLIBES<>'S' AND C9_BLEST=' ' AND C9_NFISCAL=' ' AND "+RetSqlDel("SC9")


If Select("QRYCONT2") <> 0
	QRYCONT2->(dbCloseArea())
Endif

TCQUERY cQry NEW ALIAS "QRYCONT2"

SC6->(DBSetOrder(2))
SC6->(DBSeek(xFilial("SC6")+SZL->ZL_PRODUTO+SZL->ZL_PEDIDO))

If  QRYCONT->QTDLIB==QRYCONT2->QTDLIB
	lRet := .T.
Endif


Return  lRet

/*

nRECNO := SZL->(RECNO())
_Ped   := SZL->ZL_PEDIDO
_Prod  := SZL->ZL_PRODUTO
nLib := 0
nPed := SZL->ZL_QTPED

dbSelectArea("SZL")
dbSetOrder(1)
dbSeek(xFilial("SZL")+_Ped+_Prod)
While SZL->(!EOF()) .And. SZL->ZL_PEDIDO == _Ped .and. _Prod == SZL->ZL_PRODUTO
nLib += SZL->ZL_QTDLIB
SZL->(dbSkip())
EndDo

IF STRZERO(nLib,14,2) == STRZERO(nPed,14,2)
lRET := .T.
ENDIF

DBSELECTAREA('SZL'); dbSetOrder(3)
DBGOTO(nRECNO)
*/



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  11/30/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function Crelegru()
************************
/*
//** OBTENDO DATA E HORA ATUAL
cQr := "SELECT CONVERT(DATETIME, GETDATE(), 109) AS DATAHORA"
If Select("QRY") <> 0
dbSelectArea("QRY")
dbCloseArea("QRY")
Endif

TCQUERY cQr NEW ALIAS "QRY"

cDataHora := QRY->DATAHORA

dbSelectArea('Z06')
recLock('Z06', .T.)
Z06->Z06_PEDIDO  := 'CRELE'
Z06->Z06_DTIT := cDataHora
msUnlock('Z06')
*/
return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  11/17/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para retornar a quantidade jแ separada do item      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSldSepara(cProduto,cNum)
*****************************************
Local cQuery
Local nQtdeSep:=0

Default cNum:=""

cQuery	:= " SELECT ISNULL(SUM(Z06_QTLIB),0) Z06_QTLIB FROM "+RetSqlTab("Z06")
cQuery  += " WHERE "
cQuery  += "  "+RetSqlFil("Z06")+ " AND "
cQuery  += "  Z06_PRODUT='"+SB1->B1_COD+"' AND "
cQuery  += "  Z06_STATUS='S' AND "   /// Separado
If !Empty(cNum)
	cQuery  += "  Z06_PEDIDO<>'"+cNum+"' AND "
Endif
cQuery  += "  "+RetSqlDel("Z06")

If Select("QRYZ06") <> 0
	dbSelectArea("QRYZ06")
	dbCloseArea("QRYZ06")
Endif

TCQUERY cQuery NEW ALIAS "QRYZ06"

nQtdeSep:=QRYZ06->Z06_QTLIB

dbSelectArea("QRYZ06")
dbCloseArea("QRYZ06")

Return nQtdeSep

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  11/17/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConsulta itens reservados / separados                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPopula(cOpcao)
*******************************
Local cQuery

If cOpcao=="S"
	
	cQuery	:= " SELECT Z06_PEDIDO PEDIDO,  SUM(Z06_QTLIB) QTD FROM "+RetSqlTab("Z06")
	cQuery  += " WHERE "
	cQuery  += "  "+RetSqlFil("Z06")+ " AND "
	cQuery  += "  Z06_PRODUT='"+SB1->B1_COD+"' AND "
	cQuery  += "  Z06_STATUS='S' AND "   /// Separado
	cQuery  += "  "+RetSqlDel("Z06")
	cQuery  += " GROUP BY  Z06_PEDIDO "
	cQuery  += " ORDER BY  Z06_PEDIDO "
	
	If Select("QRYZ06") <> 0
		dbSelectArea("QRYZ06")
		dbCloseArea("QRYZ06")
	Endif
	
	TCQUERY cQuery NEW ALIAS "QRYZ06"
Else
	cQuery	:= " SELECT C9_PEDIDO PEDIDO,  C9_QTDLIB QTD FROM "+RetSqlTab("SC9")
	cQuery  += " WHERE "
	cQuery  += "  "+RetSqlFil("SC9")+ " AND "
	cQuery  += "  C9_PRODUTO='"+SB1->B1_COD+"' AND "
	///	cQuery  += "  C9_BLEST=' ' AND C9_NFISCAL=' ' AND "   /// Separado
	cQuery  += "  C9_VDLIBES<>'S' AND C9_NFISCAL=' ' AND "   /// Separado
	cQuery  += "  "+RetSqlDel("SC9")
	cQuery  += " ORDER BY  C9_PEDIDO "
	
	If Select("QRYZ06") <> 0
		dbSelectArea("QRYZ06")
		dbCloseArea("QRYZ06")
	Endif
	
	TCQUERY cQuery NEW ALIAS "QRYZ06"
	
Endif

While QRYZ06->(!Eof())
	aadd(aCols2,{QRYZ06->PEDIDO, QRYZ06->QTD, .F.})
	nTotalG+=QRYZ06->QTD
	QRYZ06->(!DBSkip())
End

dbSelectArea("QRYZ06")
dbCloseArea("QRYZ06")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  11/24/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChamada F4 Consulta saldo do produto padrใo                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MT010F4()
*************************

If !Empty(SZL->ZL_PRODUTO)
	
	Set Key VK_F4 TO
	
	SB1->(DBSetOrder(1))
	SB1->(DBSeek(xFilial("SB1")+SZL->ZL_PRODUTO))
	
	MaViewSB2(SB1->B1_COD)
	
	Set Key VK_F4 TO MT010F4()
	
Endif

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  11/30/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Criacao de perguntas para relatorio de packing             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AjustSX1(cPerg)
******************************
Local aHelpPor := {}
Local aTam     := {}
Local aHelpEng := {}
Local aHelpSpa := {}

aHelpPor := {}
aAdd( aHelpPor, "Pedido de Vendas " )

PutSx1(cPerg,"01","Pedido"        ,"","","mv_ch1","C",6,0,0,"G","","SC5","","","MV_PAR01","","","","","","","","","","","","","","","","",aHelpPor,{},{})
PutSx1(cPerg,"02","Nota Fiscal"   ,"","","mv_ch2","C",6,0,0,"G","","SF2","","","MV_PAR02","","","","","","","","","","","","","","","","",aHelpPor,{},{})

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  04/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida quantidade mแxima de volumes por pedido conforme    บฑฑ
ฑฑบ          ณ  cadastro do cliente                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VldCaixa(cPCaixa)
********************************
Local cQuerySZL :=""
Local lRet		:=.T.
Local lVdBlqCX  :=SuperGetMV("VD_BLCX121",.F.,.T.)  
Local aAutoriza
Default cPCaixa:=""

While(At("0",cPCaixa)=1)

	cPCaixa:=SubStr(cPCaixa,2,Len(cPCaixa))

EndDo

cCaixa:=cPCaixa	

If lVdBlqCX
	If nNumCxMax<>0 	/// Tratativa para volumes mแximos por cliente //// 07/04/2016
		
		cQuerySZL:=" SELECT COUNT(DISTINCT Z06_CAIXA) CAIXAS "
		cQuerySZL+=" FROM "+RetSqlTab("Z06")+" WHERE Z06_FILIAL='"+xFilial("Z06")+"' AND Z06_PEDIDO='"+cNum+"' "
		If !Empty(cPCaixa)
			cQuerySZL+=" 	AND Z06_CAIXA<>'"+cPCaixa+"' "
		Endif
		cQuerySZL+=" 	AND Z06_STATUS<>'L' AND Z06_STATUS <> 'F' "
		cQuerySZL+=" 	AND Z06_AGREG='"+cAgreg+"' "
		cQuerySZL+=" 	AND "+RetSqlDel("Z06")
		
		If Select("QRYCXS") <> 0
			QRYCXS->(dbCloseArea())
		Endif
		
		TCQUERY cQuerySZL NEW ALIAS "QRYCXS"
		
		If QRYCXS->CAIXAS>=nNumCxMax
			///		Aviso("N๚mero Mแximo de Volumes","Este pedido atingiu o n๚meto mแximo de volumes e precisa ser Liberado antes de prosseguir! ",{"OK"})
			U_fMsgBlq3("Inconsistencia","Este pedido atingiu o n๚meto mแximo de volumes e precisa ser ","liberado antes de prosseguir! ")
			lRet		:=.F.
			lBlqCxMax	:=.T.
		Endif
		
	Endif
	
	//If Soma1(fGetMaxCx(1))<cPCaixa
	If((val(fGetMaxCx(1))+1)<val(cPCaixa))   //If(val(Soma1(fGetMaxCx(1)))<val(cPCaixa))
		//U_fMsgBlq3("Inconsistencia","Verifique a ๚ltima caixa separada pois a sequencia estแ ","incorreta (Sequencial correto Caixa="+Soma1(cValToChar(QRYCXS->CAIXA))+") ! ")
		U_fMsgBlq3("Inconsistencia","Verifique a ๚ltima caixa separada pois a sequencia estแ ","incorreta (Sequencial correto Caixa="+cValToChar(Val(fGetMaxCx(1))+1)+") ! ")
		lRet		:=.F.
	Endif
	
	If lRet .and. !Empty(cPCaixa)
		cQuerySZL:=" SELECT Z06_CAIXA "
		cQuerySZL+=" FROM "+RetSqlTab("Z06")+" WHERE Z06_FILIAL='"+xFilial("Z06")+"' AND Z06_PEDIDO='"+cNum+"' "
		cQuerySZL+=" 	AND Z06_CAIXA='"+cPCaixa+"' "
		cQuerySZL+=" 	AND Z06_STATUS<>'L' AND Z06_STATUS <> 'F' "
		cQuerySZL+=" 	AND Z06_PRODCX<>' '  "
		cQuerySZL+=" 	AND Z06_AGREG='"+cAgreg+"' "
		cQuerySZL+=" 	AND "+RetSqlDel("Z06")
		
		If Select("QRYCXS") <> 0
			QRYCXS->(dbCloseArea())
		Endif
		
		TCQUERY cQuerySZL NEW ALIAS "QRYCXS"
		
		If QRYCXS->(!Eof())
			U_fMsgBlq3("Inconsistencia","A caixa informada jแ foi fechada. Insira a senha do","supervisor para proceder com a reabertura da caixa ! ")
			aAutoriza:=fGetSetUser()
			lRet:=aAutoriza[1]
            If lRet
               fLogZ06(1,cPCaixa,cAgreg,aAutoriza[2])
            Endif
		//ElseIf Soma1(fGetMaxCx())<cPCaixa
		ElseIf((val(fGetMaxCx(1))+1)<val(cPCaixa))
			//U_fMsgBlq3("Inconsistencia","Verifique a ๚ltima caixa separada pois a sequencia estแ ","incorreta (Sequencial correto Caixa="+Soma1(QRYCXS->CAIXA)+") ! ")
			U_fMsgBlq3("Inconsistencia","Verifique a ๚ltima caixa separada pois a sequencia estแ ","incorreta (Sequencial correto Caixa="+cValToChar(Val(fGetMaxCx(1))+1)+") ! ")
			lRet		:=.F.
		Endif
	Endif
	
Endif

fLibCaixa(.F.)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  22/02/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida o pallet colocado no campo pallet da tela.    	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVldPallet(cPallet)
********************************

Local cQuery:=""
Local lRet		:=.T.
Local aAutoriza
Default cCaixa:=""
	
	If(!Empty(cPallet) .and. (cPallet<>''))

		cQuery+=" SELECT "
		cQuery+="     Z06_PALLET,Z06_PALENC "
		cQuery+=" FROM "+RetSqlName("Z06")+" Z06 "
		cQuery+=" WHERE  "
		cQuery+=" 	Z06.Z06_FILIAL='"+xFilial("Z06")+"' "
		cQuery+=" 	AND Z06.D_E_L_E_T_ <> '*' "
		cQuery+=" 	AND Z06.Z06_PEDIDO='"+cNum+"' "
		cQuery+=" 	AND Z06.Z06_PALLET='"+cPallet+"' "
		cQuery+=" 	AND Z06.Z06_NF = '' " 
		cQuery+=" GROUP BY Z06.Z06_PALLET,Z06_PALENC "
		
		If Select("QRYZ0602") <> 0
			QRYZ0602->(dbCloseArea())
		Endif
		
		TCQUERY cQuery NEW ALIAS "QRYZ0602"
		
		If QRYZ0602->(!Eof())
			If(QRYZ0602->Z06_PALENC='S')
				U_fMsgBlq3("Inconsistencia","O pallet informado jแ foi encerrado. Insira a senha do","supervisor para proceder com a reabertura do pallet.")
				aAutoriza:=fGetSetUser()
				lRet:=aAutoriza[1]

            	If lRet
               		fcgPallet(aAutoriza)
					cPalletTel:=Space(5)   
            	Endif
			EndIf
		Else
			U_fMsgBlq3("Inconsistencia","Verifique o pallet desejado, o mesmo nใo existe neste pedido.")
			lRet		:=.F.
		Endif
	Endif
	
//Endif

fLbPallet(.F.)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  Willian Wamser       บ Data ณ  22/02/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLog de movimenta็๕es Z06                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPalletZ06(nOpca,cPallet,cAgreg,cUser,cCaixa,cProduto)
**************************************************
	Local cQueryZ06
	Local nStatusDel:=0

	cQueryZ06:=" UPDATE "+RetSqlName("Z06")+" SET  "

	If nOpca==1  /// Reabertura de caixa
		cQueryZ06+=" Z06_LOG='ALT. PALLET - USR "+cUser+"',"
		cQueryZ06+=" Z06_PALLET = '"+cPalletTel+"' "
	Endif

	cQueryZ06+=" FROM "+RetSqlTab("Z06")+" WHERE Z06_FILIAL='"+xFilial("Z06")+"' AND Z06_PEDIDO='"+cNum+"' "
	cQueryZ06+=" 	AND Z06_CAIXA='"+cCaixa+"' "
	cQueryZ06+=" 	AND Z06_PALLET='"+cPallet+"' "
	cQueryZ06+=" 	AND Z06_STATUS<>'L' AND Z06_STATUS <> 'F' "
	cQueryZ06+=" 	AND Z06_PRODCX<>' '  "
	cQueryZ06+=" 	AND Z06_AGREG='"+cAgreg+"' "
	cQueryZ06+=" 	AND Z06_NF='' "
	cQueryZ06+=" 	AND "+RetSqlDel("Z06")


	nStatusDel := TCSqlExec(cQueryZ06)

	if (nStatusDel < 0)
		FWLogMsg("INFO", /*cTransactionId*/, "VEDX121", /*cCategory*/, /*cStep*/, /*cMsgId*/, "fPalletZ06(): " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		//conout("fPalletZ06(): " + TCSQLError())
		FWLogMsg("INFO", /*cTransactionId*/, "VEDX121", /*cCategory*/, /*cStep*/, /*cMsgId*/, "cQueryZ06= "+cQueryZ06, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		//conout("cQueryZ06= "+cQueryZ06)
	endif

	fPalletSZL(cNum,cProduto,cCaixa,cPalletTel,1,cPallet)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  04/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida se todas os pesos e tipos de caixa foram informados บฑฑ
ฑฑบ          ณ  no pedido de vendas                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VldCaixa2()
**************************
Local cQuerySZL :=""
Local lRet		:=.F.
Local cCaixas:=""


cQuerySZL:=" SELECT DISTINCT Z06_CAIXA  "
cQuerySZL+=" FROM "+RetSqlTab("Z06")+" WHERE Z06_FILIAL='"+xFilial("Z06")+"' AND Z06_PEDIDO='"+cNum+"' "
cQuerySZL+=" 	AND Z06_STATUS<>'L' AND Z06_STATUS <> 'F' "
cQuerySZL+=" 	AND Z06_AGREG='"+cAgreg+"' "
cQuerySZL+=" 	AND Z06_PRODCX=' ' "
cQuerySZL+=" 	AND "+RetSqlDel("Z06")

If Select("QRYCXS") <> 0
	QRYCXS->(dbCloseArea())
Endif

TCQUERY cQuerySZL NEW ALIAS "QRYCXS"

If QRYCXS->(!Eof)
	U_fMsgBlq3("Inconsistencia","Complemente as informa็๕es de tipo de caixa e pesos para ","as seguintes caixas: "+cCaixas+") ! ")
Endif



Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  04/12/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime etiquetas de finalizacao de caixa                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fFinalCX()
**************************
	Local cQuery
	Local nOpca:=0
	Local aPeso:=fSomaPeso(cCaixa)
	Private cProdCx:=CriaVar("B1_COD",.F.)
	Private nPallet:=Space(10)//CriaVar("ZL_PALLET",.F.)
	Private nPesoLq:=Criavar("B1_PESO",.F.)
	Private nPesoBr:=Criavar("B1_PESO",.F.)
	Private cCaixaAux:=cCaixa
	Private cCaixaAnt:=cCaixa
	Private oDlg3Etq
	Private cModTransp:=Space(40)

	Private nAltura:=Criavar("Z06_ALTURA",.F.)
	Private nLargura:=Criavar("Z06_LARGUR",.F.)  	 
	Private nComprimen:=Criavar("Z06_COMPRI",.F.)
	Private nPesoPalle:=Criavar("Z06_ALTURA",.F.)

	If(fUsaPallet(cNum))//Usa Pallet?
		nPallet:=fRetPallet()
	EndIf
	
	cModTransp:=fRtInvoice(cNum)

	If(ALLTRIM(cModTransp)=="0")
		
		cModTransp:="มEREO – A:1,40 L:1,20 x C: 0,80"
		
		nAltura:=1.40
		nLargura:=1.20
		nComprimen:=0.80
		nPesoPalle:=25

	ElseIf(ALLTRIM(cModTransp)=='1')
		
		cModTransp:="MARITIMO –A: 1,60 L: 1,20 x C: 0,80"
		
		nAltura:=1.60
		nLargura:=1.20
		nComprimen:=0.80
		nPesoPalle:=25

	ElseIf(ALLTRIM(cModTransp)=='2')

		cModTransp:="RODOVIมRIO –A: 1,70 L: 1,20 x C: 0,80"

		nAltura:=1.70
		nLargura:=1.20
		nComprimen:=0.80
		nPesoPalle:=25

	Else
		cModTransp:=""
	EndIf

	/*
	cQuery	:= " SELECT   SUM(Z06_QTLIB*B1_PESO) QTDPESO FROM "+RetSqlTab("Z06")+","+RetSqlTab("SB1")
	cQuery  += " WHERE "
	cQuery  += "  "+RetSqlFil("Z06")+ " AND "
	cQuery	+="   Z06_PEDIDO='"+cNum+"' AND Z06_AGREG=' ' AND "  /// At้ que o pedido seja finalizado o campo de agrega็ใo permanece em branco
	cQuery  += "  Z06_PRODUT=B1_COD AND "
	cQuery  += "  Z06_CAIXA='"+cCaixa+"' AND "
	cQuery  += "  "+RetSqlFil("SB1")+ " AND "
	cQuery  += "  "+RetSqlDel("Z06")+" AND "
	cQuery  += "  "+RetSqlDel("SB1")

	If Select("QRYZ06") <> 0
	dbSelectArea("QRYZ06")
	dbCloseArea("QRYZ06")
	Endif

	TCQUERY cQuery NEW ALIAS "QRYZ06"
	*/


	nPesoBr:=aPeso[1]
	nPesoLq:=If(aPeso[2]<>0,aPeso[2],aPeso[1])
	cProdCx:=aPeso[3]

	DEFINE MSDIALOG oDlg3Etq TITLE OemToAnsi("Etiqueta Caixa ") From 0,0 TO 310,360 OF oMainWnd PIXEL
	oTPanel1:= TPanel():New(0,0,"",oDlg3Etq,NIL,.T.,.F.,NIL,NIL,0,50,.T.,.F.)
	oTPanel1:Align:= CONTROL_ALIGN_ALLCLIENT

	@ 004,006 SAY "Modelo da Caixa: "       SIZE 070,007 PIXEL OF oTPanel1 PIXEL
	@ 018,006 SAY "Pallet: "      			SIZE 070,007 PIXEL OF oTPanel1 PIXEL
	@ 032,006 SAY "Peso Liquido : "         SIZE 090,007 PIXEL OF oTPanel1 PIXEL
	@ 046,006 SAY "Peso Bruto   : "         SIZE 090,007 PIXEL OF oTPanel1 PIXEL
	@ 060,006 SAY "Caixa: "         		SIZE 090,007 PIXEL OF oTPanel1 PIXEL
	@ 074,006 SAY "Mod. Transp: "       	SIZE 090,007 PIXEL OF oTPanel1 PIXEL

	@ 088,006 SAY "Altura: "       			SIZE 090,007 PIXEL OF oTPanel1 PIXEL
	@ 102,006 SAY "Largura: "       		SIZE 090,007 PIXEL OF oTPanel1 PIXEL
	@ 116,006 SAY "Comprimento: "       	SIZE 090,007 PIXEL OF oTPanel1 PIXEL
	@ 130,006 SAY "Peso Pallet: "       	SIZE 090,007 PIXEL OF oTPanel1 PIXEL

	@ 004,051 MSGET oProdCx VAR cProdCx  	  WHEN .T.   VALID fValidCX() F3 "SB1E07" PICTURE PesqPict("SB1","B1_COD")    SIZE 060,007 PIXEL OF oTPanel1 PIXEL
	@ 018,051 MSGET oPallet VAR nPallet  	  WHEN !fUsaPallet(cNum)   /*VALID fValidCX() F3 "SB1E07" PICTURE PesqPict("SB1","B1_COD") */   SIZE 060,007 PIXEL OF oTPanel1 PIXEL
	@ 032,051 MSGET oPesoLq VAR nPesoLq       WHEN .F.   VALID Positivo()  PICTURE "@E 9,999.999"   SIZE 030,007 PIXEL OF oTPanel1 PIXEL
	@ 046,051 MSGET oPesoBr VAR nPesoBr  	  WHEN .F.   VALID Positivo()  PICTURE "@E 9,999.999"   SIZE 030,007 PIXEL OF oTPanel1 PIXEL
	@ 060,051 MSGET oCaixaAux VAR cCaixaAux   WHEN .T.   VALID fRecalcCX(cCaixaAux) PICTURE "@!"   SIZE 030,007 PIXEL OF oTPanel1 PIXEL
	@ 074,051 MSGET oModTransp VAR cModTransp WHEN .F.  /* VALID fRecalcCX(cCaixaAux) PICTURE "@!"*/   SIZE 130,007 /*PIXEL OF oTPanel1 */PIXEL FONT oBold OF oTPanel1 COLOR CLR_RED PIXEL 

	@ 088,051 MSGET oAltura VAR nAltura  	  WHEN .T.   VALID Positivo()  PICTURE "@E 9,999.999"   SIZE 030,007 PIXEL OF oTPanel1 PIXEL
	@ 102,051 MSGET oLargura VAR nLargura  	  WHEN .T.   VALID Positivo()  PICTURE "@E 9,999.999"   SIZE 030,007 PIXEL OF oTPanel1 PIXEL
	@ 116,051 MSGET oComprimen VAR nComprimen WHEN .T.   VALID Positivo()  PICTURE "@E 9,999.999"   SIZE 030,007 PIXEL OF oTPanel1 PIXEL
	@ 130,051 MSGET oPesoPalle VAR nPesoPalle WHEN .T.   VALID Positivo()  PICTURE "@E 9,999.999"   SIZE 030,007 PIXEL OF oTPanel1 PIXEL

	@ 144,051 BMPBUTTON TYPE 01 ACTION (nOpca:=fTudoOK())
	@ 144,086 BMPBUTTON TYPE 02 ACTION (nOpca:=0,Close(oDlg3Etq))

	oProdCx:SetFocus()

	ACTIVATE DIALOG oDlg3Etq CENTERED

	If (nOpca == 1)
		
		cQuery	:= " UPDATE "+RetSqlName("Z06")+" SET Z06_PESOL="+Str(nPesoLq,15,4)+",Z06_PESOB="+Str(nPesoBr,15, 2)+" ,Z06_PRODCX='"+cProdCx+"', Z06_PALLET = '"+nPallet+"', Z06_ALTURA = "+Str(nAltura,15, 2)+", Z06_LARGUR = "+Str(nLargura,15, 2)+", Z06_COMPRI = "+Str(nComprimen,15, 2)+", Z06_PESPAL = "+Str(nPesoPalle,15, 2)+" "
		cQuery  += " WHERE "
		cQuery  += "  "+RetSqlFil("Z06")+ " AND "
		cQuery	+= "  Z06_PEDIDO='"+cNum+"' AND Z06_AGREG='"+cAgreg+"' AND "
		cQuery  += "  Z06_CAIXA='"+cCaixaAux+"' AND D_E_L_E_T_ <> '*' "
		
		TCSQLExec(cQuery)

		U_VED50D(cCaixaAux, nPesoBr,If(!Empty(cSeq),cSeq,nil))
		
		nPesLibAux	:=	fSomaPeso()[1]
		oPesLibAux:Refresh()
		
		//Aviso("Aviso","Produto: "+SZL->ZL_PRODUTO,{"Ok"})

		fPalletSZL(cNum,SZL->ZL_PRODUTO,cCaixaAux,nPallet,0) //salva quantidade de pallet na tabela szl
		
		If(fUsaPallet(cNum))//Usa Pallet?
			fEncPallet(nPallet)
		EndIf
	
	Endif

	///cCaixa:=Soma1(cCaixa)
	cCaixa:=fGetMaxCx(2)
	oCaixa:Refresh()
	oProdutoAux:SetFocus()

	QRYZ06->(dbCloseArea())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor Willian Wamser           บ Data ณ  25/02/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criada para verificar se o pedido usa pallet.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fUsaPallet(cPedido)

	Local cQuery:=""
	Local cRetorno:=.F.
	
	cQuery+=" SELECT "
	//cQuery+="   Z29_MODTRA "
	cQuery+="   Z29_CODIGO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("SC5")+" C5 "
	cQuery+=" 		INNER JOIN "+RetSqlName("Z29")+" Z29 ON  "
	cQuery+=" 			Z29.Z29_CODIGO = C5.C5_INVOICE AND Z29.Z29_FILIAL = '"+xFilial("Z29")+"' AND Z29.D_E_L_E_T_<>'*' "
	cQuery+=" WHERE "
	cQuery+="  	C5.D_E_L_E_T_<>'*' "
	cQuery+="  	AND "
	cQuery+="  	C5_FILIAL='"+xFilial("SC5")+"' "
	cQuery+="  	AND "
	cQuery+="  	C5_NUM='"+cPedido+"' "

	If Select("QRYZ29") <> 0
		dbSelectArea("QRYZ29")
		dbCloseArea("QRYZ29")
	Endif
	
	TCQUERY cQuery NEW ALIAS "QRYZ29"

	cRetorno:= QRYZ29->(!Eof())

	/*If(!Empty(QRYZ29->Z29_MODTRA) .and. QRYZ29->Z29_MODTRA<>"")
		cRetorno:=.T.
	EndIf*/

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor Willian Wamser           บ Data ณ  22/02/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criada para retornar o ultimo pallet do pedido e o  บฑฑ
ฑฑบDesc.     ณ Status do mesmo.  										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetPallet()

	Local cQuery:=""
	Local cRetorno:=""
	Local lAchou:=.F.
	Local nUltPallet:=0

	DBSelectArea("SC5")
	DbsetOrder(1)
	dbseek(xFilial("SC5")+cNum)
	/*cQuery+=" SELECT TOP 1"
	cQuery+="  Z06_PALLET,Z06_PALENC "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z06")+" "
	cQuery+=" WHERE  "
	cQuery+="  Z06_FILIAL='"+xFilial("Z06")+"'  "
	cQuery+="  AND Z06_PEDIDO='"+cNum+"'  "
	//cQuery+="  AND Z06_AGREG='"+cAgreg+"' "
	
	
	cQuery+="  AND Z06_NF='' " 
	cQuery+="  AND D_E_L_E_T_ <> '*' "

	cQuery+=" GROUP BY Z06_PALLET,Z06_PALENC "
	cQuery+=" ORDER BY Z06_PALLET DESC "*/

	/*cQuery+=" SELECT TOP 1 "
	cQuery+="     Z06_PALLET,Z06_PALENC "
	cQuery+=" FROM Z06010 Z06 "
	cQuery+="     INNER JOIN SC5010 C5 ON C5.C5_NUM = Z06.Z06_PEDIDO "
	cQuery+="     AND C5_FILIAL = '"+xFilial("Z06")+"' "
	cQuery+="     AND Z06.D_E_L_E_T_ <> '*' "
	cQuery+=" WHERE C5.D_E_L_E_T_ <> '*' "
	cQuery+="     AND C5.C5_INVOICE = '"+SC5->C5_INVOICE+"' "
	cQuery+="     AND Z06.Z06_NF = '' "
	cQuery+="     AND Z06.D_E_L_E_T_ <> '*' "
	cQuery+=" GROUP BY Z06.Z06_PALLET,Z06_PALENC "
	cQuery+=" 	ORDER BY Z06_PALLET DESC " */
		  	
	cQuery+=" SELECT "
	cQuery+="     Z06_PALLET,Z06_PALENC "
	cQuery+=" FROM "+RetSqlName("Z06")+" Z06 "
	cQuery+="     INNER JOIN SC5010 C5 ON C5.C5_NUM = Z06.Z06_PEDIDO "
	cQuery+="     AND C5_FILIAL = '"+xFilial("Z06")+"' "
	cQuery+="     AND Z06.D_E_L_E_T_ <> '*' "
	cQuery+=" WHERE C5.D_E_L_E_T_ <> '*' "
	cQuery+="     AND C5.C5_INVOICE = '"+SC5->C5_INVOICE+"' "
	cQuery+="     AND Z06.Z06_NF = '' "
	cQuery+="     AND Z06.D_E_L_E_T_ <> '*' "
	cQuery+="     AND Z06.Z06_PALLET>0 "
	cQuery+="     AND Z06.Z06_FILIAL = '"+xFilial("Z06")+"' "
	cQuery+=" GROUP BY Z06.Z06_PALLET,Z06_PALENC "
	cQuery+=" 	ORDER BY Z06_PALLET " 

	If Select("QRYZ06PAL") <> 0
		dbSelectArea("QRYZ06PAL")
		dbCloseArea("QRYZ06PAL")
	Endif
	
	TCQUERY cQuery NEW ALIAS "QRYZ06PAL"

	//caso consulta vazia coloco pallet 1
	If(QRYZ06PAL->(Eof()))
		cRetorno:="1"
	Else
		While(QRYZ06PAL->(!Eof()) .AND. lAchou=.F.)

			If(QRYZ06PAL->Z06_PALENC=='N' .or. QRYZ06PAL->Z06_PALENC=='' .or. Empty(QRYZ06PAL->Z06_PALENC))
				cRetorno:=AllTrim(str(QRYZ06PAL->Z06_PALLET))
				lAchou:=.T.
			EndIf
			nUltPallet:=QRYZ06PAL->Z06_PALLET
			QRYZ06PAL->(Dbskip())
	
		EndDo

		If(!lAchou)
			cRetorno:=AllTrim(str(nUltPallet+1))//AllTrim(str(QRYZ06PAL->Z06_PALLET+1))
		EndIf
	EndIf

		/*If(AllTrim(str(QRYZ06PAL->Z06_PALLET))="0")
			cRetorno:="1"
		ElseIf(QRYZ06PAL->Z06_PALLET>0 .and. (QRYZ06PAL->Z06_PALENC=='N' .or. QRYZ06PAL->Z06_PALENC=='' .or. Empty(QRYZ06PAL->Z06_PALENC)))
			cRetorno:=AllTrim(str(QRYZ06PAL->Z06_PALLET))
		ElseIf(QRYZ06PAL->Z06_PALLET>0 .and. (QRYZ06PAL->Z06_PALENC=='S'))
			cRetorno:=AllTrim(str(QRYZ06PAL->Z06_PALLET+1))
		EndIf*/

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor Willian Wamser           บ Data ณ  19/02/21บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criada para encerrar o pallet ao finalizar caixa.   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fEncPallet(nPallet)

	Local cUpdate:=""
	Local nStatusDel:=0
	
	If(Aviso("Confirma็ใo","Voc๊ deseja encerrar o pallet "+nPallet+"?",{"Sim","Nao"})==1)
	
		DBSelectArea("SC5")
		DbsetOrder(1)
		dbseek(xFilial("SC5")+cNum)

		cUpdate+=" UPDATE "
		cUpdate+=" "+RetSqlName("Z06")+" "
		cUpdate+=" SET "
		cUpdate+=" 	Z06_PALENC='S' "
		cUpdate+=" WHERE "
		cUpdate+="  Z06_FILIAL='"+xFilial("SC6")+"' "
		//cUpdate+="  AND Z06_PEDIDO='"+cNum+"' "
		cUpdate+="  AND Z06_AGREG='"+cAgreg+"' "
		cUpdate+="  AND Z06_PALLET='"+nPallet+"' "
		cUpdate+="  AND D_E_L_E_T_ <> '*' "
		cUpdate+="  AND Z06_PEDIDO IN ( "
		cUpdate+="  	SELECT "
		cUpdate+="  	 C5_NUM "
		cUpdate+="  	FROM "
		cUpdate+="  	 "+RetSqlName("SC5")+" "
		cUpdate+="  	WHERE "
		cUpdate+="  	 C5_INVOICE='"+SC5->C5_INVOICE+"' AND D_E_L_E_T_<>'*' AND C5_FILIAL='"+xFilial("SC5")+"') " 
		
		nStatusDel := TCSqlExec(cUpdate)

		If (nStatusDel < 0)
			FWLogMsg("INFO", /*cTransactionId*/, "VEDX121", /*cCategory*/, /*cStep*/, /*cMsgId*/, "fEncPallet(): " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
			FWLogMsg("INFO", /*cTransactionId*/, "VEDX121", /*cCategory*/, /*cStep*/, /*cMsgId*/, "cUpdate= "+cUpdate, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
			//conout("fEncPallet(): " + TCSQLError())
			//conout("cUpdate= "+cUpdate)
		Else
			U_VED393(nPallet)
		Endif

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  04/12/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fValidCX()
**************************
Local lRet:=.F.

SB1->(DBSetOrder(1))
If SB1->(DBSeek(xFilial("SB1")+cProdCx))
	If SB1->B1_GRUPO<>"E.22"
		///		Alert("Produto nใo pertence ao grupo de caixas!")
		U_fMsgBlq3("Inconsistencia","Produto CAIXA informado nใo pertence ao grupo de caixas!")
	Else
		nPesoBr:=nPesoLq+SB1->B1_PESO
		lRet:=.T.
	Endif
Else
	///		Alert("Produto nใo cadastrado!")
	U_fMsgBlq3("Inconsistencia","Produto CAIXA nใo cadastrado ou nใo informado!")
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  04/12/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function	fSomaPeso(cCXSoma)
**********************************
Local aPeso
Local cQuery
Default cCXSoma:=""

cQuery	:= " SELECT SUM(QTDPESO) QTDPESO, SUM(QTDPESOL) QTDPESOL FROM (
cQuery	+= " SELECT   SUM(Z06_QTLIB*B1_PESO) QTDPESO, 0 AS QTDPESOL FROM "+RetSqlTab("Z06")+","+RetSqlTab("SB1")
cQuery  += " WHERE "
cQuery  += "  "+RetSqlFil("Z06")+ " AND "
cQuery	+="   Z06_PEDIDO='"+cNum+"' AND Z06_AGREG='"+cAgreg+"' AND "  /// At้ que o pedido seja finalizado o campo de agrega็ใo permanece em branco
cQuery  += "  Z06_PRODUT=B1_COD AND "
cQuery  += "	Z06_PESOB=0 AND "
cQuery  += "	Z06_STATUS='S' AND "/// Adicionado em 19/05/16 por Fabricio para desconsiderar pedidos jแ faturados
If !Empty(cCXSoma)
	cQuery	+="   Z06_CAIXA='"+cCXSoma+"' AND "
Endif
cQuery  += "  "+RetSqlFil("SB1")+ " AND "
cQuery  += "  "+RetSqlDel("Z06")+" AND "
cQuery  += "  "+RetSqlDel("SB1")
cQuery  += "   UNION ALL "
cQuery  += "    SELECT SUM(Z06_PESOB) QTDPESO,  SUM(Z06_PESOL) QTDPESOL FROM   "
cQuery  += "     (SELECT DISTINCT Z06_CAIXA, Z06_PESOB, Z06_PESOL  "
cQuery  += " FROM "+RetSqlTab("Z06")+","+RetSqlTab("SB1")
cQuery  += " WHERE "
cQuery  += "  "+RetSqlFil("Z06")+ " AND "
cQuery	+="   Z06_PEDIDO='"+cNum+"' AND Z06_AGREG='"+cAgreg+"' AND "
cQuery  += "  Z06_PRODUT=B1_COD AND "
cQuery  += "  Z06_PESOB<>0 AND "
cQuery  += "  Z06_STATUS='S' AND "  /// Adicionado em 19/05/16 por Fabricio para desconsiderar pedidos jแ faturados
If !Empty(cCXSoma)
	cQuery	+="   Z06_CAIXA='"+cCXSoma+"' AND "
Endif
cQuery  += "  "+RetSqlFil("SB1")+ " AND "
cQuery  += "  "+RetSqlDel("Z06")+" AND "
cQuery  += "  "+RetSqlDel("SB1")
cQuery  += " ) AS TABX) AS TABX2 "

If Select("QRYZ06") <> 0
	dbSelectArea("QRYZ06")
	dbCloseArea("QRYZ06")
Endif

TCQUERY cQuery NEW ALIAS "QRYZ06"

aPeso:={ QRYZ06->QTDPESO, QRYZ06->QTDPESOL,""}

cQuery  := " SELECT DISTINCT Z06_PRODCX
cQuery  += " FROM "+RetSqlTab("Z06")
cQuery  += " WHERE "
cQuery  += "  "+RetSqlFil("Z06")+ " AND "
cQuery	+="   Z06_PEDIDO='"+cNum+"' AND Z06_AGREG='"+cAgreg+"' AND "
cQuery	+="   Z06_CAIXA='"+cCXSoma+"' AND "
cQuery  += "  Z06_STATUS='S' AND "  /// Adicionado em 19/05/16 por Fabricio para desconsiderar pedidos jแ faturados
cQuery  += "  "+RetSqlDel("Z06")

If Select("QRYZ06") <> 0
	dbSelectArea("QRYZ06")
	dbCloseArea("QRYZ06")
Endif

TCQUERY cQuery NEW ALIAS "QRYZ06"

aPeso[3]:= QRYZ06->Z06_PRODCX

Return aPeso

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  04/13/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRecalcCX(cCXSoma)
**********************************
Local lRet:=.T.
Local aPeso

If cCaixaAnt<>cCXSoma
	aPeso:=fSomaPeso(cCXSoma)
	nPesoBr:=aPeso[1]
	nPesoLq:=If(aPeso[2]<>0,aPeso[2],aPeso[1])
	cProdCx:=aPeso[3]
	
	oPesoLq:Refresh()
	oPesoBr:Refresh()
	oProdCx:Refresh()
	cCaixaAnt:=cCXSoma
Endif
Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  05/20/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca a sequencia de libera็ใo atual                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBuscaAgreg(cNum,nOpca)
***************************************
Local cMaxAgreg
Local cAuxAgreg
Local aAgreg:={}

cQuerySC9:=" SELECT DISTINCT C9_AGREG AGREG "
cQuerySC9+=" FROM "+RetSqlTab("SC9")+" WHERE C9_FILIAL='"+xFilial("SC9")+"' AND C9_PEDIDO='"+cNum+"' "
cQuerySC9+=" 	AND "+RetSqlDel("SC9")+" ORDER BY C9_AGREG "

If Select("QRYSC9") <> 0
	QRYSC9->(dbCloseArea())
Endif

TCQUERY cQuerySC9 NEW ALIAS "QRYSC9"

While QRYSC9->(!Eof())
	If !Empty(QRYSC9->AGREG)
		aadd(aAgreg,QRYSC9->AGREG)
		cAuxAgreg	:=QRYSC9->AGREG
	Endif
	QRYSC9->(DBSkip())
End

If len(aAgreg)>1
	If nOpca==2
		cAuxAgreg	:="NOVA SEQUENCIA"
	Endif
	cMaxAgreg:=Soma1(cAuxAgreg)
	aadd(aAgreg,"NOVA SEQUENCIA")
	
	oDlgAgreg := MSDialog():New(100,100,210,400,"Sele็ใo de Sequencia",,,,,CLR_BLACK,CLR_WHITE,,,.T.)
	oSay1  := TSay():New( 010,010,{||"Selecione a sequencia que deseja continuar a separa็ใo"},oDlgAgreg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE)
	TComboBox():New(023,50,bSetGet(cAuxAgreg),aAgreg,55,30,oDlgAgreg,,,,,,.T.,,,)
	TButton():New(40,50,"OK",oDlgAgreg,{|| oDlgAgreg:End() },55,10,,,,.T.,,"Confirma",,,,)
	
	Activate MSDialog oDlgAgreg Centered
	
	If cAuxAgreg<>"NOVA SEQUENCIA"
		cAgreg:=cAuxAgreg
	Else
		cAgreg:=cMaxAgreg
	Endif
	
Else
	cAgreg:="0001"
Endif

Return cAgreg


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  06/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Realiza a libera็ใo do pedido inicialmente separado e com  บฑฑ
ฑฑบ          ณ altera็ใo no faturamento                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRelibera(cNum)
*******************************
Local cQuery
Local cAuxAgreg:="0000"
Local nQtL
Local nResp
Local lRet:=.F.
Local aAgreg:={}
Local cMaxAgreg:=""
                  


cQuery:=" SELECT PRODUTO, SUM(QTDSC9) QTDSC9, SUM(QTDZ06) QTDZ06 FROM "
cQuery+="  	(SELECT C9_PRODUTO PRODUTO , SUM(C9_QTDLIB) QTDSC9, 0 AS QTDZ06 FROM "+RetSqlTab("SC9")
///cQuery+="			WHERE "+RetSqlFil("SC9")+" AND C9_PEDIDO='"+cNum+"' AND C9_BLEST<>' ' AND C9_NFISCAL=' ' AND D_E_L_E_T_<>'*'  AND C9_BLCRED=' ' "
cQuery+="			WHERE "+RetSqlFil("SC9")+" AND C9_PEDIDO='"+cNum+"' AND C9_VDLIBES<>'S' AND C9_BLEST='' AND C9_NFISCAL=' ' AND D_E_L_E_T_<>'*'  AND C9_BLCRED=' ' "
cQuery+="		GROUP BY C9_PRODUTO "
cQuery+="	UNION ALL  "
cQuery+="	SELECT Z06_PRODUT,  0 AS C9_QTDLIB, SUM(Z06_QTLIB) QTDZ06 FROM "+RetSqlTab("Z06")
cQuery+="			WHERE "+RetSqlFil("Z06")+" AND Z06_PEDIDO='"+cNum+"' AND Z06_STATUS='L' AND D_E_L_E_T_<>'*' AND Z06_NF=' ' AND "
///cQuery+="		     NOT EXISTS (SELECT C9_PRODUTO FROM "+RetSqlTab("SC9")+" WHERE "+RetSqlFil("SC9")+" AND C9_PEDIDO='"+cNum+"' AND ( C9_NFISCAL<>' ' OR C9_BLEST=' ') AND C9_AGREG=Z06_AGREG AND SC9.D_E_L_E_T_<>'*')"
cQuery+="		     NOT EXISTS (SELECT C9_PRODUTO FROM "+RetSqlTab("SC9")+" WHERE "+RetSqlFil("SC9")+" AND C9_PEDIDO='"+cNum+"' AND C9_VDLIBES='S' AND C9_NFISCAL=' ' AND C9_AGREG=Z06_AGREG AND SC9.D_E_L_E_T_<>'*')"
cQuery+="		GROUP BY Z06_PRODUT) AS TAB  "
cQuery+=" GROUP BY PRODUTO "
cQuery+=" HAVING SUM(QTDZ06) >0 AND SUM(QTDSC9) >0 "
cQuery+=" ORDER BY PRODUTO "

If Select("QRYCOMP") <> 0
	QRYCOMP->(dbCloseArea())
Endif

TCQUERY cQuery NEW ALIAS "QRYCOMP"

If QRYCOMP->(!Eof())
	
	If U_fVerDiv(cNum,cSeq)
		
		nResp:=Aviso("Itens jแ separados","Este pedido jแ possui itens separados e nใo liberados. Deseja refazer a libera็ใo do pedido ou reiniciar a separa็ใo?",{"Liberar","Reiniciar"})
		
		If nResp==2
			nResp:=Aviso("Itens jแ separados","Esta op็ใo apaga todas as separa็๕es jแ realizadas. Tem certeza que deseja excluir e reiniciar todas as separa็๕es?",{"Liberar","Reiniciar"})
		Endif
		
		If nResp==1
			
			cQuery:="	SELECT Z06_PRODUT PRODUTO,  Z06_AGREG AGREG, SUM(Z06_QTLIB) QTDZ06 FROM "+RetSqlTab("Z06")
			cQuery+="			WHERE "+RetSqlFil("Z06")+" AND Z06_PEDIDO='"+cNum+"' AND Z06_STATUS='L' AND D_E_L_E_T_<>'*' AND Z06_NF=' ' AND "
			cQuery+="		     NOT EXISTS (SELECT C9_PRODUTO FROM "+RetSqlTab("SC9")+" WHERE "+RetSqlFil("SC9")+" AND C9_PEDIDO='"+cNum+"' AND C9_VDLIBES='S' AND C9_NFISCAL=' ' AND C9_AGREG=Z06_AGREG AND SC9.D_E_L_E_T_<>'*')"
			///		cQuery+="		     NOT EXISTS (SELECT C9_PRODUTO FROM "+RetSqlTab("SC9")+" WHERE "+RetSqlFil("SC9")+" AND C9_PEDIDO='"+cNum+"' AND C9_NFISCAL<>' ' AND C9_BLCRED=' ' AND C9_AGREG=Z06_AGREG AND SC9.D_E_L_E_T_<>'*')"
			cQuery+="		GROUP BY Z06_PRODUT,  Z06_AGREG
			cQuery+="		ORDER BY Z06_AGREG,	Z06_PRODUT
			
			If Select("QRYCOMP") <> 0
				QRYCOMP->(dbCloseArea())
			Endif
			
			TCQUERY cQuery NEW ALIAS "QRYCOMP"
			
			Begin Transaction
			
			While QRYCOMP->(!Eof())
				
				cAuxAgreg:=QRYCOMP->AGREG
				aadd(aAgreg,QRYCOMP->AGREG)
				
				While 	cAuxAgreg==QRYCOMP->AGREG
					
					nQtL:=QRYCOMP->QTDZ06
					
					SC6->(DbSetOrder(2))
					SC6->(DbSeek(xFilial("SC6")+QRYCOMP->PRODUTO+cNum))
					
					SC9->(DbSetOrder(1))
					SC9->(DbSeek(xFilial("SC9")+SC6->C6_NUM+SC6->C6_ITEM))
					
					While SC9->(!EOF()) .And. SC9->C9_FILIAL = SC6->C6_FILIAL .And. SC9->C9_PEDIDO == SC6->C6_NUM .And. SC9->C9_ITEM == SC6->C6_ITEM .And. nQtL > 0
						If Empty(SC9->C9_BLCRED) .and. SC9->C9_VDLIBES<>'S'  .And. Empty(SC9->C9_NFISCAL)
							If nQtL = SC9->C9_QTDLIB
								Reclock("SC9",.F.)
								SC9->C9_VDLIBES:="S"
								SC9->(MSUnlock())
								nQtL-=SC9->C9_QTDLIB
								/*
								Else
								nSldQtd:=SC9->C9_QTDLIB - nQtL
								Begin Transaction
								nVlrCred := 0
								SC9->(A460Estorna(,,@nVlrCred))
								cC9VDLIBES:="S"
								MaLibDoFat(SC6->(RecNo()),nQtL,.T.,.T.,.F.,.F.,.F.,.F.)
								SC6->(MaLiberOk({SC9->C9_PEDIDO},.F.))
								cC9VDLIBES:="N"
								MaLibDoFat(SC6->(RecNo()),nSldQtd,.T.,.T.,.F.,.T.,.F.,.F.)
								SC6->(MaLiberOk({SC9->C9_PEDIDO},.F.))
								End Transaction
								nQtL:=0
								*/
							EndIf
						EndIf
						SC9->(dbSkip())
					End
					
					If nQtL<>0
						DisarmTransaction()
						U_fMsgBlq3("Itens com PROBLEMAS","Os seguintes itens apresentam diverg๊ncias entre separa็ใo e libera็ใo de FATURAMENTO. Verifique c/o PCP! ","Item: "+QRYCOMP->PRODUTO)
						//Return .F.
					Endif
					
					If (!Empty(cAuxAgreg) .and. nQtL=0)
						cQry:=" UPDATE "+RetSqlName("SC9")+" SET C9_AGREG = '"+cAuxAgreg+"' "
						cQry+=" WHERE C9_FILIAL = '"+xFilial("SC9")+"' AND C9_PEDIDO = '"+cNum+"' AND C9_AGREG = ' ' "
						///					cQry+=" 		AND C9_BLEST=' ' AND C9_NFISCAL=' '  AND D_E_L_E_T_<>'*'  "
						cQry+=" 		AND C9_VDLIBES='S' AND C9_NFISCAL=' '  AND D_E_L_E_T_<>'*'  "
						
						TCSQLExec(cQry)
					Endif
					QRYCOMP->(!DBSkip())
				End
				
				If(nQtL=0)
					MsgBox("Pedido Liberado com Sucesso.","Liberacao","INFO")
					lRet:=.T.
				EndIf
			End
			
			End Transaction
			
			If(nQtL<>0)
				Return .F.
			EndIf

			cMaxAgreg:=Soma1(cAuxAgreg)
			
			If cMaxAgreg<>"0001"
				aadd(aAgreg,"NOVA SEQUENCIA")
				cAuxAgreg:="NOVA SEQUENCIA"
			Endif
			
			oDlgAgreg := MSDialog():New(100,100,210,400,"Sele็ใo de Sequencia",,,,,CLR_BLACK,CLR_WHITE,,,.T.)
			oSay1  := TSay():New( 010,010,{||"Selecione a sequencia que deseja continuar a separa็ใo"},oDlgAgreg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE)
			TComboBox():New(023,50,bSetGet(cAuxAgreg),aAgreg,55,30,oDlgAgreg,,,,,,.T.,,,)
			TButton():New(40,50,"OK",oDlgAgreg,{|| oDlgAgreg:End() },55,10,,,,.T.,,"Confirma",,,,)
			
			Activate MSDialog oDlgAgreg Centered
			
			If cAuxAgreg<>"NOVA SEQUENCIA"
				cAgreg:=cAuxAgreg
			Else
				cAgreg:=cMaxAgreg
			Endif
			
		Else
			Processa({|| fDeletaZ06(cNum)}, 'Aguarde... Apagando separa็๕es...')
		End
		
	Endif
Else
	lRet:=.T.
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  06/07/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณApaga separa็๕es e para reinicio da coleta                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function fDeletaZ06(cNum)
********************************

Z06->(DBSetOrder(1))

Z06->(dbSeek(xFilial('Z06')+cNum))
While Z06->(!Eof()) .and. Z06->Z06_FILIAL == xFilial('Z06') .and. Z06->Z06_PEDIDO == cNum
	If Empty(Z06->Z06_NF)
		Reclock('Z06', .F.)
		Z06->(dbDelete())
		Z06->(MSUnlock())
	Endif
	Z06->(dbSkip())
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  06/10/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fNovaCX(cCXAtu)
*******************************
Local cNovaCX:=Soma1(cCXAtu)

If VldCaixa(cNovaCX)
	cCaixa:=cNovaCX
	oCaixa:Refresh()
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณfabricio Cargnin    บ Data ณ  09/28/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna a ๚ltima caixa separada do pedido                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGetMaxCx(nOpca)
********************************
Local cQueryZ06:=""
Local cCxAtu:=""

/*cQueryZ06:=" SELECT MAX(CAST(Z06_CAIXA AS INT)) CAIXA "
cQueryZ06+=" FROM "+RetSqlTab("Z06")+" WHERE Z06_FILIAL='"+xFilial("Z06")+"' AND Z06_PEDIDO='"+cNum+"' "
cQueryZ06+=" 	AND Z06_STATUS<>'L' AND Z06_STATUS <> 'F' "
cQueryZ06+=" 	AND Z06_AGREG='"+cAgreg+"'  "
cQueryZ06+=" 	AND "+RetSqlDel("Z06")*/

cQueryZ06:=" SELECT TOP 1 CAST(Z06_CAIXA AS INT) CAIXA "
cQueryZ06+=" FROM "+RetSqlTab("Z06")+" WHERE Z06_FILIAL='"+xFilial("Z06")+"' AND Z06_PEDIDO='"+cNum+"' "
cQueryZ06+=" 	AND (Z06_STATUS<>'L' AND Z06_STATUS <> 'F') "
cQueryZ06+=" 	AND Z06_AGREG='"+cAgreg+"'  "
cQueryZ06+=" 	AND "+RetSqlDel("Z06")
cQueryZ06+=" 	AND Z06_NF='' "
cQueryZ06+=" 	ORDER BY CAST (Z06_CAIXA AS INT) DESC "

If Select("QRYCXS") <> 0
	QRYCXS->(dbCloseArea())
Endif

TCQUERY cQueryZ06 NEW ALIAS "QRYCXS"

If Empty(QRYCXS->CAIXA)
	//cCxAtu:="00"
	cCxAtu:="1"
Else
	cCxAtu:=AllTrim(str(QRYCXS->CAIXA))
Endif

If nOpca==2
	
	cQueryZ06:=" SELECT Z06_PRODCX "
	cQueryZ06+=" FROM "+RetSqlTab("Z06")+" WHERE Z06_FILIAL='"+xFilial("Z06")+"' AND Z06_PEDIDO='"+cNum+"' "
	cQueryZ06+=" 	AND Z06_STATUS<>'L' AND Z06_STATUS <> 'F' "
	cQueryZ06+=" 	AND Z06_AGREG='"+cAgreg+"' AND Z06_CAIXA='"+ALLTRIM(STR(QRYCXS->CAIXA))+"'"
	cQueryZ06+=" 	AND "+RetSqlDel("Z06")
	
	If Select("QRYCXS") <> 0
		QRYCXS->(dbCloseArea())
	Endif
	
	TCQUERY cQueryZ06 NEW ALIAS "QRYCXS"
	
	If  !Empty(Z06_PRODCX)
		//cCxAtu:=Soma1(cCxAtu)
		cCxAtu:=AllTrim(str(VAL(cCxAtu)+1))
	Endif
	
Endif

Return cCxAtu

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  10/14/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Array  aPrdPend = [1] Produto                              บฑฑ
ฑฑบ          ณ                   [2] Qtd.Pendente                         บฑฑ
ฑฑบ          ณ Este programa foi desenvolvido inicialmente com o principioบฑฑ
ฑฑบ          ณ de que nใo existem dois produtos iguais no mesmo pedido de บฑฑ
ฑฑบ          ณ vendas.                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fGeraEmail(cNum,aPrdPend,lLiber )
*************************************************
	Local _mailAviso:=""
	Local _tot
	Local aSaveSC5:=SC5->(GetArea())
	Local aSaveSC6:=SC6->(GetArea())
	Local aSaveSB1:=SB1->(GetArea())
	Local aSaveSA4:=SA4->(GetArea())
	Local lEInd		:=.F.
	Local lOffRoad	:=.F.
	Local i
	Local aSX5Z2:={}

	If(Len(aPrdPend)>0)

		SC5->(dbSetorder(1))
		SC5->(dbSeek(xFilial('SC5')+cNum))
		SA1->(dbSetorder(1))
		SA1->(dbSeek(xFilial('SA1')+SC5->C5_CLIENTE+SC5->C5_LOJACLI))
		SE4->(DbSetOrder(1))
		SE4->(DbSeek(xFilial("SE4")+SC5->C5_CONDPAG))


		cProcess := "105002"
		cStatus  := "105002"
		oProcess := TWFProcess():New(cProcess,OemToAnsi("Pedido com Itens Pendentes de Separa็ใo"))
		oProcess:NewTask(cStatus,"\WORKFLOW\avisopedpend.htm")
		If lLiber
			oProcess:cSubject := "Pedido LIBERADO PARCIAL "+cNum
		Else
			oProcess:cSubject := "Pedido PENDENTE "+cNum
		Endif
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML
		//Topo do Pedido
		oHtml:ValByName("TOPNOTA",cNum)

		oHtml:ValByName("CLIENTE",SA1->A1_COD+"/"+SA1->A1_LOJA+" - " +SA1->A1_NOME)
		oHtml:ValByName("END",SA1->A1_END)
		oHtml:ValByName("CIDADE",SA1->A1_MUN+" / " + SA1->A1_EST)
		oHtml:ValByName("CNPJ",SA1->A1_CGC)
		oHtml:ValByName("EMISSAO",SC5->C5_EMISSAO)
		oHtml:ValByName("CONDICAO",SE4->E4_DESCRI)
		DbSelectArea("SA4");DbSetOrder(1)
		if DbSeek(xFilial("SA4")+SC5->C5_TRANSP,.T.)
			oHtml:ValByName("TRANSPORTADORA",SA4->A4_NOME)
		else
			oHtml:ValByName("TRANSPORTADORA","")
		endif

		//Preenchendo itens
		_tot := 0
		For i:= 1 To Len(aPrdPend)
			
			SC6->(DbSetOrder(2))
			SC6->(DbSeek(xFilial("SC6")+Substr(aPrdPend[i,1],1,15)+cNum))
			SB1->(dbSetOrder(1))
			SB1->(DbSeek(xFilial("SB1")+Substr(aPrdPend[i,1],1,15)))
			
			AAdd((oHtml:ValByName("IT.ITEM")) ,SC6->C6_ITEM)
			AAdd((oHtml:ValByName("IT.CODIGO" )),aPrdPend[i,1])
			AAdd((oHtml:ValByName("IT.DESCRICAO" )) ,alltrim(SB1->B1_DESC))
			AAdd((oHtml:ValByName("IT.UM" )) ,SC6->C6_UM)
			AAdd((oHtml:ValByName("IT.QTDE" )) ,TRANSFORM(aPrdPend[i,2],"@E 999,999.99"))
			AAdd((oHtml:ValByName("IT.VLRUNIT" )) ,TRANSFORM(SC6->C6_PRCVEN,"@E 999,999.99"))
			AAdd((oHtml:ValByName("IT.TOTAL" )) ,TRANSFORM(aPrdPend[i,2] * SC6->C6_PRCVEN,"@E 999,999.99"))
			AAdd((oHtml:ValByName("IT.PEDCLI" )),SC6->C6_PEDCLI)
			AAdd((oHtml:ValByName("IT.ENTREGA" )),dtoc(SC6->C6_ENTREG))
			
			_tot += (aPrdPend[i,2] * SC6->C6_PRCVEN)
			
			If SB1->B1_GRVENDA=="99-IND"
				lEInd	:=.T.
			ElseIf SZV->(DBSeek(xFilial("SZV")+SB1->B1_GRVENDA))
				If SZV->ZV_OFFROAD=="S"
					lOffRoad:=.T.
				Endif
			Endif
			
		Next

		//// Envio de e-mail para supervisores

		If lEInd  //// Caso pedido tipo Industria envia e-mail para supervisor das Industrias
			_mailAviso+="industria@vedamotors.com.br"
		Else
			If lOffRoad
				_mailAviso+="offroad@vedamotors.com.br"
			Endif
			//SX5->(DBSetOrder(1))
			//SX5->(DBSeek(xFilial("SX5")+"Z2"+SA1->A1_EST))

			aSX5Z2:=U_SX5RETRG("Z2",SA1->A1_EST,'es',xFilial("SA1"))
			
			If !Empty(aSX5Z2[4])//If !Empty(SX5->X5_DESCSPA)
				_mailAviso+=If(!Empty(_mailAviso),";","")+aSX5Z2[4]//SX5->X5_DESCSPA
			Endif
		
		Endif

		oHtml:ValByName("TOTMERCADORIA",TRANSFORM(_tot,"@E 99,999,999.99"))

		oProcess:cTo := _mailAviso
		oProcess:Start()

		U_VDGRAVLG("PVPARCIALEXP",_mailAviso,"Pedido LIBERADO PARCIAL "+cNum ,"","I")


		RestArea(aSaveSC5)
		RestArea(aSaveSC6)
		RestArea(aSaveSB1)
		RestArea(aSaveSA4)
	EndIf
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  10/14/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VEDX121E(cPedido, aItensPend,lLiber)
**************************************************

fGeraEmail(cPedido,aItensPend,lLiber )

Return

Static function fTudoOK()
*************************
Local nRet:=0

If nPesoLq<=0  //// .or. nPesoBr<=0
////If nPesoLq<=0  .or. nPesoBr<=0 /// Alterado em 02/01/18
	Alert("Peso invแlido! Verifique...")
ElseIf fValidCX()
	If fRecalcCX(cCaixaAux)
		
		If (Empty(VAL(nPallet)) .or. VAL(nPallet) < 1)
			Alert("Por favor, preencha o campo de Pallet.")
		
		ElseIf !Empty(cModTransp)
			
			If (nAltura <= 0)
				Alert("Por favor, preencha o campo de altura.")
			
			ElseIf (nLargura <= 0)
				Alert("Por favor, preencha o campo de largura.")
			
			ElseIf (nComprimen <= 0)
				Alert("Por favor, preencha o campo de comprimento.")
			
			ElseIf (nPesoPalle <= 0)
				Alert("Por favor, preencha o campo de peso do Pallet.")
			
			Else
				nRet := 1
				Close(oDlg3Etq)
			EndIf

		Else
			nRet := 1
			Close(oDlg3Etq)
		EndIf

	EndIf
EndIf



Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  08/02/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se existem itens pendentes antes da grava็ใo do    บฑฑ
ฑฑบ          ณ pedido (libera็ใo)                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fVerPend(cNum)
******************************
Local lRetSeqAtu:=.F.
Local lRetSeqExt:=.F.
Local cProdutos:=""
Local cQuerySC9:=""
Local lVerOutraS:=.F.

cQuerySC9:=" SELECT C9_PRODUTO , C9_QTDLIB, C9_VDLIBES , C9_BLEST, C9_VEDSEQ, "
cQuerySC9+=" 	ISNULL( (SELECT SUM(Z06_QTLIB) FROM "+RetSqlName("Z06")+" Z06 WHERE Z06_FILIAL=C9_FILIAL AND Z06_PEDIDO=C9_PEDIDO AND C9_PRODUTO=Z06_PRODUT AND Z06.D_E_L_E_T_<>'*'),0) AS Z06_QTLIB "
cQuerySC9+=" FROM "+RetSqlName("SC9")+" WHERE C9_FILIAL='"+xFilial("SC9")+"' AND C9_PEDIDO='"+cNum+"' AND C9_NFISCAL=' ' AND D_E_L_E_T_<>'*'   "

If Select("QRYCXS") <> 0
	QRYCXS->(dbCloseArea())
Endif

TCQUERY cQuerySC9 NEW ALIAS "QRYCXS"

If QRYCXS->(!Eof())
	
	While QRYCXS->(!Eof())
		///       	If QRYCXS->C9_VDLIBES<>"Z".or.Empty(QRYCXS->C9_BLEST)
		If  QRYCXS->C9_QTDLIB>QRYCXS->Z06_QTLIB
			If QRYCXS->C9_VEDSEQ==cSeq
				cProdutos+=Alltrim(QRYCXS->C9_PRODUTO)+","
			Else
				lVerOutraS:=.T.
			Endif
		Endif
		QRYCXS->(DBSkip())
	End
	
	If len(cProdutos)<>0    /// Pendencia de itens na sequencia atual de separa็ใo
		U_fMsgBlq3("Itens Pendentes de Separa็ใo","Existem itens com saldos pendentes p/separa็ใo."," Verifique c/o PCP! ","Itens: "+cProdutos)
	ElseIf lVerOutraS      /// Itens pendentes em outra sequencia de separa็ใo
		U_fMsgBlq3("Sequencia Separada","SEPARAวรO FINALIZADA COM SUCESSO! Aguarde a ","conclusใo da SEQUENCIA seguinte do pedido p/GRAVAR")
		lRetSeqExt:=.F.
		lRetSeqAtu:=.T.
	Else
		lRetSeqAtu:=.T.
		lRetSeqExt:=.T.
	Endif
Endif

Return {lRetSeqAtu,lRetSeqExt}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  08/02/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para verificar se existem caixas abertas antes      บฑฑ
ฑฑบ          ณ de finalizar a separa็ใo do pedido                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fVerCXAberta()
******************************
Local lRet:=.f.
Local cQuery:=" SELECT TOP 1 Z06_CAIXA FROM "+RetSqlTab("Z06")+" WHERE "+RetSqlCond("Z06")+" AND  ( Z06_AGREG='"+cAgreg+"' OR Z06_AGREG=' ') AND Z06_PEDIDO='"+cNum+"' AND ( Z06_PRODCX = ' ' OR Z06_PESOL=0 OR Z06_PESOB=0 ) AND Z06_NF=' ' "

If Select("QRYETQ") <> 0
	QRYETQ->(dbCloseArea())
Endif

TCQUERY cQuery NEW ALIAS "QRYETQ"

If 	QRYETQ->(!Eof())
	Alert("Caixa "+QRYETQ->Z06_CAIXA+" nใo finalizada pelo processo de separa็ใo! Favor finalizar a caixa antes de continuar!")
	QRYETQ->(dbCloseArea())
	Return
Else
	lRet:=.T.
Endif

QRYETQ->(dbCloseArea())

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณANJ789    บAutor  ณFabricio Cargnin    บ Data ณ  10/02/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSolicita usuแrio e senha do supervisor para liberar         บฑฑ
ฑฑบ          ณreabertura de caixa                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGetSetUser(cCodigo, cLogin)
******************************************
Local oDlgSenha
Local lRetorno    := .F.
Private bConfir   := {|| lRetorno := fValidSenha(cCodUsua, cSenUsua, @cLogin), If(lRetorno, oDlgSenha:End(), Nil)}
Private bClose    := {|| lRetorno := .F., oDlgSenha:End()}
Private cCodUsua  := Space(25)
Private cSenUsua  := Space(25)
Private oFtTahNeg := TFont():New("TAHOMA",,14,,.T.,,,,.F.,.F.)

Define msDialog oDlgSenha From 01,01 To 150,350 Title "Reabertura de Caixas" STYLE DS_MODALFRAME Status Of oMainWnd Pixel

@ 00,00 Bitmap oBmp RESNAME "LOGIN" Of oDlgSenha Size 40,80 NOBORDER When .F. Pixel

TSay():New(07,55,{|| "Usuแrio"} ,oDlgSenha,,oFtTahNeg,,,,.T.)
@ 17,55 Get cCodUsua Size 80,12 Object oGetUser

TSay():New(32,55,{|| "Senha"} ,oDlgSenha,,oFtTahNeg,,,,.T.)
@ 42,55 Get cSenUsua PASSWORD Size 80,12 Object oGetSenha
oGetUser:SetFocus()

@ 59,50 Button "&Confirmar" Size 32,10 Action Eval(bConfir) Object oConfSenha
@ 59,84 Button "&Fechar" Size 32,10 Action Eval(bClose) Object oCancSenha

Activate msDialog oDlgSenha Centered

cCodigo := cCodUsua

Return {lRetorno,cCodUsua}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณANJ789    บAutor  ณFabricio Cargnin    บ Data ณ  10/02/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida senha do usuแrio                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValidSenha(cCodigo, cSenha, cUsrLogin)
*******************************************************
Local cGrupoSup	:="000009"
Local lSenha 	:= .F.

PswOrder(2)
If PswSeek(cCodigo,.T.)
	If PswName(cSenha)
		If !u_hasGroup(cGrupoSup,.T.,cCodigo)
			Alert("Sem Acesso! Usuแrio sem permissใo de liberar reabertura de caixas!")
			oGetSenha:SetFocus()
		Else
			lSenha    := .T.
		Endif
	Else
		Alert("Senha invแlida. Favor digitar novamente.")
		oGetSenha:SetFocus()
	End
Else
	Alert("Usuแrio invแlida. Favor digitar novamente.")
	oGetSenha:SetFocus()
End

Return lSenha



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  07/31/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica separa็ใo exclusiva do pedido parametrizado        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function RunNotExc(cFilTESTE,cPedido)
********************************************

cFile := "VD121_"+cFilTESTE+cPedido+".lck"

If n7Semaforo<>0
	RunLibExc()
Endif

If File(cFile)
	n7Semaforo := FOpen(cFile,FO_DENYREAD)
Else
	n7Semaforo := FCreate(cFile)
End

If n7Semaforo > 0
	Return .F.
End

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  08/02/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Libera pedido da separa็ใo                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function RunLibExc
*************************

FClose(n7Semaforo)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณMicrosiga           บ Data ณ  08/01/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBuscaSeq(cPedido)
**********************************
Local cAuxSeq:=""
Local aASeq:={}

/// Verifica se nใo existe nenhum item do pedido sem sequencia impressa

cQueryZZ6:=" SELECT DISTINCT ZZ6_SEQ SEQ "
cQueryZZ6+=" FROM "+RetSqlTab("ZZ6")+" WHERE ZZ6_FILIAL='"+xFilial("ZZ6")+"' AND ZZ6_NUMPED='"+cPedido+"' "
cQueryZZ6+=" 	AND "+RetSqlDel("ZZ6")+" ORDER BY ZZ6_SEQ "

If Select("QRYZZ6") <> 0
	QRYZZ6->(dbCloseArea())
Endif

TCQUERY cQueryZZ6 NEW ALIAS "QRYZZ6"

While QRYZZ6->(!Eof())
	If !Empty(QRYZZ6->SEQ)
		aadd(aASeq,QRYZZ6->SEQ)
	Endif
	QRYZZ6->(DBSkip())
End

If len(aASeq)>1
	
	oDlgSeq := MSDialog():New(100,100,210,400,"Sele็ใo de Sequencia",,,,,CLR_BLACK,CLR_WHITE,,,.T.)
	oSay1  := TSay():New( 010,010,{||"Selecione a sequencia para Separa็ใo"},oDlgSeq,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE)
	TComboBox():New(023,50,bSetGet(cAuxSeq),aASeq,55,30,oDlgSeq,,,,,,.T.,,,)
	TButton():New(40,50,"OK",oDlgSeq,{|| oDlgSeq:End() },55,10,,,,.T.,,"Confirma",,,,)
	
	Activate MSDialog oDlgSeq Centered
ElseIf len(aASeq)<>0
	cAuxSeq:=aASeq[1]
Endif


Return cAuxSeq


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  08/02/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLimpa tela de separa็ใo                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fLimpaTela()
****************************

FClose(n7Semaforo)
FErase(cFile)

aCols:={}
cNum 			:= space(06)
cSeq 			:= space(06)

oPed:Refresh()
oSeq:Refresh()

dlgRefresh(oDialog121)
oDialog121:Refresh()

MSUnlockAll()

///Close(oDialog121)

SysRefresh()

///U_VEDX121L()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  10/03/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Observa็ใo expedi็ใo para pedido                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function fInfObs(cPedido,lAltera)
****************************************
Local mVDObsEx  :=" "
Local aArea		:=GetArea()
Local aSave1	:=SC5->(GetArea())
Local aSave2	:=SC6->(GetArea())

Private oDlgVDExp
Private lConfirma:=.F.

Default lAltera:=.F.

SC5->(DBSetOrder(1))

If SC5->(DBSeek(xFilial("SC5")+cPedido))
	mVDObsEx:=Alltrim(SC5->C5_VDOBSEX)
	@ 0,0 TO 166,380 DIALOG oDlgVDExp TITLE "Observacoes da Expedi็ใo - Pedido "+SC5->C5_NUM
	///@ 05,05 get mVDObsEx SIZE 180,50 MEMO  WHEN .T. 
	oGetObs := TMultiGet():New(001 , 001 , bSetGet(mVDObsEx) , oDlgVDExp , 180 , 50 ,  , .T.,,,,,,,{|| lAltera  },,,,,)
	@ 66,05 BMPBUTTON TYPE 1 ACTION fGravaOBS(mVDObsEx,lAltera)
	@ 66,35 BMPBUTTON TYPE 2 ACTION Close(oDlgVDExp)
	
	ACTIVATE DIALOG oDlgVDExp CENTER
Endif

RestArea(aSave1)
RestArea(aSave2)
RestArea(aArea)

Return lConfirma


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMTA450RP  บAutor  ณMicrosiga           บ Data ณ  08/04/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGravaOBS(mVDObsEx,lAltera)
******************************************
Local cQuebra	:=chr(13)+chr(10)

If !Empty(mVDObsEx) .and. lAltera
	Reclock("SC5",.F.)
	SC5->C5_VDOBSEX:=Alltrim(mVDObsEx)+cQuebra+cUserName+"("+DTOC(DDATABASE)+") "
	SC5->(MSUnlock())
Endif

Close(oDlgVDExp)

lConfirma:=.T.

Return


User function TESTEOBS()
************************
Private cNum:="156433"

U_fInfObs(cNum,.T.)

Return


Static function fLibCaixa(lLib)
******************************
Default lLib:=.f.

lLibEdtCX:=lLib
If ValType(oCaixa)<>"U"
	oCaixa:Refresh()
	If lLib
		oCaixa:SetFocus()
	Endif
Endif
	
Return

Static function fLbPallet(lLib)
******************************
Default lLib:=.f.

lLibEdtPt:=lLib
If ValType(oPallet)<>"U"
	oPallet:Refresh()
	If lLib
		oPallet:SetFocus()
	Endif
Endif
	
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  ณFabricio Cargnin    บ Data ณ  05/09/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLog de movimenta็๕es Z06                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fLogZ06(nOpca,cCaixa,cAgreg,cUser)
**************************************************
Local cQueryZ06

cQueryZ06:=" UPDATE "+RetSqlName("Z06")+" SET  "

If nOpca==1  /// Reabertura de caixa
	cQueryZ06+=" Z06_LOG='REB.CAIXA - USR "+cUser+"'"
Endif

cQueryZ06+=" FROM "+RetSqlTab("Z06")+" WHERE Z06_FILIAL='"+xFilial("Z06")+"' AND Z06_PEDIDO='"+cNum+"' "
cQueryZ06+=" 	AND Z06_CAIXA='"+cCaixa+"' "
cQueryZ06+=" 	AND Z06_STATUS<>'L' AND Z06_STATUS <> 'F' "
cQueryZ06+=" 	AND Z06_PRODCX<>' '  "
cQueryZ06+=" 	AND Z06_AGREG='"+cAgreg+"' "
cQueryZ06+=" 	AND "+RetSqlDel("Z06")


TCSQLExec(cQueryZ06)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  Willian Wamser	     บ Data ณ  27/11/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSalva pallet na z06 e szl.                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPalletSZL(cPedido,cProduto,cCaixa,nPallet,nOpc,nPalletFlt)

	Local cQuery:=""

 	cQuery+="	UPDATE "
	cQuery+="		"+RetSqlName("SZL")+" "
 	cQuery+="	SET "
	cQuery+="		ZL_PALLET="+nPallet+" "
 	cQuery+="	WHERE "
	cQuery+="		ZL_FILIAL='"+xFilial("SZL")+"' "
	cQuery+="		AND "
	cQuery+="		ZL_PEDIDO='"+cPedido+"' "
	cQuery+="		AND "
	cQuery+="		ZL_CAIXA='"+cCaixa+"' "
	cQuery+="		AND "
	cQuery+="		D_E_L_E_T_<>'*' "
	If(nOpc=1)
		cQuery+="		AND "
		cQuery+="		ZL_PALLET="+nPalletFlt+" "
		cQuery+="		AND "
		cQuery+="		ZL_PRODUTO='"+cProduto+"' "
	/*ElseIf(nOpc=0)
		cQuery+="		AND "
		cQuery+="		ZL_PRODUTO='"+cProduto+"' "*/
	EndIf

	nStatusDel := TCSqlExec(cQuery)

	if (nStatusDel < 0)
		FWLogMsg("INFO", /*cTransactionId*/, "VEDX121", /*cCategory*/, /*cStep*/, /*cMsgId*/,"TCSQLError(): " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		//conout("TCSQLError(): " + TCSQLError())
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  Willian Wamser	     บ Data ณ  27/11/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณretorna dados da invoice caso estiver relacionada ao pedido บฑฑ
ฑฑบ          ณque estiver no parโmetro.                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRtInvoice(cPedido)

	Local cQuery:=""
	Local cRetorno:=""

	cQuery+="	SELECT "
	cQuery+="		Z29_MODTRA "
	cQuery+="	FROM "
	cQuery+="		"+RetSqlName("Z29")+" Z29 "
	cQuery+="		LEFT JOIN "+RetSqlName("SC5")+" C5 ON  "
	cQuery+="			C5.C5_INVOICE = Z29.Z29_CODIGO AND Z29.Z29_FILIAL='"+xFilial("Z29")+"' AND Z29.D_E_L_E_T_<>'*' "
	cQuery+="	WHERE "
	cQuery+="		C5.C5_NUM='"+cPedido+"' "
	cQuery+="		AND "
	cQuery+="		C5.D_E_L_E_T_<>'*' "
	cQuery+="		AND "
	cQuery+="		C5.C5_FILIAL='"+xFilial("SC5")+"' "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif
	
	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

	If QRY->(!Eof())
		
		cRetorno:=QRY->Z29_MODTRA

		//QRY->(dbSkip())
	EndIf

Return cRetorno
