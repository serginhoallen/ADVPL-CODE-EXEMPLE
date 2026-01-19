#Include "rwmake.ch"
#INCLUDE "PROTHEUS.CH"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED415    บAutor  Willian Wamser    บ Data ณ  24/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que monta a tela de dados do pedido de compra.	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED415()

    
    Local cComprador:=""
    Local aColsHisCm:={}
    Local aHrHisCm:={}

	Private oDlgVDExp
	Private mObs:=""
    Private cPedCom:=""
    Private cTotQtde:=TRANSFORM(0, "@E 999,999,999.99")
    Private cTotEntreg:=TRANSFORM(0, "@E 999,999,999.99")
    Private cTotEmbarq:=TRANSFORM(0, "@E 999,999,999.99")


    cPedCom:=SCR->CR_NUM
    oMainWnd:ReadClientCoords()
	oDlgPedCom := MsDialog():New(1,1,600,1100,OemToAnsi("Dados do pedido de compra: "+cPedCom),,,.F.,/*DS_MODALFRAME*//*remove botใo X*/,,,,oMainWnd,.T.,,,.F.)
	oDlgPedCom:lMaximized := .T.
	oDlgPedCom:lEscClose  := .T.

    oPnlTopo := TPanel():New(nil,nil,,oDlgPedCom,,.T.,.F.,,,50,115,,)
	oPnlTopo:Align := CONTROL_ALIGN_TOP

    oPnlTRight := TPanel():New(650,650,,oPnlTopo,,.T.,.F.,,,650,650,,)
	oPnlTRight:Align := CONTROL_ALIGN_RIGHT

	oPnlBody := TPanel():New(nil,nil,,oDlgPedCom,,.T.,.F.,,,1,1,,)
	oPnlBody:Align := CONTROL_ALIGN_ALLCLIENT

    oPnlRodBd := TPanel():New(nil,nil,,oPnlBody,,.T.,.F.,,,50,18,,)
	oPnlRodBd:Align := CONTROL_ALIGN_BOTTOM

	oPnlRodape := TPanel():New(nil,nil,,oDlgPedCom,,.T.,.F.,,,50,115,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

    oPnlLeft := TPanel():New(360,360,,oPnlRodape,,.T.,.F.,,,360,360,,)
	oPnlLeft:Align := CONTROL_ALIGN_LEFT
		
	oPnlRight := TPanel():New(360,360,,oPnlRodape,,.T.,.F.,,,360,360,,)
	oPnlRight:Align :=CONTROL_ALIGN_ALLCLIENT// CONTROL_ALIGN_RIGHT

    oPnlRodRd := TPanel():New(nil,nil,,oPnlRodape,,.T.,.F.,,,50,24,,)
	oPnlRodRd:Align := CONTROL_ALIGN_BOTTOM
    	
	DbSelectArea("SC7")
    DbSetOrder(1)
    DbSeek(xFilial("SC7")+ALLTRIM(cPedCom))
    mObs:=SC7->C7_OBSCOM
    cComprador:=U_fRetComp(SC7->C7_USER)

    oMemoObs := tMultiget():new(05,05,bSetGet(mObs),oPnlTopo,292,72,,,,,,.T.,,,,,,.T.,,,,,,'Obs. Compra',1)
    
    aHrHisCm := fHeaderPc(3)
	
	aadd(aColsHisCm,{"","","","","","","","",.f.})
	oHisCom := MsNewGetDados():New(100, 100, 100, 100,/*GD_UPDATE*/,,,,/*aCpo*/,,,,,,oPnlTRight,aHrHisCm,aColsHisCm)
	oHisCom:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
    oHisCom:oBrowse:blDblClick := {|| MsgRun("Aguarde, abrindo a visualiza็ใo..",,{|| fDbClkHsCm() }) }

    oIptCompra:= TGet():New(85,05,bSetGet(cComprador),oPnlTopo,292,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Comprador',1)

	aHeaderPc := fHeaderPc(0)
	aColsPc:=fgetDadPc(cPedCom)
	oMarkPc:=MsNewGetDados():New(100,100,100,100,/*Apenas Visualiza็ใo*/,"AllwaysTrue","AllwaysTrue",,/*Sem edi็ใo de campos*//*{'B1_LOCFIS'}*/,,,,,,oPnlBody,aHeaderPc,aColsPc)
	oMarkPc:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
    oMarkPc:oBrowse:blDblClick := {|| MsgRun("Aguarde, listando dados..",,{|| fDbClick() }) }
    
    oBotOndUsa := TButton():New(001,002,"&Onde ้ usado"	,oPnlRodBd,{||fOndUsaPro()},55,16,,,,.T.)
    
    //Cria็ใo da grade inferior esquerda de PROJETOS
		aHeaderPj := fHeaderPc(1)
		aColsPj   := {}
			
		
		aadd(aColsPj,{"","","",.F.})
		
		oProjeto := MsNewGetDados():New(100, 100, 100, 100,,,,,Nil,,,,,,oPnlLeft,aHeaderPj,aColsPj)
		oProjeto:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
        oProjeto:oBrowse:blDblClick := {|| fDbClickPj() }
				
	//Cria็ใo da grade inferior direita de pedidos NARWAL
		aHeaderNw := fHeaderPc(2)
		aColsNw   := {}

		aadd(aColsNw,{"","","","","","","",.f.})
		oNarwal := MsNewGetDados():New(100, 100, 100, 100,/*GD_UPDATE*/,,,,/*aCpo*/,,,,,,oPnlRight,aHeaderNw,aColsNw)
		oNarwal:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
        oNarwal:oBrowse:blDblClick := {|| MsgRun("Aguarde, abrindo a visualiza็ใo..",,{||fDbClkNarw() })}

        oIptQtde:= TGet():New(01,464,bSetGet(cTotQtde),oPnlRodRd,50,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Tot. Qtde.',1)
        oIptEntreg:= TGet():New(01,516,bSetGet(cTotEntreg),oPnlRodRd,50,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Tot. Entregue',1)
        oIptEmbarq:= TGet():New(01,566,bSetGet(cTotEmbarq),oPnlRodRd,50,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Tot. Embarcada',1)
	   	
    ACTIVATE DIALOG oDlgPedCom CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED415     บAutor  Willian Wamser    บ Data ณ  04/02/2022   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento DoubleClick do componente   บฑฑ
ฑฑบ          ณ oNarwal.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkNarw()

Local nPosPC:= aScan(oNarwal:aHeader,{|x| AllTrim(x[2]) == "C7_NUM"})
	
	Local dParam1:=date()
	Local dParam2:=date()
	Local dParam3:=date()
	Local dParam4:=date()
	Local cParam5:=""
	Local cParam6:=""
	Local cParam7:=""
	Local cParam8:=""
	Local nParam9:=0

	If(oNarwal:nat>0)
	
		dParam1:=mv_par01
		dParam2:=mv_par02
		dParam3:=mv_par03
		dParam4:=mv_par04
		cParam5:=mv_par05
		cParam6:=mv_par06
		cParam7:=mv_par07
		cParam8:=mv_par08
		nParam9:=mv_par09

		DBSelectArea("SC7")
		DbSetOrder(1)
		DbSeek(xFilial("SC7")+oNarwal:aCols[oNarwal:nAt][nPosPC])

		Mata121("Pedido de compra - Visualiza็ใo",,2)
        
      	mv_par01:=dParam1
		mv_par02:=dParam2
		mv_par03:=dParam3
		mv_par04:=dParam4
		mv_par05:=cParam5
		mv_par06:=cParam6
		mv_par07:=cParam7
		mv_par08:=cParam8
		mv_par09:=nParam9

	Else
		Aviso("Dados do pedido de compra","Por favor, selecione uma linha na grade de pedidos de compra do Narwal para visualizar o pedido de compra.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED415     บAutor  Willian Wamser    บ Data ณ  04/02/2022   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento DoubleClick do componente   บฑฑ
ฑฑบ          ณ oHisCom.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkHsCm()

Local nPosPC:= aScan(oHisCom:aHeader,{|x| AllTrim(x[2]) == "C7_NUM"})
	
	Local dParam1:=date()
	Local dParam2:=date()
	Local dParam3:=date()
	Local dParam4:=date()
	Local cParam5:=""
	Local cParam6:=""
	Local cParam7:=""
	Local cParam8:=""
	Local nParam9:=0

	If(oHisCom:nat>0)
	
		dParam1:=mv_par01
		dParam2:=mv_par02
		dParam3:=mv_par03
		dParam4:=mv_par04
		cParam5:=mv_par05
		cParam6:=mv_par06
		cParam7:=mv_par07
		cParam8:=mv_par08
		nParam9:=mv_par09

		DBSelectArea("SC7")
		DbSetOrder(1)
		DbSeek(xFilial("SC7")+oHisCom:aCols[oHisCom:nAt][nPosPC])

		Mata121("Pedido de compra - Visualiza็ใo",,2)
        
      	mv_par01:=dParam1
		mv_par02:=dParam2
		mv_par03:=dParam3
		mv_par04:=dParam4
		mv_par05:=cParam5
		mv_par06:=cParam6
		mv_par07:=cParam7
		mv_par08:=cParam8
		mv_par09:=nParam9

	Else
		Aviso("Dados do pedido de compra","Por favor, selecione uma linha na grade de historico de compras para visualizar o pedido de compra.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED415    บAutor  Willian Wamser    บ Data ณ  27/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda da grade primแria oMarkPc.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD339LG1()

	Local aSituacoes := {}
	
	aAdd(aSituacoes,{"BR_CINZA"   	,OemToAnsi("Sem projeto e pedido.")})
	aAdd(aSituacoes,{"BR_VERDE"		,OemToAnsi("Com projeto e pedido.")})
	aAdd(aSituacoes,{"BR_AMARELO"  	,OemToAnsi("Com pedido.")})
	aAdd(aSituacoes,{"BR_AZUL" 	,OemToAnsi("Com projeto.")})

	BrwLegenda("Anแlise","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED415    บAutor  Willian Wamser    บ Data ณ  27/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda dos dos projetos da grade oProjeto.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD339LG2()

	Local aSituacoes := {}

    /*0 - Aberto
    1 - Encerrado
    2 - Cancelado*/

    aAdd(aSituacoes,{"BR_VERDE"		,OemToAnsi("Em Aberto.")})
	aAdd(aSituacoes,{"BR_VERMELHO" 	,OemToAnsi("Encerrado.")})
    aAdd(aSituacoes,{"BR_CANCEL"  	,OemToAnsi("Cancelado.")})

	BrwLegenda("Projeto","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED415   บAutor  Willian Wamser    บ Data ณ  27/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento onClick do componente       บฑฑ
ฑฑบ          ณ oBotOndUsa.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fOndUsaPro()

    MATR400() //Chama relat๓rio "onde ้ usado"

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED415    บAutor  Willian Wamser    บ Data ณ  26/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento double click do componente  บฑฑ
ฑฑบ          ณ oMarkPc.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClick()

   	Local nPosProdut:= aScan(oMarkPc:aHeader,{|x| AllTrim(x[2]) == "B1_COD"})
	Local nPosStatus:= aScan(oMarkPc:aHeader,{|x| AllTrim(x[2]) == "STATUS"})

	If (oMarkPc:oBrowse:nColPos = nPosStatus)
		VD339LG1()
	Else
		If(Len(oMarkPc:aCols)>0)
			fListaProj(oMarkPc:aCols[oMarkPc:Nat][nPosProdut])
            fListaNarw(cPedCom,oMarkPc:aCols[oMarkPc:Nat][nPosProdut])
            fListaHsCm(oMarkPc:aCols[oMarkPc:Nat][nPosProdut])
		EndIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED415    บAutor  Willian Wamser    บ Data ณ  26/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento double click do componente  บฑฑ
ฑฑบ          ณ oProjeto.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClickPj()

   	Local nPosRecno:= aScan(oProjeto:aHeader,{|x| AllTrim(x[2]) == "Z15_RECNO"})
	Local nPosStatus:= aScan(oProjeto:aHeader,{|x| AllTrim(x[2]) == "STATUS"})

	If (oProjeto:oBrowse:nColPos = nPosStatus)
		VD339LG2()
	Else
		If(Len(oProjeto:aCols)>0)
			U_VED338(,oProjeto:aCols[oProjeto:nAt][nPosRecno],2) //Chama visualiza็ใo do projeto
		EndIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED415    บAutor  Willian Wamser    บ Data ณ  04/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.ณ Fun็ใo responsavel por listar os ultimos 5 pedidos de compra.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fListaHsCm(cProduto)

    Local cQuery:=""
    Local aItens:={}
    Local cRegistros:="5"

    If(AllTrim(SuperGetMV("VD415REG",.F.,"/C/D/"))<>"")
			cRegistros:=AllTrim(SuperGetMV("VD415REG",.F.,"/C/D/"))
	EndIf
    
    cQuery+=" SELECT TOP "+cRegistros+" "
	cQuery+="   C7_NUM, "
	cQuery+=" 	C7_FORNECE+' '+C7_LOJA+' - '+A2_NOME FORNECEDOR, "
	cQuery+=" 	C7_QUANT, "
    cQuery+=" 	C7_PRECO, "
	cQuery+=" 	C7_EMISSAO, " 
    cQuery+=" 	C7_DATPRF, "
	cQuery+=" 	C7_COND+' - '+E4_DESCRI PAGAMENTO, "
	cQuery+=" 	CASE "
	cQuery+=" 		WHEN C7_MOEDA = '1' THEN '1-REAL' "
	cQuery+=" 		WHEN C7_MOEDA = '2' THEN '2-DOLAR' "
	cQuery+=" 		WHEN C7_MOEDA = '3' THEN '3-UFRI' "
	cQuery+=" 		WHEN C7_MOEDA = '5' THEN '5-EURO' "
	cQuery+=" 		WHEN C7_MOEDA = '6' THEN '6-RMB' "
	cQuery+=" 		WHEN C7_MOEDA = '7' THEN '7-FRANCO SUIวO' "
	cQuery+=" 		WHEN C7_MOEDA = '8' THEN '8-IENE' "
	cQuery+=" 		ELSE 'NรO INFORMADO' "
	cQuery+=" 	END AS MOEDA "
    cQuery+=" FROM "+RetSqlName("SC7")+" C7 "
	cQuery+=" 	INNER JOIN "+RetSqlName("SA2")+" A2 ON "
	cQuery+=" 	 A2.A2_COD = C7.C7_FORNECE AND A2.A2_LOJA=C7.C7_LOJA AND A2.D_E_L_E_T_<>'*' AND A2.A2_FILIAL='"+xFilial("SA2")+"' "
	cQuery+=" 	INNER JOIN "+RetSqlName("SE4")+" E4 ON "
	cQuery+=" 	 E4.E4_CODIGO = C7.C7_COND AND E4.D_E_L_E_T_<>'*' AND E4.E4_FILIAL='"+xFilial("SE4")+"' "
    cQuery+=" WHERE "
	cQuery+=" 	C7.D_E_L_E_T_ <> '*' "
	cQuery+=" 	AND C7_FILIAL = '"+xFilial("SC7")+"'   "
    cQuery+=" 	AND C7_PRODUTO = '"+cProduto+"' "
	cQuery+=" ORDER BY C7.R_E_C_N_O_ DESC "

    If Select("QRYSC72") <> 0
        QRYSC72->(dbCloseArea())
    End

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSC72"

    While(QRYSC72->(!Eof()))
        aadd(aItens,{;
        QRYSC72->C7_NUM,;
        QRYSC72->FORNECEDOR,;
        QRYSC72->C7_QUANT,;
        QRYSC72->C7_PRECO,;
        STOD(QRYSC72->C7_EMISSAO),;
        STOD(QRYSC72->C7_DATPRF),;
        QRYSC72->PAGAMENTO,;
        QRYSC72->MOEDA,;
        .F.})
        QRYSC72->(Dbskip())		
    EndDo

    If(Len(aItens)<=0)
        aadd(aItens   ,{"","","","","","","","",.F.})
    EndIf

    oHisCom:aCols:=aItens
    oHisCom:oBrowse:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED415    บAutor  Willian Wamser    บ Data ณ  26/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por listar os projetos que contenham o  บฑฑ
ฑฑบ          ณ produto na grade oProjeto.                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fListaProj(cProduto)

    Local cQuery:=""
    Local aItens:={}

    /*0 - Aberto
    1 - Encerrado
    2 - Cancelado*/

    cQuery+=" SELECT "
    cQuery+="  Z15.Z15_CODPRO, "
    cQuery+="  Z15.Z15_DESCRI, "
    cQuery+="  Z15.Z15_STATUS, "
    cQuery+="  Z15.R_E_C_N_O_ Z15_RECNO "
    cQuery+=" FROM "
    cQuery+="  "+RetSqlName("Z20")+" Z20 "
    cQuery+=" 	INNER JOIN "+RetSqlName("Z15")+" Z15 ON  "
    cQuery+=" 	Z15.Z15_CODPRO=Z20.Z20_CODPRO AND Z15.Z15_FILIAL='"+xFilial("Z15")+"' AND Z15.D_E_L_E_T_<>'*' "
    cQuery+=" WHERE "
    cQuery+="  Z20.Z20_FILIAL='"+xFilial("Z20")+"' "
    cQuery+="  AND "
    cQuery+="  Z20.D_E_L_E_T_<>'*' "
    cQuery+="  AND "
    cQuery+="  Z20.Z20_PRODUT='"+cProduto+"' "
    cQuery+="  AND "
    cQuery+="  Z15.Z15_MODELO=0 "

    If Select("QRYZ15") <> 0
        QRYZ15->(dbCloseArea())
    End

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYZ15"

    If(QRYZ15->Z15_STATUS=0)
        cLegenda:="BR_VERDE"
    ElseIf(QRYZ15->Z15_STATUS=1)
        cLegenda:="BR_VERMELHO"
    ElseIf(QRYZ15->Z15_STATUS=2)
        cLegenda:="BR_CANCEL"
    EndIf

    While(QRYZ15->(!Eof()))
        aadd(aItens,{;
        cLegenda,;
        QRYZ15->Z15_CODPRO,;
        QRYZ15->Z15_DESCRI,;
        QRYZ15->Z15_RECNO,;
        .F.})
        QRYZ15->(Dbskip())		
    EndDo

    If(Len(aItens)<=0)
        aadd(aItens   ,{"","","","",.F.})
    EndIf

    oProjeto:aCols:=aItens
    oProjeto:oBrowse:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED415    บAutor  Willian Wamser    บ Data ณ  26/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por listar os projetos que contenham o  บฑฑ
ฑฑบ          ณ produto na grade oProjeto.                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fListaNarw(cPedCom,cProduto)

    Local cQuery:=""
    Local aItens:={}
    Local nTotQtde:=0
    Local nTotEntreg:=0
    Local nTotEmbarq:=0

    cQuery+=" SELECT C7_NUM, "
    cQuery+=" 	C7_PRODUTO, "
    cQuery+=" 	C7_QUANT, "
    cQuery+=" 	C7_QUJE, "
    cQuery+=" 	( "
    cQuery+=" 		SELECT sum(qtd_processo) "
    
    If(FWCodEmp()=='01')
        cQuery += " FROM NW_ITENS_PROCESSO2 "
    ElseIf(FWCodEmp()=='02')
        cQuery += " FROM NW_ITENS_PROCESSO2_SPORTECH "
    EndIf

    cQuery+=" 		WHERE COD_PROD COLLATE Latin1_General_CI_AS = C7_PRODUTO "
    cQuery+=" 			AND C7_NUM = Pedido_Compra COLLATE Latin1_General_CI_AS "
    cQuery+=" 	) QTDEEMBARQ, "
    cQuery+=" 	C7_EMISSAO, "
    cQuery+=" 	C7_DATPRF "
    cQuery+=" FROM "+RetSqlName("SC7")+" C7 "
    cQuery+=" WHERE "
    cQuery+="   C7_NUM <> '"+cPedCom+"' "
    cQuery+=" 	AND C7_QUANT > C7_QUJE "
    cQuery+=" 	AND C7_ENCER = ' ' "
    cQuery+=" 	AND C7_RESIDUO = ' ' "
    cQuery+=" 	AND C7_FILIAL = '"+xFilial("SC7")+"' "
    cQuery+=" 	AND C7.D_E_L_E_T_ <> '*' "
    If(cProduto<>'')
        cQuery+=" AND C7_PRODUTO = '"+cProduto+"' "
    EndIf

    If Select("QRYSC7") <> 0
        QRYSC7->(dbCloseArea())
    End

    //cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSC7"

    While(QRYSC7->(!Eof()))
        aadd(aItens,{C7_NUM,;
        QRYSC7->C7_PRODUTO,;
        QRYSC7->C7_QUANT,;
        QRYSC7->C7_QUJE,;
        QRYSC7->QTDEEMBARQ,;
        STOD(QRYSC7->C7_EMISSAO),;
        STOD(QRYSC7->C7_DATPRF),;
        .F.})

        nTotQtde+=QRYSC7->C7_QUANT
        nTotEntreg+=QRYSC7->C7_QUJE
        nTotEmbarq+=QRYSC7->QTDEEMBARQ

        QRYSC7->(Dbskip())		
    EndDo

    If(Len(aItens)<=0)
        aadd(aItens   ,{"","","","","","","",.F.})
    EndIf

    oNarwal:aCols:=aItens
    oNarwal:oBrowse:Refresh()

    cTotQtde:=TRANSFORM(nTotQtde, "@E 999,999,999.99")
    cTotEntreg:=TRANSFORM(nTotEntreg, "@E 999,999,999.99")
    cTotEmbarq:=TRANSFORM(nTotEmbarq, "@E 999,999,999.99")

    oIptQtde:CtrlRefresh()
    oIptEntreg:CtrlRefresh()
    oIptEmbarq:CtrlRefresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED415    บAutor  Willian Wamser    บ Data ณ  03/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMarkMov                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeaderPc(nOpc)
	*************************

	Local aHdr := {}

    DbSelectArea("SX3")
    SX3->(DbSetOrder(2))

    If(nOpc=0)

        Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","","","","",""})

        SX3->(dbSeek("B1_COD"))
        Aadd(aHdr,{"Produto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

        SX3->(dbSeek("B1_DESC"))
        Aadd(aHdr,{"Desc. Produto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

        Aadd(aHdr,{"Qtd. Saldo","SLD_QUANT", "@E 99,999,999.999999" , 15 , 6,"",.F.,"","","","" ,"","","",""})

        SX3->(dbSeek("B1_TIPO"))
        Aadd(aHdr,{"Tipo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

        SX3->(dbSeek("B1_UM"))
        Aadd(aHdr,{"Un. Medida" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B1_GRUPO"))
        Aadd(aHdr,{"Grupo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

        Aadd(aHdr,{"Desc. Grupo","DESCRICAO", "" , 15 , 0,"",.F.,"","","","" ,"","","",""})

        SX3->(dbSeek("B1_EMIN"))
        Aadd(aHdr,{"Ponto Pedido" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

        SX3->(dbSeek("B1_PE"))
        Aadd(aHdr,{"Dias" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

        Aadd(aHdr,{"Dias Estoque","DIAS_EM_ESTOQUE", "" , 15 , 0,"",.F.,"","","","" ,"","","",""})

        Aadd(aHdr,{"Status","STATUS", "" , 15 , 0,"",.F.,"","","","" ,"","","",""})
    
        SX3->(dbSeek("B1_IMPORT"))
        Aadd(aHdr,{"Importado" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B1_LM"))
        Aadd(aHdr,{"Lt. Mํnimo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B1_LE"))
        Aadd(aHdr,{"Lt. Econ๔mico" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B2_QATU"))
        Aadd(aHdr,{"Saldo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B2_QEMP"))
        Aadd(aHdr,{"Empenho" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B2_RESERVA"))
        Aadd(aHdr,{"Reserva" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        Aadd(aHdr,{"Saldo Atual","SALDO_ATUAL", "@E 99,999,999.999999" , 15 , 6,"",.F.,"","","","" ,"","","",""})
        
        SX3->(dbSeek("B2_QNPT"))
        Aadd(aHdr,{"Saldo Terceiros" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

        SX3->(dbSeek("B3_MEDIA"))
        Aadd(aHdr,{"M้dia" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B3_Q01"))
        Aadd(aHdr,{"Qtd. Jan" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B3_Q02"))
        Aadd(aHdr,{"Qtd. Fev" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B3_Q03"))
        Aadd(aHdr,{"Qtd. Mar" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B3_Q04"))
        Aadd(aHdr,{"Qtd. Abr" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B3_Q05"))
        Aadd(aHdr,{"Qtd. Mai" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B3_Q06"))
        Aadd(aHdr,{"Qtd. Jun" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B3_Q07"))
        Aadd(aHdr,{"Qtd. Jul" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B3_Q08"))
        Aadd(aHdr,{"Qtd. Ago" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B3_Q09"))
        Aadd(aHdr,{"Qtd. Set" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B3_Q10"))
        Aadd(aHdr,{"Qtd. Out" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B3_Q11"))
        Aadd(aHdr,{"Qtd. Nov" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("B3_Q12"))
        Aadd(aHdr,{"Qtd. Dez" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

    ElseIf(nOpc=1)

        Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","","","","",""})

        SX3->(dbSeek("Z15_CODPRO"))
        Aadd(aHdr,{"Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

        SX3->(dbSeek("Z15_DESCRI"))
        Aadd(aHdr,{"Desc. Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

        Aadd(aHdr,{"Registro","Z15_RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

    ElseIf(nOpc=2)
       
        SX3->(dbSeek("C7_NUM"))
        Aadd(aHdr,{"Ped. Compra" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("C7_PRODUTO"))
        Aadd(aHdr,{"Produto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("C7_QUANT"))
        Aadd(aHdr,{"Quantidade" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("C7_QUJE"))
        Aadd(aHdr,{"Qtde. Entregue" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        Aadd(aHdr,{"Qtde. Emb.","QTDEEMBARQ", "@E 99,999,999.999999" , 15 , 6,"",.F.,"","","","" ,"","","",""})

        SX3->(dbSeek("C7_EMISSAO"))
        Aadd(aHdr,{"Dt. Emissใo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("C7_DATPRF"))
        Aadd(aHdr,{"Dt. Entrega" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

    ElseIf(nOpc=3)
    
        SX3->(dbSeek("C7_NUM"))
        Aadd(aHdr,{"Ped. Compra" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        Aadd(aHdr,{"Fornecedor","FORNECEDOR", "" , 200 ,0 ,"",.F.,"","","","" ,"","","",""})
        
        SX3->(dbSeek("C7_QUANT"))
        Aadd(aHdr,{"Qtde." , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("C7_PRECO"))
        Aadd(aHdr,{"Valor Un." , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("C7_EMISSAO"))
        Aadd(aHdr,{"Dt. Emissใo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
        
        SX3->(dbSeek("C7_DATPRF"))
        Aadd(aHdr,{"Dt. Entrega" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

        Aadd(aHdr,{"Cond. Pagto","PAGAMENTO", "" , 20 , 6,"",.F.,"","","","" ,"","","",""})

        Aadd(aHdr,{"Moeda","MOEDA", "" , 20 , 6,"",.F.,"","","","" ,"","","",""})

    EndIf

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED415    บAutor  Willian Wamser    บ Data ณ  21/05/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados para o componente    บฑฑ
ฑฑบDesc.     ณ oMarkPc.    											      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadPc(cPedCom)

    Local cQuery:=""
	Local aItens:={}
    Local cLegenda:=""
	
    cQuery+=" SELECT "
    cQuery+=" B1_COD , "
    cQuery+=" 	B1_DESC , "
    cQuery+=" 	B1_TIPO , "
    cQuery+=" 	B1_UM , "
    cQuery+=" 	B1_GRUPO , "
    cQuery+=" 	COALESCE(NULL, BM_DESC, 'SEM GRUPO CADASTRADO') DESCRICAO, "
    cQuery+=" 	B1_EMIN , "
    cQuery+=" 	B1_PE , "
    cQuery+=" 	CASE "
    cQuery+=" 		WHEN B3_MEDIA <= 0 "
    cQuery+=" 		or B3_MEDIA IS NULL THEN 0 "
    cQuery+=" 		ELSE ROUND( "
    cQuery+=" 			( "
    cQuery+=" 				COALESCE(NULL, B2_QATU - B2_QEMP) / COALESCE(NULL, B3_MEDIA, 0) "
    cQuery+=" 			) * 30, "
    cQuery+=" 			0 "
    cQuery+=" 		) "
    cQuery+=" 	END AS DIAS_EM_ESTOQUE, "
    cQuery+=" 	CASE "
    cQuery+=" 		WHEN B3_MEDIA <= 0 "
    cQuery+=" 		or B3_MEDIA IS NULL THEN 'SEM MEDIA CONSUMO' "
    cQuery+=" 		WHEN ROUND( "
    cQuery+=" 			( "
    cQuery+=" 				COALESCE(NULL, B2_QATU - B2_QEMP) / COALESCE(NULL, B3_MEDIA, 0) "
    cQuery+=" 			) * 30, "
    cQuery+=" 			0 "
    cQuery+=" 		) > B1_PE THEN 'ESTOQUE NORMAL' "
    cQuery+=" 		WHEN ROUND( "
    cQuery+=" 			( "
    cQuery+=" 				COALESCE(NULL, B2_QATU - B2_QEMP) / COALESCE(NULL, B3_MEDIA, 0) "
    cQuery+=" 			) * 30, "
    cQuery+=" 			0 "
    cQuery+=" 		) < = B1_PE THEN 'COMPRAR' "
    cQuery+=" 		WHEN ROUND( "
    cQuery+=" 			( "
    cQuery+=" 				COALESCE(NULL, B2_QATU - B2_QEMP) / COALESCE(NULL, B3_MEDIA, 0) "
    cQuery+=" 			) * 30, "
    cQuery+=" 			0 "
    cQuery+=" 		) < = 0 THEN 'COMPRAR' "
    cQuery+=" 	END AS STATUS, "
    cQuery+=" 	B1_IMPORT, "
    cQuery+=" 	B1_LM , "
    cQuery+=" 	B1_LE , "
    cQuery+=" 	COALESCE(NULL, B2_QATU, 0) B2_QATU, "
    cQuery+=" 	COALESCE(NULL, B2_QEMP, 0) B2_QEMP, "
    cQuery+=" 	COALESCE(NULL, B2_RESERVA, 0) B2_RESERVA, "
    cQuery+=" 	COALESCE(NULL, B2_QATU - B2_QEMP, 0) SALDO_ATUAL, "
    cQuery+=" 	COALESCE(NULL, B2_QNPT, 0) B2_QNPT, "
    cQuery+=" 	COALESCE(NULL, B3_MEDIA, 0) B3_MEDIA, "
    cQuery+=" 	COALESCE(NULL, B3_Q01, 0) B3_Q01, "
    cQuery+=" 	COALESCE(NULL, B3_Q02, 0) B3_Q02, "
    cQuery+=" 	COALESCE(NULL, B3_Q03, 0) B3_Q03, "
    cQuery+=" 	COALESCE(NULL, B3_Q04, 0) B3_Q04, "
    cQuery+=" 	COALESCE(NULL, B3_Q05, 0) B3_Q05, "
    cQuery+=" 	COALESCE(NULL, B3_Q06, 0) B3_Q06, "
    cQuery+=" 	COALESCE(NULL, B3_Q07, 0) B3_Q07, "
    cQuery+=" 	COALESCE(NULL, B3_Q08, 0) B3_Q08, "
    cQuery+=" 	COALESCE(NULL, B3_Q09, 0) B3_Q09, "
    cQuery+=" 	COALESCE(NULL, B3_Q10, 0) B3_Q10, "
    cQuery+=" 	COALESCE(NULL, B3_Q11, 0) B3_Q11, "
    cQuery+=" 	COALESCE(NULL, B3_Q12, 0) B3_Q12, "
    cQuery+=" 	COALESCE(NULL,(C7.C7_QUANT - C7.C7_QUJE), 0) SLD_QUANT " //Quantidade pedida - quantidade entregue
    cQuery+=" FROM "+RetSqlName("SB1")+" B1 "
    cQuery+=" 	INNER JOIN "+RetSqlName("SC7")+" C7 ON C7_PRODUTO = B1_COD "
    cQuery+=" 	AND C7.D_E_L_E_T_ <> '*' "
    cQuery+=" 	AND C7_FILIAL = '"+xFilial("SC7")+"' "
    cQuery+=" 	INNER JOIN "+RetSqlName("SB2")+" B2 ON B2_COD = B1_COD "
    cQuery+=" 	AND B2_FILIAL = '"+xFilial("SB2")+"' "
    cQuery+=" 	AND B2_LOCAL = B1_LOCPAD "
    cQuery+=" 	AND B2.D_E_L_E_T_ <> '*' "
    cQuery+=" 	LEFT OUTER JOIN "+RetSqlName("SB3")+" B3 ON B3_COD = B1_COD "
    cQuery+=" 	AND B3_FILIAL = '"+xFilial("SB3")+"' "
    cQuery+=" 	AND B3.D_E_L_E_T_ <> '*' "
    cQuery+=" 	LEFT OUTER JOIN "+RetSqlName("SBM")+" BM ON BM.D_E_L_E_T_ <> '*' "
    cQuery+=" 	AND BM_GRUPO = B1_GRUPO "
    cQuery+=" 	AND BM_FILIAL = '"+xFilial("SBM")+"' "
    cQuery+=" 	LEFT OUTER JOIN "+RetSqlName("SZV")+" ZV ON ZV.D_E_L_E_T_ <> '*' "
    cQuery+=" 	AND ZV_FILIAL = '"+xFilial("SZV")+"' "
    cQuery+=" 	AND B1_GRVENDA = ZV_GRUPO "
    cQuery+=" WHERE B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+=" 	AND C7_NUM = '"+cPedCom+"' "

    If Select("QRYSC7") <> 0
        QRYSC7->(dbCloseArea())
    End

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSC7"

    While(QRYSC7->(!Eof()))
        
        If(fDadosNarw(cPedCom,QRYSC7->B1_COD)=.F. .and. fDadosProj(QRYSC7->B1_COD)=.F.)
            cLegenda:="BR_CINZA"
        ElseIf(fDadosNarw(cPedCom,QRYSC7->B1_COD)=.T. .and. fDadosProj(QRYSC7->B1_COD)=.T.)
            cLegenda:="BR_VERDE"
        ElseIf(fDadosNarw(cPedCom,QRYSC7->B1_COD)=.T. .and. fDadosProj(QRYSC7->B1_COD)=.F.)
            cLegenda:="BR_AMARELO"
        ElseIf(fDadosNarw(cPedCom,QRYSC7->B1_COD)=.F. .and. fDadosProj(QRYSC7->B1_COD)=.T.)
            cLegenda:="BR_AZUL"
        EndIf        
        
        aadd(aItens,{;
        cLegenda,;    
        QRYSC7->B1_COD,;
        QRYSC7->B1_DESC,;
        QRYSC7->SLD_QUANT,;
        QRYSC7->B1_TIPO,;
        QRYSC7->B1_UM,;
        QRYSC7->B1_GRUPO,;
        QRYSC7->DESCRICAO,;
        QRYSC7->B1_EMIN,;
        QRYSC7->B1_PE,;
        QRYSC7->DIAS_EM_ESTOQUE,;
        QRYSC7->STATUS,;
        QRYSC7->B1_IMPORT,;
        QRYSC7->B1_LM,;
        QRYSC7->B1_LE,;
        QRYSC7->B2_QATU,;
        QRYSC7->B2_QEMP,;
        QRYSC7->B2_RESERVA,;
        QRYSC7->SALDO_ATUAL,;
        QRYSC7->B2_QNPT,;
        QRYSC7->B3_MEDIA,;
        QRYSC7->B3_Q01,;
        QRYSC7->B3_Q02,;
        QRYSC7->B3_Q03,;
        QRYSC7->B3_Q04,;
        QRYSC7->B3_Q05,;
        QRYSC7->B3_Q06,;
        QRYSC7->B3_Q07,;
        QRYSC7->B3_Q08,;
        QRYSC7->B3_Q09,;
        QRYSC7->B3_Q10,;
        QRYSC7->B3_Q11,;
        QRYSC7->B3_Q12,;
        .F.})

        QRYSC7->(Dbskip())		
    
    EndDo
	
Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED415    บAutor  Willian Wamser    บ Data ณ  26/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por listar os projetos que contenham o  บฑฑ
ฑฑบ          ณ produto na grade oProjeto.                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDadosProj(cProduto)

    Local cQuery:=""
    Local lRetorno:=.F.

    cQuery+=" SELECT "
    cQuery+="  Z15.Z15_CODPRO, "
    cQuery+="  Z15.Z15_DESCRI, "
    cQuery+="  Z15.R_E_C_N_O_ Z15_RECNO "
    cQuery+=" FROM "
    cQuery+="  "+RetSqlName("Z20")+" Z20 "
    cQuery+=" 	INNER JOIN "+RetSqlName("Z15")+" Z15 ON  "
    cQuery+=" 	Z15.Z15_CODPRO=Z20.Z20_CODPRO AND Z15.Z15_FILIAL='"+xFilial("Z15")+"' AND Z15.D_E_L_E_T_<>'*' "
    cQuery+=" WHERE "
    cQuery+="  Z20.Z20_FILIAL='"+xFilial("Z20")+"' "
    cQuery+="  AND "
    cQuery+="  Z20.D_E_L_E_T_<>'*' "
    cQuery+="  AND "
    cQuery+="  Z20.Z20_PRODUT='"+cProduto+"' "
    cQuery+="  AND "
    cQuery+="  Z15.Z15_MODELO=0 "

    If Select("QRYZ151") <> 0
        QRYZ151->(dbCloseArea())
    End

    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYZ151"
    
    lRetorno:=QRYZ151->(!Eof())
    
Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED415    บAutor  Willian Wamser    บ Data ณ  26/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por listar os projetos que contenham o  บฑฑ
ฑฑบ          ณ produto na grade oProjeto.                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDadosNarw(cPedCom,cProduto)

    Local cQuery:=""
    Local lRetorno:=.F.

    cQuery+=" SELECT C7_NUM, "
    cQuery+=" 	C7_PRODUTO, "
    cQuery+=" 	C7_QUANT, "
    cQuery+=" 	C7_QUJE, "
    cQuery+=" 	( "
    cQuery+=" 		SELECT sum(qtd_processo) "
    
    If(FWCodEmp()=='01')
        cQuery += " FROM NW_ITENS_PROCESSO2 "
    ElseIf(FWCodEmp()=='02')
        cQuery += " FROM NW_ITENS_PROCESSO2_SPORTECH "
    EndIf
    
    cQuery+=" 		WHERE COD_PROD COLLATE Latin1_General_CI_AS = C7_PRODUTO "
    cQuery+=" 			AND C7_NUM = Pedido_Compra COLLATE Latin1_General_CI_AS "
    cQuery+=" 	) QTDEEMBARQ, "
    cQuery+=" 	C7_EMISSAO, "
    cQuery+=" 	C7_DATPRF "
    cQuery+=" FROM "+RetSqlName("SC7")+" C7 "
    cQuery+=" WHERE "
    cQuery+="   C7_NUM <> '"+cPedCom+"' "
    cQuery+=" 	AND C7_QUANT > C7_QUJE "
    cQuery+=" 	AND C7_ENCER = ' ' "
    cQuery+=" 	AND C7_RESIDUO = ' ' "
    cQuery+=" 	AND C7_FILIAL = '"+xFilial("SC7")+"' "
    cQuery+=" 	AND C7.D_E_L_E_T_ <> '*' "
    If(cProduto<>'')
        cQuery+=" AND C7_PRODUTO = '"+cProduto+"' "
    EndIf

    If Select("QRYSC71") <> 0
        QRYSC71->(dbCloseArea())
    End

    TCQUERY cQuery NEW ALIAS "QRYSC71"

    lRetorno:=QRYSC71->(!Eof())


Return lRetorno
