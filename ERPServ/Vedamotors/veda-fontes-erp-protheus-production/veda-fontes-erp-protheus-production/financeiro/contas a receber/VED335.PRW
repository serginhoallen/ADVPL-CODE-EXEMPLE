#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED335      บAutor  Willian Wamser    บ Data ณ  15/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para listagem dos contas a receber aberto do clienteบฑฑ
ฑฑบ          ณe sem pagamentos realizados p/ inclusใo, edi็ใo e exclusใo  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED335()
	
	//Local cPerg			:= "VED330"
	Local aHeader   	:= {}
	Local aCols 		:= {}
    Local cNomeCli     :=""
	
	Private oDlg
	Private oMark
    Private cLoja:= SC5->C5_LOJACLI
    Private cCliente:= SC5->C5_CLIENTE
		
        DbSelectARea("SA1")
        DBSetOrder(1)
        DBSeek(xFilial("SA1")+cCliente+cLoja)
        cNomeCli:=SA1->A1_NOME
        dbCloseArea("SA1")

		oDlg := MsDialog():New(1,1,370,570,OemToAnsi("Contas a receber do cliente "+cCliente+" - "+cNomeCli),,,.F.,,,,,oMainWnd,.T.,,,.F.)
		oDlg:lMaximized := .T.
		oDlg:lEscClose  := .F.
		
		oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
		oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT
		
		oPnlTop := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1,1,,)
		oPnlTop:Align := CONTROL_ALIGN_ALLCLIENT
		
		oPnlInf := TPanel():New(nil,nil,,oPnlTop,,.T.,.F.,,,20,20,,)
		
		oPnlInf:Align := CONTROL_ALIGN_BOTTOM
		
		aHeader := fHeader()
		MsgRun("Aguarde, selecionando os contas a receber do cliente "+cCliente+" - "+cNomeCli+"..",, {|| aCols:=VED335Stru(1,cCliente,cLoja)})
		
		oMark :=MsNewGetDados():New(20,1,1,1,/*GD_UPDATE*/,,"AllwaysTrue","AllwaysTrue",/*{'Z13_QTD','Z13_VALOR'}*/,,999999,,,,oPnlTop,aHeader,aCols)
		oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
				
		oBotAtual := TButton():New(001,5,"&Atualizar"	,oPnlInf,{||MsgRun("Aguarde, atualizando os contas a receber do cliente "+cCliente+"..",,{||VED335Stru(2,cCliente,cLoja)} )} ,55,15,,,,.T.)
		oBotPesq  := TButton():New(001,65,"&Pesquisar "	,oPnlInf,{|| MsgRun("Aguarde, pesquisando contas a receber...",,{||VED335Pesq()} )}	,55,15,,,,.T.)
        oBotInclui  := TButton():New(001,125,"&Incluir "	,oPnlInf,{|| MsgRun("Aguarde, enquanto coletamos dados..",,{||fBtIncluir()})},55,15,,,,.T.)
		oBotEditar  := TButton():New(001,185,"&Editar"	,oPnlInf,{|| MsgRun("Aguarde, enquanto coletamos dados..",,{||fBtEditar()})}	,55,15,,,,.T.)
		oBotExclui  := TButton():New(001,245,"&Excluir"	,oPnlInf,{|| MsgRun("Aguarde, enquanto coletamos dados..",,{||fBtExcluir()})}	,55,15,,,,.T.)

		Activate msDialog oDlg Centered On Init fRefresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED334    บAutor  ณWillian Wamser    บ Data ณ  15/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa contas a receber na grade oMark.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VED335Pesq()
**************************
    Local cPesquisa := CriaVar("E1_NUM" , .F.)
    Local nPosPed :=gdFieldPos("E1_NUM" , oMark:aHeader)
    Local aOpc 		:= {"1 - N๚m. Documento" }
    Local cCombo    := space(1)
    Local nPos		:=0
    oMainWnd:ReadClientCoords()

    oJanPesq:= msDialog():New(0,0,057,365,"Conte๚do",,,.F.,,,,,oMainWnd,.T.,,,.F.)

    oCombo := TComboBox():New(10,010, bSetGet(cCombo), aOpc, 70, 20, oJanPesq,,,,,,.T.,,,)
    oPesquisa := TGet():New(10,85,bSetGet(cPesquisa),oJanPesq,60,14,,,,,,,,.T.,,,{||.T.})

    oBotao := TButton():New(10,150,"&Pesquisar",oJanPesq,{|| oJanPesq:End()},30,16 ,,,,.T.)

    Activate msDialog oJanPesq Centered
    cTmp := substr(cCombo , 1 , 1)

    If cPesquisa != " "
        nPos := aScan(oMark:aCols , {|x| x[nPosPed] == cPesquisa })
        If nPos<>0
            oMark:oBrowse:nAt:=nPos
            oMark:oBrowse:refresh()
        Else
            Aviso("Pesquisa","Registro nใo encontrado, por favor, verifique.",{"Ok"})
        Endif
    End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED335      บAutor  Willian Wamser    บ Data ณ  15/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina do botใo oBotInclui.                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtIncluir()

	Private INCLUI:=.T.
	Private ALTERA:=.F.
	
	DBSelectArea("SE1")
	DbSetOrder(2)
	
	//Abre a tela de ordem de produ็ใo em modo de inser็ใo.
	FinA040(,3) 
	
	VED335Stru(2,cCliente,cLoja)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED335      บAutor  Willian Wamser    บ Data ณ  15/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina edo botใo oBotEditar.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtEditar()

    Local cPrefixo:=""
    Local cNum    :=""
    Local cParcela:=""
    Local cTipo   :=""
    Local cCliente:=""
    Local cLoja   :=""

	Private INCLUI:=.F.
	Private ALTERA:=.T.

	IF(LEN(oMark:aCols)>0 .AND. oMark:Nat>0)

		cPrefixo:=oMark:aCols[oMark:Nat][gdFieldPos("E1_PREFIXO" , oMark:aHeader)]
        cNum    :=oMark:aCols[oMark:Nat][gdFieldPos("E1_NUM" , oMark:aHeader)]
        cParcela:=oMark:aCols[oMark:Nat][gdFieldPos("E1_PARCELA" , oMark:aHeader)]
        cTipo   :=oMark:aCols[oMark:Nat][gdFieldPos("E1_TIPO" , oMark:aHeader)]
        cCliente:=oMark:aCols[oMark:Nat][gdFieldPos("E1_CLIENTE" , oMark:aHeader)]
        cLoja   :=oMark:aCols[oMark:Nat][gdFieldPos("E1_LOJA" , oMark:aHeader)]

        DBSelectArea("SE1")
        DbSetOrder(2)
        DBSeek(xFilial("SE1")+cCliente+cLoja+cPrefixo+cNum+cParcela+cTipo)//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO

        //Abre a tela de contas a receber em modo de alteraca็ใo.
        FinA040(,4) 
        
        //Atualiza Grade
        VED335Stru(2,cCliente,cLoja)

	ELSEIF (LEN(oMark:aCols)>0 .AND. (oMark:Nat=0 .or.oMark:Nat=""))
		
        Aviso("Editar","Por favor, selecione uma linha na grade principal para poder alterar.",{"Ok"})
	
	EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED335      บAutor  Willian Wamser    บ Data ณ  15/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina do botใo oBotExclui.                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtExcluir()

    Local cPrefixo:=""
    Local cNum    :=""
    Local cParcela:=""
    Local cTipo   :=""
    Local cCliente:=""
    Local cLoja   :=""

	Private INCLUI:=.F.
	Private ALTERA:=.F.

	IF(LEN(oMark:aCols)>0 .AND. oMark:Nat>0)

		cPrefixo:=oMark:aCols[oMark:Nat][gdFieldPos("E1_PREFIXO" , oMark:aHeader)]
        cNum    :=oMark:aCols[oMark:Nat][gdFieldPos("E1_NUM" , oMark:aHeader)]
        cParcela:=oMark:aCols[oMark:Nat][gdFieldPos("E1_PARCELA" , oMark:aHeader)]
        cTipo   :=oMark:aCols[oMark:Nat][gdFieldPos("E1_TIPO" , oMark:aHeader)]
        cCliente:=oMark:aCols[oMark:Nat][gdFieldPos("E1_CLIENTE" , oMark:aHeader)]
        cLoja   :=oMark:aCols[oMark:Nat][gdFieldPos("E1_LOJA" , oMark:aHeader)]

        DBSelectArea("SE1")
        DbSetOrder(2)
        DBSeek(xFilial("SE1")+cCliente+cLoja+cPrefixo+cNum+cParcela+cTipo)//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO

        //Abre a tela de contas a receber em modo de exclusใo.
        FinA040(,5) 
        
        //Atualiza Grade
        VED335Stru(2,cCliente,cLoja)

	ELSEIF (LEN(oMark:aCols)>0 .AND. (oMark:Nat=0 .or.oMark:Nat=""))
		
        Aviso("Excluir","Por favor, selecione uma linha na grade principal para poder excluir.",{"Ok"})
	
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED335      บAutor  Willian Wamser    บ Data ณ  15/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina que cria o cabe็alho da grade oMark.                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader()

    /*E1_NUM,
	E1_PARCELA,
	E1_TIPO,
	E1_CLIENTE,
	E1_LOJA,
	E1_EMISSAO,
	E1_VENCTO,
	E1_VENCREA,
	E1_VALOR */

    Local aHdr := {}

	SX3->(DbSetOrder(2))

	SX3->(dbSeek("E1_NUM"))
	Aadd(aHdr,{Trim(X3Titulo()), SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("E1_PARCELA"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

    SX3->(dbSeek("E1_PREFIXO"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("E1_TIPO"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 6 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
	SX3->(dbSeek("E1_CLIENTE"))
	Aadd(aHdr,{Trim(X3Titulo()), SX3->X3_CAMPO , SX3->X3_PICTURE ,  SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("E1_LOJA"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("E1_EMISSAO"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 3 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

	SX3->(dbSeek("E1_VENCTO"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 30 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

	SX3->(dbSeek("E1_VENCREA"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE ,  SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

    SX3->(dbSeek("E1_HIST"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE ,  30 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

	SX3->(dbSeek("E1_VALOR"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE ,  30 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED335      บAutor  Willian Wamser    บ Data ณ  15/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina que alimenta a grade oMark.                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VED335Stru(nOpcao,cCli,cLoja)
    Local cQry:=""
    Local aDados:={}

    cQry+=" SELECT "
    cQry+="     E1_NUM, "
    cQry+=" 	E1_PARCELA, "
    cQry+=" 	E1_TIPO, "
    cQry+=" 	E1_CLIENTE, "
    cQry+=" 	E1_LOJA, "
    cQry+=" 	E1_EMISSAO, "
    cQry+=" 	E1_VENCTO, "
    cQry+=" 	E1_VENCREA, "
    cQry+=" 	E1_VALOR,  "
    cQry+="     E1_PREFIXO, "
    cQry+="     E1_HIST "
    cQry+=" FROM "
    cQry+=" 	"+RetSqlName("SE1")+" "
    cQry+=" WHERE E1_BAIXA = ' ' AND "
    cQry+=" 	D_E_L_E_T_ = ' '  "
    cQry+=" 	AND E1_FILIAL = '"+xFilial("SE1")+"' "
    cQry+=" 	AND E1_CLIENTE = '"+cCli+"' "
    cQry+=" 	AND E1_LOJA = '"+cLoja+"' "
    cQry+=" 	AND E1_TIPO = 'PR' "
    cQry+=" ORDER BY "
    cQry+=" 	E1_NUM "

    If Select("QRYSE1") <> 0
		QRYSE1->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQry),"QRYSE1",.T.,.F.)

	While QRYSE1->(!Eof())

		aadd(aDados,{;
		QRYSE1->E1_NUM,;
		QRYSE1->E1_PARCELA,;
        QRYSE1->E1_PREFIXO,;
		QRYSE1->E1_TIPO,;
		QRYSE1->E1_CLIENTE,;
		QRYSE1->E1_LOJA,;
		STOD(QRYSE1->E1_EMISSAO),;
		STOD(QRYSE1->E1_VENCTO),;
		STOD(QRYSE1->E1_VENCREA),;
        QRYSE1->E1_HIST,;
		QRYSE1->E1_VALOR,;
		.f.})
		
		
		QRYSE1->(Dbskip())
	End

	If nOpcao<>1
		oMark:aCols:=aDados
		oMark:oBrowse:Refresh()
	Endif

Return aDados

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED335    บAutor  ณWillian Wamser    บ Data ณ  15/05/20      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRefresh da Dialog                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fRefresh()
**************************
	
	Local bOk			:= {|| .T. }
	Local bCancel   	:= {|| oDlg:End() }
	Local aButtons		:= {}

	//aAdd(aButtons,{ "LEGENDA", {||  U_VD315LEG() }  , "Legenda","Legenda" })

	EnchoiceBar(oDlg,bOk,bCancel,,aButtons)
	oMark:Refresh()
	oDlg:Refresh()

Return