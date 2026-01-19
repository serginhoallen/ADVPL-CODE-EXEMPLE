#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED334      บAutor  Willian Wamser    บ Data ณ  15/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para listagem dos contas a pagar aberto do cliente  บฑฑ
ฑฑบ          ณe sem pagamentos realizados p/ inclusใo, edi็ใo e exclusใo  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED334()
	
	//Local cPerg			:= "VED330"
	Local aHeader   	:= {}
	Local aCols 		:= {}
    Local cNomeForn     :=""
	
	Private oDlg
	Private oMark
    Private cLoja:= SC7->C7_LOJA
    Private cFornece:= SC7->C7_FORNECE
		
        DbSelectARea("SA2")
        DBSetOrder(1)
        DBSeek(xFilial("SA2")+cFornece+cLoja)
        cNomeForn:=SA2->A2_NOME
        dbCloseArea("SA2")

		oDlg := MsDialog():New(1,1,370,570,OemToAnsi("Contas a pagar do fornecedor "+cFornece+" - "+cNomeForn),,,.F.,,,,,oMainWnd,.T.,,,.F.)
		oDlg:lMaximized := .T.
		oDlg:lEscClose  := .F.
		
		oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
		oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT
		
		oPnlTop := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1,1,,)
		oPnlTop:Align := CONTROL_ALIGN_ALLCLIENT
		
		oPnlInf := TPanel():New(nil,nil,,oPnlTop,,.T.,.F.,,,20,20,,)
		
		oPnlInf:Align := CONTROL_ALIGN_BOTTOM
		
		aHeader := fHeader()
		MsgRun("Aguarde, selecionando os contas a pagar do fornecedor "+cFornece+" - "+cNomeForn+"..",, {|| aCols:=VED334Stru(1,cFornece,cLoja)})
		
		oMark :=MsNewGetDados():New(20,1,1,1,/*GD_UPDATE*/,,"AllwaysTrue","AllwaysTrue",/*{'Z13_QTD','Z13_VALOR'}*/,,999999,,,,oPnlTop,aHeader,aCols)
		oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
				
		oBotAtual := TButton():New(001,5,"&Atualizar"	,oPnlInf,{||MsgRun("Aguarde, atualizando os contas a pagar do fornecedor "+cFornece+"..",,{||VED334Stru(2,cFornece,cLoja)} )} ,55,15,,,,.T.)
		oBotPesq  := TButton():New(001,65,"&Pesquisar "	,oPnlInf,{|| MsgRun("Aguarde, pesquisando contas a pagar...",,{||VED334Pesq()} )}	,55,15,,,,.T.)
        oBotInclui  := TButton():New(001,125,"&Incluir "	,oPnlInf,{|| MsgRun("Aguarde, enquanto coletamos dados..",,{||fBtIncluir()})},55,15,,,,.T.)
		oBotEditar  := TButton():New(001,185,"&Editar"	,oPnlInf,{|| MsgRun("Aguarde, enquanto coletamos dados..",,{||fBtEditar()})}	,55,15,,,,.T.)
		oBotExclui  := TButton():New(001,245,"&Excluir"	,oPnlInf,{|| MsgRun("Aguarde, enquanto coletamos dados..",,{||fBtExcluir()})}	,55,15,,,,.T.)
        oBotInPdCp  := TButton():New(001,302,"&Gerar Prov."	,oPnlInf,{|| MsgRun("Aguarde, enquanto coletamos dados..",,{||fBtInPdCp()})},55,15,,,,.T.)

		Activate msDialog oDlg Centered On Init fRefresh()

Return

Static Function fBtInPdCp()
  
    Local cPC:= SC7->C7_NUM
    
    U_VED361(cPC)
    DbSelectArea("SC7")
    DBSetOrder(1)
    DBSeek(xFilial("SC7")+cPC)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED334    บAutor  ณWillian Wamser    บ Data ณ  15/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa contas a pagar na grade oMark.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VED334Pesq()
**************************
    Local cPesquisa := CriaVar("E2_NUM" , .F.)
    Local nPosPed :=gdFieldPos("E2_NUM" , oMark:aHeader)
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
ฑฑบPrograma  VED334      บAutor  Willian Wamser    บ Data ณ  15/05/20     บฑฑ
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
	
	DBSelectArea("SE2")
	DbSetOrder(1)
	
	//Abre a tela de ordem de produ็ใo em modo de inser็ใo.
	FinA050(,,3) 
	
	VED334Stru(2,cFornece,cLoja)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED334      บAutor  Willian Wamser    บ Data ณ  15/05/20     บฑฑ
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
    Local cFornece:=""
    Local cLoja   :=""

	Private INCLUI:=.F.
	Private ALTERA:=.T.

	IF(LEN(oMark:aCols)>0 .AND. oMark:Nat>0)

		cPrefixo:=oMark:aCols[oMark:Nat][gdFieldPos("E2_PREFIXO" , oMark:aHeader)]
        cNum    :=oMark:aCols[oMark:Nat][gdFieldPos("E2_NUM" , oMark:aHeader)]
        cParcela:=oMark:aCols[oMark:Nat][gdFieldPos("E2_PARCELA" , oMark:aHeader)]
        cTipo   :=oMark:aCols[oMark:Nat][gdFieldPos("E2_TIPO" , oMark:aHeader)]
        cFornece:=oMark:aCols[oMark:Nat][gdFieldPos("E2_FORNECE" , oMark:aHeader)]
        cLoja   :=oMark:aCols[oMark:Nat][gdFieldPos("E2_LOJA" , oMark:aHeader)]

        DBSelectArea("SE2")
        DbSetOrder(1)
        DBSeek(xFilial("SE2")+cPrefixo+cNum+cParcela+cTipo+cFornece+cLoja)//E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA

        //Abre a tela de contas a pagar em modo de alteraca็ใo.
        FinA050(,,4) 
        
        //Atualiza Grade
        VED334Stru(2,cFornece,cLoja)

	ELSEIF (LEN(oMark:aCols)>0 .AND. (oMark:Nat=0 .or.oMark:Nat=""))
		
        Aviso("Editar","Por favor, selecione uma linha na grade principal para poder alterar.",{"Ok"})
	
	EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED334      บAutor  Willian Wamser    บ Data ณ  15/05/20     บฑฑ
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
    Local cFornece:=""
    Local cLoja   :=""

	Private INCLUI:=.F.
	Private ALTERA:=.F.

	IF(LEN(oMark:aCols)>0 .AND. oMark:Nat>0)

		cPrefixo:=oMark:aCols[oMark:Nat][gdFieldPos("E2_PREFIXO" , oMark:aHeader)]
        cNum    :=oMark:aCols[oMark:Nat][gdFieldPos("E2_NUM" , oMark:aHeader)]
        cParcela:=oMark:aCols[oMark:Nat][gdFieldPos("E2_PARCELA" , oMark:aHeader)]
        cTipo   :=oMark:aCols[oMark:Nat][gdFieldPos("E2_TIPO" , oMark:aHeader)]
        cFornece:=oMark:aCols[oMark:Nat][gdFieldPos("E2_FORNECE" , oMark:aHeader)]
        cLoja   :=oMark:aCols[oMark:Nat][gdFieldPos("E2_LOJA" , oMark:aHeader)]

        DBSelectArea("SE2")
        DbSetOrder(1)
        DBSeek(xFilial("SE2")+cPrefixo+cNum+cParcela+cTipo+cFornece+cLoja)//E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA

        //Abre a tela de contas a pagar em modo de exclusใo.
        FinA050(,,5) 
        
        //Atualiza Grade
        VED334Stru(2,cFornece,cLoja)

	ELSEIF (LEN(oMark:aCols)>0 .AND. (oMark:Nat=0 .or.oMark:Nat=""))
		
        Aviso("Excluir","Por favor, selecione uma linha na grade principal para poder excluir.",{"Ok"})
	
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED334      บAutor  Willian Wamser    บ Data ณ  15/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina que cria o cabe็alho da grade oMark.                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader()

    /*E2_NUM,
	E2_PARCELA,
	E2_TIPO,
	E2_FORNECE,
	E2_LOJA,
	E2_EMISSAO,
	E2_VENCTO,
	E2_VENCREA,
	E2_VALOR */

    Local aHdr := {}

	SX3->(DbSetOrder(2))

	SX3->(dbSeek("E2_NUM"))
	Aadd(aHdr,{Trim(X3Titulo()), SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("E2_PARCELA"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

    SX3->(dbSeek("E2_PREFIXO"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("E2_TIPO"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 6 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
	SX3->(dbSeek("E2_FORNECE"))
	Aadd(aHdr,{Trim(X3Titulo()), SX3->X3_CAMPO , SX3->X3_PICTURE ,  SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("E2_LOJA"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("E2_EMISSAO"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 3 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

	SX3->(dbSeek("E2_VENCTO"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE , 30 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

	SX3->(dbSeek("E2_VENCREA"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE ,  SX3->X3_TAMANHO , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

    SX3->(dbSeek("E2_HIST"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE ,  30 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

	SX3->(dbSeek("E2_VALOR"))
	Aadd(aHdr,{Trim(X3Titulo()) , SX3->X3_CAMPO , SX3->X3_PICTURE ,  30 , SX3->X3_DECIMAL,SX3->X3_Valid,SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_Context,SX3->X3_CBOX ,"","",SX3->X3_VISUAL,SX3->X3_VLDUSER})

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED334      บAutor  Willian Wamser    บ Data ณ  15/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina que alimenta a grade oMark.                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VED334Stru(nOpcao,cForn,cLoja)
    Local cQry:=""
    Local aDados:={}

    cQry+=" SELECT "
    cQry+="     E2_NUM, "
    cQry+=" 	E2_PARCELA, "
    cQry+=" 	E2_TIPO, "
    cQry+=" 	E2_FORNECE, "
    cQry+=" 	E2_LOJA, "
    cQry+=" 	E2_EMISSAO, "
    cQry+=" 	E2_VENCTO, "
    cQry+=" 	E2_VENCREA, "
    cQry+=" 	E2_VALOR,  "
    cQry+="     E2_PREFIXO, "
    cQry+="     E2_HIST "
    cQry+=" FROM "
    cQry+=" 	"+RetSqlName("SE2")+" "
    cQry+=" WHERE E2_BAIXA = ' ' AND "
    cQry+=" 	D_E_L_E_T_ = ' '  "
    cQry+=" 	AND E2_FILIAL = '"+xFilial("SE2")+"' "
    cQry+=" 	AND E2_FORNECE = '"+cForn+"' "
    cQry+=" 	AND E2_LOJA = '"+cLoja+"' "
    cQry+=" 	AND E2_TIPO = 'PR' "
    cQry+=" ORDER BY "
    cQry+=" 	E2_NUM "

    If Select("QRYSE2") <> 0
		QRYSE2->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQry),"QRYSE2",.T.,.F.)

	While QRYSE2->(!Eof())

		aadd(aDados,{;
		QRYSE2->E2_NUM,;
		QRYSE2->E2_PARCELA,;
        QRYSE2->E2_PREFIXO,;
		QRYSE2->E2_TIPO,;
		QRYSE2->E2_FORNECE,;
		QRYSE2->E2_LOJA,;
		STOD(QRYSE2->E2_EMISSAO),;
		STOD(QRYSE2->E2_VENCTO),;
		STOD(QRYSE2->E2_VENCREA),;
        QRYSE2->E2_HIST,;
		QRYSE2->E2_VALOR,;
		.f.})
		
		
		QRYSE2->(Dbskip())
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
ฑฑบPrograma  VED334    บAutor  ณWillian Wamser    บ Data ณ  15/05/20      บฑฑ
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