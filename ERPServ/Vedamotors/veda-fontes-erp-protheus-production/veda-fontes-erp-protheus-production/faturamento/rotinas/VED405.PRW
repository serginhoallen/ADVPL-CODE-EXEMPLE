#include "rwmake.ch"
#include "Totvs.ch"
#include "Protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED405    บAutor  ณWillian Wamser Rosa  บ Data ณ  05/04/21  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fonte criado para consultar notas de                       บฑฑ
ฑฑบDesc.     ณ Devolu็ใo/Beneficiamento do cliente.                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED405(cCliente,cLoja)
	Local aHdrItem:={}
	Private oDlg
	Private oMarkItem
	Private aColsItem:={}
	Private lReadOnly:=.T.

    Private cIptClient:=""
    Private cIptLoja:=""
    Private cIptDsClie:=""

	oMainWnd:ReadClientCoords()
    oDlg := MsDialog():New(1,1,920,1225,OemToAnsi("Notas de Devolu็ใo/Beneficiamento do cliente"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
    oDlg:lMaximized := .T.
    oDlg:lEscClose  := .F.

    //Pain้is
    oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
    oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT

    oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,50,30,,)
    oPnlCab:Align := CONTROL_ALIGN_TOP

    oPnlCorpo := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1000,500,,)
    oPnlCorpo:Align:= CONTROL_ALIGN_ALLCLIENT

    oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,50,18,,)
    oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

    aHdrItem := fHeader()

    //oPnlCab
        cIptClient:=cCliente
        cIptLoja:=cLoja
        cIptDsClie:=cConsClien(cCliente,cLoja)
        oIptClient:= TGet():New(05,05,bSetGet(cIptClient),oPnlCab,40,14,,,,,,,,.T.,,,{||.T.},,,,.T./*lReadOnly*/,,/*CONSULTA PADRAO*/,,,,,.T.,,,'Cliente',1)
		oIptLoja:= TGet():New(05,46,bSetGet(cIptLoja),oPnlCab,15,14,,,,,,,,.T.,,,{||.T.},,,/*OnChange*/,.T.,,,,,,,.T.,,,'Loja',1)
		oIptDcClie:= TGet():New(05,62,bSetGet(cIptDsClie),oPnlCab,300,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Nome Cliente',1)
    //oPnlCorpo

        //Grade itens
        
        oMarkItem :=MsNewGetDados():New(100,100,100,100,/*GD_UPDATE*/,"AllwaysTrue","AllwaysTrue",,/*{'E2_VENCTO'}*/,,,,,,oPnlCorpo,aHdrItem,aColsItem)
        oMarkItem:oBrowse:blDblClick := {|| fDbClkItem()}
        oMarkItem:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
        oMarkItem:oBrowse:bHeaderClick := {|oMarkItem,nCol| fOrdoMrk(nCol)}  	
    
    //oPnlRodape
        oBotAtuali:= TButton():New(01,02,"&Atualizar",oPnlRodape,{|| fbtnAtuali(cCliente,cLoja)},55,16,,,,.T.)
        oBotVisual:= TButton():New(01,59,"&Pesquisar"     ,oPnlRodape,{|| MsgRun("Aguarde, pequisando..",,{|| fPesquisar()})},55,16,,,,.T.)
        oBotVisual:= TButton():New(01,116,"&Visualizar"     ,oPnlRodape,{|| MsgRun("Aguarde, carregando visualiza็ใo da nota de entrada..",,{|| fbtnVisual(cCliente,cLoja)})},55,16,,,,.T.)
                
        MsgRun("Aguarde, obtendo dados das notas de entrada..",,{||fgetDados(cCliente,cLoja)})
    
    Activate msDialog oDlg Centered 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED405      บAutor  Willian Wamser    บ Data ณ  08/06/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento Double Click na grade do    บฑฑ
ฑฑบDesc.     ณ o componente oMarkItem.                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkItem()

	Local nPosStatus:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "STATUS"})

	If (oMarkItem:oBrowse:nColPos = nPosStatus)
		VD405LG1()
	Else
		//caso clicar em outras colunas
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED405     บAutor  Willian Wamser    บ Data ณ  05/04/2021   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pela funcionalidade de pesquisa.        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPesquisar()
	**************************
	Local cPesquisa := Space(200)
	Local nPosNota :=gdFieldPos("F1_DOC" , oMarkItem:aHeader)
	Local aOpc 		:= {"1 - Nr. Nota"} //colocado na desc componente o c๓digo 3 para ser usada na fun็ใo de procura "U_PsqArray"
	Local cCombo    := space(1)
	Local nPos		:=0

	oMainWnd:ReadClientCoords()

	oJanPesq:= msDialog():New(0,0,057,365,"Conte๚do",,,.F.,,,,,oMainWnd,.T.,,,.F.)

	oCombo := TComboBox():New(10,010, bSetGet(cCombo), aOpc, 70, 20, oJanPesq,,,,,,.T.,,,)
	oPesquisa := TGet():New(10,85,bSetGet(cPesquisa),oJanPesq,60,14,,,,,,,,.T.,,,{||.T.})

	oBotao := TButton():New(10,150,"&Pesquisar",oJanPesq,{|| oJanPesq:End()},30,16 ,,,,.T.)

	Activate msDialog oJanPesq Centered
	cTmp := AllTrim(substr(cCombo , 1 , At("-",cCombo)-1))

	If cPesquisa != " "
		If(cTmp=="1")

			nPos := aScan(oMarkItem:aCols , {|x| Upper(AllTrim(x[nPosNota])) == Upper(AllTrim(cPesquisa)) })

		/*ElseIf(cTmp=="3")

			nPos:=U_PsqArray(oMarkItem:aCols,VAL(cTmp),AllTrim(cPesquisa))
		*/
		EndIf

		If nPos<>0
			oMarkItem:oBrowse:nAt:=nPos
			//oMarkItem:oBrowse:refresh()
            //oDlg:Refresh()
		Else
			Aviso("Pesquisa","Nใo foi encontrado nenhum registro com o conte๚do pesquisado, por favor, verifique.",{"Ok"})
		Endif
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED405     บAutor  Willian Wamser    บ Data ณ  05/04/2021  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por retornar o nome do cliente.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function cConsClien(cCliente,cLoja)

    Local cRetorno:=""

    DbSelectArea("SA1")
    DbsetOrder(1)
    DbSeek(xFilial("SA1")+cCliente+cLoja)

    cRetorno:=SA1->A1_NOME

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED405     บAutor  Willian Wamser    บ Data ณ  20/11/2020  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do componente       บฑฑ
ฑฑบ          ณ oBotVisual.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnVisual(cCliente,cLoja)

	Local nPosDoc:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "F1_DOC"})
    Local nPosSerie:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "F1_SERIE"})
    Local nPosTipo:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "F1_TIPO"})

	If(oMarkItem:nat>0)

		DBSelectArea("SF1")
		DbSetOrder(1)
		DbSeek(xFilial("SF1")+oMarkItem:aCols[oMarkItem:nAt][nPosDoc]+oMarkItem:aCols[oMarkItem:nAt][nPosSerie]+cCliente+cLoja+SubStr(oMarkItem:aCols[oMarkItem:nAt][nPosTipo],1,1))

		Mata103("Pedido de compra - Visualiza็ใo",,2)
        
	Else
		Aviso("Notas de Devolu็ใo/Beneficiamento do cliente","Por favor, selecione uma linha para abrir a visualiza็ใo da nota de entrada.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED405     บAutor  Willian Wamser    บ Data ณ  20/11/2020  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do componente       บฑฑ
ฑฑบ          ณ oBotPadrao.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnAtuali(cCliente,cLoja)

	MsgRun("Aguarde, atualizando os dados das notas de entrada..",,{||fgetDados(cCliente,cLoja)})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED405     บAutor  Willian Wamser    บ Data ณ  20/11/2020  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMarkItem                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader()
	*************************
	Local aHdr := {}

	SX3->(DbSetOrder(2))

 	//Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","","","","",""})

	Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","","","","",""})

	SX3->(dbSeek("F1_DOC"))
	Aadd(aHdr,{"Nr. Nota" , SX3->X3_CAMPO , SX3->X3_PICTURE , 10  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("F1_SERIE"))
	Aadd(aHdr,{"S้rie" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

    SX3->(dbSeek("F1_TIPO"))
	Aadd(aHdr,{"Tipo" , SX3->X3_CAMPO , SX3->X3_PICTURE , 20  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("F1_EMISSAO"))
	Aadd(aHdr,{"Dt. Emissใo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("F1_DTDIGIT"))
	Aadd(aHdr,{"Dt. Digita็ใo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("F1_VALBRUT"))
	Aadd(aHdr,{"Valor Total" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
                
Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED405    บAutor  Willian Wamser    บ Data ณ  08/06/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda dos dos projetos da grade primแria.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD405LG1()

	Local aSituacoes := {}

		/*{'Empty(F1_STATUS)'	,'BR_VERDE'		},;	// NF Nao Classificada
		{'F1_STATUS=="B"'	,'BR_LARANJA'	},;	// NF Bloqueada
		{'F1_STATUS=="C"'	,'BR_VIOLETA'   },;	// NF Bloqueada s/classf.
		{'F1_TIPO=="N"'		,'BR_VERMELHO' 	},;	// NF Normal
		{'F1_TIPO=="P"'		,'BR_AZUL'   	},;	// NF de Compl. IPI
		{'F1_TIPO=="I"'		,'BR_MARROM' 	},;	// NF de Compl. ICMS
		{'F1_TIPO=="C"'		,'BR_PINK'   	},;	// NF de Compl. Preco/Frete
		{'F1_TIPO=="B"'		,'BR_CINZA'  	},;	// NF de Beneficiamento
		{'F1_TIPO=="D"'		,'BR_AMARELO'	} }	// NF de Devolucao*/

	aAdd(aSituacoes,{"BR_VERDE"		,OemToAnsi("NF Nao Classificada.")})
	aAdd(aSituacoes,{"BR_LARANJA" 	,OemToAnsi("NF Bloqueada.")})
	aAdd(aSituacoes,{"BR_VIOLETA" 	,OemToAnsi("NF Bloqueada s/classf.")})
	aAdd(aSituacoes,{"BR_VERMELHO" 	,OemToAnsi("NF Normal.")})
	aAdd(aSituacoes,{"BR_AZUL" 		,OemToAnsi("NF de Compl. IPI.")})
	aAdd(aSituacoes,{"BR_MARROM" 	,OemToAnsi("NF de Compl. ICMS.")})
	aAdd(aSituacoes,{"BR_PINK" 		,OemToAnsi("NF de Compl. Preco/Frete.")})
	aAdd(aSituacoes,{"BR_CINZA" 	,OemToAnsi("NF de Beneficiamento.")})
	aAdd(aSituacoes,{"BR_AMARELO" 	,OemToAnsi("NF de Devolucao.")})
	BrwLegenda("Legenda","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED405      บAutor  Willian Wamser    บ Data ณ  05/04/2021   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alimentar a grade                  .บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDados(cCliente,cLoja)

	Local cQuery:=""
	Local aItens:={}
    Local cTipo:=""
    Local nTotal:=0
	Local cLegenda:=""
	//Local cFlag:="LBNO"
	//Local cLegenda:=""
	
    cQuery+=" SELECT "
    cQuery+="  F1_DOC, "
    cQuery+="  F1_SERIE, "
    cQuery+="  F1_EMISSAO, "
    cQuery+="  F1_DTDIGIT, "
    cQuery+="  F1_VALBRUT, "
    cQuery+="  F1_TIPO, "
	cQuery+="  F1_STATUS "
    cQuery+=" FROM "
    cQuery+="  "+RetSqlName("SF1")+" "
    cQuery+=" WHERE "
    cQuery+="  D_E_L_E_T_<>'*' "
    cQuery+="  AND "
    cQuery+="  F1_FILIAL='"+xFilial("SF1")+"' "
    cQuery+="  AND "
    cQuery+="  F1_FORNECE='"+cCliente+"' "
    cQuery+="  AND "
    cQuery+="  F1_LOJA='"+cLoja+"' "
    cQuery+="  AND "
    cQuery+="  F1_TIPO IN ('D','B') "
    cQuery+="  ORDER BY  F1_DOC,F1_SERIE,F1_DTDIGIT"

	If Select("QRYSF1") <> 0
		QRYSF1->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSF1"

	While QRYSF1->(!Eof())

        nTotal:= fgetTotal(cCliente,cLoja,QRYSF1->F1_DOC,QRYSF1->F1_SERIE)

		/*{'Empty(F1_STATUS)'	,'BR_VERDE'		},;	// NF Nao Classificada
		{'F1_STATUS=="B"'	,'BR_LARANJA'	},;	// NF Bloqueada
		{'F1_STATUS=="C"'	,'BR_VIOLETA'   },;	// NF Bloqueada s/classf.
		{'F1_TIPO=="N"'		,'BR_VERMELHO' 	},;	// NF Normal
		{'F1_TIPO=="P"'		,'BR_AZUL'   	},;	// NF de Compl. IPI
		{'F1_TIPO=="I"'		,'BR_MARROM' 	},;	// NF de Compl. ICMS
		{'F1_TIPO=="C"'		,'BR_PINK'   	},;	// NF de Compl. Preco/Frete
		{'F1_TIPO=="B"'		,'BR_CINZA'  	},;	// NF de Beneficiamento
		{'F1_TIPO=="D"'		,'BR_AMARELO'	} }	// NF de Devolucao*/

		If(Empty(QRYSF1->F1_STATUS))
			cLegenda:="BR_VERDE"
		ElseIf(QRYSF1->F1_STATUS=="B")
			cLegenda:="BR_LARANJA"
		ElseIf(QRYSF1->F1_STATUS=="C")
			cLegenda:="BR_VIOLETA"
		ElseIf(QRYSF1->F1_TIPO=="N")
			cLegenda:="BR_VERMELHO"
		ElseIf(QRYSF1->F1_TIPO=="P")
			cLegenda:="BR_AZUL"
		ElseIf(QRYSF1->F1_TIPO=="I")
			cLegenda:="BR_MARROM"
		ElseIf(QRYSF1->F1_TIPO=="C")
			cLegenda:="BR_PINK"
		ElseIf(QRYSF1->F1_TIPO=="B")
			cLegenda:="BR_CINZA"
		ElseIf(QRYSF1->F1_TIPO=="D")
			cLegenda:="BR_AMARELO"
		EndIf						

        If(QRYSF1->F1_TIPO=='D')
            cTipo:="Devolu็ใo"
        ElseIf(QRYSF1->F1_TIPO=='B')
            cTipo:="Beneficiamento"
        EndIf

		aadd(aItens,{/*cFlag,*/cLegenda,QRYSF1->F1_DOC,QRYSF1->F1_SERIE,cTipo,STOD(QRYSF1->F1_EMISSAO),STOD(QRYSF1->F1_DTDIGIT),nTotal,.F.})

		QRYSF1->(Dbskip())
	EndDo

	oMarkItem:aCols:=aItens
	oMarkItem:oBrowse:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED405      บAutor  Willian Wamser    บ Data ณ  05/04/2021   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter o total da nota.             .บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetTotal(cCliente,cLoja,cNota,cSerie)

	Local cQuery:=""
    Local nRetorno:=0
		
    cQuery+=" SELECT "
    cQuery+="         SUM(D1_TOTAL) D1_TOTAL "
    cQuery+=" FROM "+RetSqlName("SD1")+" "
    cQuery+=" WHERE D_E_L_E_T_ <> '*' "
    cQuery+="         AND D1_FILIAL = '"+xFilial("SD1")+"' "
    cQuery+="         AND D1_FORNECE = '"+cCliente+"' "
    cQuery+="         AND D1_LOJA = '"+cLoja+"' "
    cQuery+="         AND D1_DOC='"+cNota+"' "
    cQuery+=" 		  AND D1_SERIE='"+cSerie+"' "
    cQuery+="         AND D1_TIPO IN ('D', 'B') "

	If Select("QRYSF12") <> 0
		QRYSF12->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSF12"

	If(QRYSF12->(!Eof()))
        nRetorno:=QRYSF12->D1_TOTAL
    EndIf

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED331      บAutor  Willian Wamser    บ Data ณ  02/12/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por ordenar a grade do componente 	  บฑฑ
ฑฑบDesc.     ณ oMarkItem.												  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fOrdoMrk(nCol)

	//nPosOk:=gdFieldPos("OK" ,oMarkItem:aHeader)
	//nPosStatus:=gdFieldPos("STATUS" ,oMarkItem:aHeader)
	nPosDoc:=gdFieldPos("F1_DOC" ,oMarkItem:aHeader)
	nPosSerie:=gdFieldPos("F1_SERIE" ,oMarkItem:aHeader)
	nPosEmissao:=gdFieldPos("F1_EMISSAO" ,oMarkItem:aHeader)
	nPosDtDigit:=gdFieldPos("F1_DTDIGIT" ,oMarkItem:aHeader)
	nPosValBrut:=gdFieldPos("F1_VALBRUT" ,oMarkItem:aHeader)
			
 	/*If(nCol=nPosOk).or.(nCol=nPosStatus)
		Alert("Nใo ้ possivel ordenar por esta coluna.")
	Else*/
    
		aArray:=aSort( oMarkItem:aCols,,,{|x,y| x[nCol] < y[nCol]})
		oMarkItem:setArray(aArray)
 		oMarkItem:oBrowse:Refresh()
	//EndIf

Return
