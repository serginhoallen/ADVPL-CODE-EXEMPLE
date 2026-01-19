#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339      บAutor  Willian Wamser    บ Data ณ  27/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para apontamento dos projetos                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED339(lTlProdut)
	********************
	Local aCols:={}
	Local aColsItem:={}
	Local aHeader:= {}
	Local aHdrItem:={}

	Private oDlg
	Private oMarkProj
	Private oMarkItem
	Private cCodRecUsu:=""
	Private lEtpAberta:=.T. //variavel de controle para saber se o usuแrio usou a consulta de processos abertos ou a de projeto.
	Private lReadOnly:=.F.
	Private cCodProd:=""
	Private lUsAcTotal:=.F. //Variavel utilizada para ver se o usuแrio logado tem permissใo total na tela atrav้s do parโmetro VD_339ACGR.

	If(At(cValToChar(RetCodUsr()),AllTrim(SuperGetMV("VD_339ACGR",.F.,"/C/D/")))<>0)
		lUsAcTotal:=.T.
	EndIf

	If(lTlProdut=.T.)
		lReadOnly:=.T.
		DbSelectArea("SB1")
		cCodProd:=SB1->B1_COD
	EndIf

	If((Empty(U_339RcUsu(RetCodUsr()))).or.(U_339RcUsu(RetCodUsr())==""))
		Alert("Nใo existe um recurso vinculado ao seu usuแrio, por favor, verifique.")
		Return
	EndIf

	dbSelectArea("Z15")
	dbSelectArea("Z17")
	dbSelectArea("Z18")
	dbSelectArea("Z19")

	oMainWnd:ReadClientCoords()
	oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Apontamento de Projetos"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlg:lMaximized := .T.
	oDlg:lEscClose  := .F.

	//Pain้is
	oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
	oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1000,200,,)
	oPnlCab:Align := CONTROL_ALIGN_TOP

	oPnlCabBt := TPanel():New(nil,nil,,oPnlCab,,.T.,.F.,,,50,18,,)
	oPnlCabBt:Align:= CONTROL_ALIGN_BOTTOM

	oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1,1,,)
	oPnlRodape:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRdPeBt := TPanel():New(nil,nil,,oPnlRodape,,.T.,.F.,,,50,18,,)
	oPnlRdPeBt:Align:= CONTROL_ALIGN_BOTTOM

	//oPnlCab
	//Grade Projeto
	aHeader := fHeader(0)
	aCols:=fgetDadZ15(RetCodUsr(),1,cCodProd)

	oMarkProj :=MsNewGetDados():New(100,100,100,100,/*visualizacao*/,"AllwaysTrue","AllwaysTrue",,/*{'Z17_RECURS','Z17_ETAPA'}*/,,,,,,oPnlCab,aHeader,aCols)
	oMarkProj:oBrowse:blDblClick := {|| fDbClkOMrk()}
	oMarkProj:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	If(Len(oMarkProj:aCols)>1)
		oMarkProj:nAt:=1
	EndIf
	//oPnlCabBt

	oBotPesq  := TButton():New(001,02,"&Pesquisar Projeto"	,oPnlCabBt,{|| MsgRun("Aguarde, pesquisando Projeto...",,{||fPesqProj()} )}	,55,16,,,,.T.)
	oBotIncPro:= TButton():New(001,59,"Incluir Projeto",oPnlCabBt,{|| fbtnIncPro()},55,16,,,,.T.)
	oBotAltPro:= TButton():New(001,116,"Alterar Projeto",oPnlCabBt,{|| fbtnAltPro()},55,16,,,,.T.)
	oBotVisPro:= TButton():New(001,173,"Visualizar Projeto",oPnlCabBt,{|| fbtnVisPro()},55,16,,,,.T.)
	oBotAnxPro:= TButton():New(001,230,"Anexos Projeto",oPnlCabBt,{|| fbtnAnxPro()},55,16,,,,.T.)
	oBotHisPro:= TButton():New(001,287,"Hist. Projeto",oPnlCabBt,{|| fbtnHisPro()},55,16,,,,.T.)
	
	If(lReadOnly)
		oBotIncPro:Disable()
		oBotAltPro:Disable()
	EndIf

	//oPnlRodape
	//Grade Item
	aHdrItem := fHeader(1)
	nPosProj:=gdFieldPos("Z15_CODPRO" ,oMarkProj:aHeader)

	If(Len(oMarkProj:aCols)>0 .and.(oMarkProj:aCols[oMarkProj:nAt][nPosProj]<>"" .and. !Empty(oMarkProj:aCols[oMarkProj:nAt][nPosProj])) .and. (cCodProd<>"" .and. !Empty(cCodProd)))

		aColsItem:=fgetDadZ17(oMarkProj:aCols[oMarkProj:nAt][nPosProj],1)
	ElseIf (Empty(cCodProd))
		aColsItem:=fgetDadZ17(,1)
	EndIf

	oMarkItem :=MsNewGetDados():New(100,100,100,100,/*GD_UPDATE*/,"AllwaysTrue","AllwaysTrue",,/*{'Z17_RECURS','Z17_ETAPA'}*/,,,,,,oPnlRodape,aHdrItem,aColsItem)
	If(!lReadOnly)
		oMarkItem:oBrowse:blDblClick := {|| fDbClkItem() }
		oMarkItem:oBrowse:SetBlkBackColor({|| GETCLR(oMarkItem:aCols,oMarkItem:nAt)})
	EndIf
	oMarkItem:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	//oPnlRdPeBt
	oBotAtuali:= TButton():New(001,02,"Atualizar",oPnlRdPeBt,{|| MsgRun("Aguarde, atualizando registros da tela..",,{||fBtnAtuali()})},55,16,,,,.T.)
	oBotEtpPen:= TButton():New(001,59,"Etapas Pend.",oPnlRdPeBt,{|| MsgRun("Aguarde, obtendo os registros em aberto..",,{||fBtnEtpPen()})},55,16,,,,.T.)
	oBotStart:= TButton():New(001,116,"Iniciar",oPnlRdPeBt,{|| fBtnStart()},55,16,,,,.T.)
	oBotPause:= TButton():New(001,173,"Pausar",oPnlRdPeBt,{|| fBtnPause()},55,16,,,,.T.)
	oBotFinish:= TButton():New(001,230,"Finalizar",oPnlRdPeBt,{|| fBtnFinish()},55,16,,,,.T.)
	oBotReject:= TButton():New(001,287,"Rejeitar",oPnlRdPeBt,{|| fBtnReject()},55,16,,,,.T.)
	oBotAnxEta:= TButton():New(001,344,"Anexos Etapa",oPnlRdPeBt,{|| fbtnAnxEtp()},55,16,,,,.T.)
	oBotHisEta:= TButton():New(001,401,"Hist. Etapa",oPnlRdPeBt,{|| fbtnHisEtp()},55,16,,,,.T.)

	If(fValEtpIni())
		oBotStart:Disable()
		oBotPause:Enable()
		oBotFinish:Enable()
		oBotReject:Enable()

	Else
		oBotStart:Disable()
		oBotPause:Disable()
		oBotFinish:Disable()
		oBotReject:Disable()
	EndIf

	If(lReadOnly)
		oBotAtuali:Disable()
		oBotEtpPen:Disable()
		oBotStart:Disable()
		oBotPause:Disable()
		oBotFinish:Disable()
		oBotReject:Disable()
	EndIf

	Activate msDialog oDlg Centered //On Init fRefresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED334    บAutor  ณWillian Wamser    บ Data ณ  03/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do componente 		  บฑฑ
ฑฑบDesc.     ณoBotHisPro.										 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fbtnHisPro()

	Local nPosCodPro:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "Z15_CODPRO"})

	If(oMarkProj:nat>0)

		If(U_339CEZ19(oMarkProj:aCols[oMarkProj:nAt][nPosCodPro],,1))
			U_339HtZ19(,oMarkProj:aCols[oMarkProj:nAt][nPosCodPro],1)
		Else
			Aviso("Hist๓rico de Projeto","Este projeto nใo possui nenhum registro de hist๓rico.",{"Ok"})
		EndIf

	Else
		Aviso("Hist๓rico de Projeto","Por favor, selecione uma linha para abrir o hist๓rico de projeto desejada.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED334    บAutor  ณWillian Wamser    บ Data ณ  03/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se recurso do usuแrio logado aprova processos.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 339RcApr(cCodRecurs)

	Local lRetorno:=.F.

	DbSelectArea("AE8")
	DbSetOrder(1)
	DbSeek(xFilial("AE8")+AllTrim(cCodRecurs))

	lRetorno:= (AE8->AE8_APRPRO="1")
	DBCloseArea("AE8")


Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED334    บAutor  ณWillian Wamser    บ Data ณ  15/06/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa projeto na grade na grade do componente oMarkProj. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPesqProj()
	**************************
	Local cPesquisa := Space(200)

	Local nPosPed :=gdFieldPos("Z15_CODPRO" , oMarkProj:aHeader)
	
	Local aOpc 		:= {"3 - C๓d. Projeto","4 - Descri็ใo","9 - C๓d. Produto","10 - Desc. Produto"}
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
		If(cTmp=="3")

			nPos := aScan(oMarkProj:aCols , {|x| Upper(AllTrim(x[nPosPed])) == Upper(AllTrim(cPesquisa)) })

		ElseIf(cTmp=="4")

			nPos:=U_PsqArray(oMarkProj:aCols,VAL(cTmp),AllTrim(cPesquisa))

		ElseIf(cTmp=="9")
			nPos:=fPesqProd(UPPER(AllTrim(cPesquisa)),0)
		ElseIf(cTmp=="10")
			nPos:=fPesqProd(UPPER(AllTrim(cPesquisa)),1)
		EndIf

		If nPos<>0
			oMarkProj:oBrowse:nAt:=nPos
			oMarkProj:oBrowse:refresh()
		Else
			Aviso("Pesquisa","Nใo foi encontrado nenhum registro com o conte๚do pesquisado, por favor, verifique.",{"Ok"})
		Endif
	End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339     บAutor  Willian Wamser    บ Data ณ  07/07/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por pesquisar produto na grade oMarkProjบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPesqProd(xConteudo,nOpc)
	Local i:=1
	Local nPosPed :=gdFieldPos("Z15_CODPRO" , oMarkProj:aHeader)
	Local lAchou:=.F.
	Local nPos:=0

	While (i<=len(oMarkProj:aCols)) .and. (lAchou=.F.)
		If(fPesqZ20(oMarkProj:aCols[i][nPosPed],xConteudo,nOpc))
			lAchou:=.T.
		Endif
		i+=1
	EndDo
	If(lAchou)
		nPos:=i-1
	EndIf

Return nPos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339     บAutor  Willian Wamser    บ Data ณ  07/07/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por pesquisar produto na Z20010 por	  บฑฑ
ฑฑบDesc.     ณ projeto.													  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPesqZ20(cCodProj,xConteudo,nOpc)

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+= " SELECT "
	cQuery+= " 		Z20.Z20_CODPRO "
	cQuery+= " FROM "
	cQuery+= " 		"+RetSqlName("Z20")+" Z20 "

	cQuery+= " 			INNER JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_COD = Z20.Z20_PRODUT "
	cQuery+= " 				AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
	cQuery+= " 				AND SB1.D_E_L_E_T_ <> '*' "

	cQuery+= " WHERE "
	cQuery+= " 		Z20.D_E_L_E_T_<>'*' "
	cQuery+= " 		AND "
	cQuery+= " 		Z20.Z20_FILIAL='"+xFilial("Z20")+"' "
	cQuery+= " 		AND "
	cQuery+= " 		Z20.Z20_CODPRO='"+cCodProj+"' "
	cQuery+= " 		AND "

	If(nOpc=0)
		cQuery+= " 		Z20.Z20_PRODUT='"+xConteudo+"' "
	ElseIf(nOpc=1)
		cQuery+= " 		SB1.B1_DESC LIKE '%"+xConteudo+"%' "
	EndIf

	cQuery+= " ORDER BY Z20_CODPRO "

	If Select("QRYZ20") <> 0
		QRYZ20->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ20"

	If(QRYZ20->(!Eof()))
		lRetorno:=.T.
	EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339     บAutor  Willian Wamser    บ Data ณ  15/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do oBotVisPro.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnVisPro()

	Local nPosRecno:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "RECNO"})

	If(oMarkProj:nAt>0)
		U_VED338(,oMarkProj:aCols[oMarkProj:nAt][nPosRecno],2)
		If(!lReadOnly)
			fBtnAtuali()
		EndIf
	Else
		Alert("Por favor, selecione uma linha da grade de projetos para poder visualizar um projeto.")
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339     บAutor  Willian Wamser    บ Data ณ  10/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do oBotInProd.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnInProd()

	//Variaveis utilizadas no controle da MATA010 para incluir ou alterar
	PRIVATE INCLUI:=.T.
	PRIVATE ALTERA:=.F.

	A010INCLUI()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339     บAutor  Willian Wamser    บ Data ณ  10/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do oBotAltPro.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnAltPro()

	Local nPosRecno:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "RECNO"})
	Local nPosCodPro:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "Z15_CODPRO"})

	If(oMarkProj:nAt>0)
		If(U_339CsCoo(oMarkProj:aCols[oMarkProj:nAt][nPosCodPro]) .or. (lUsAcTotal))

			U_VED338(,oMarkProj:aCols[oMarkProj:nAt][nPosRecno],4)
			fBtnAtuali()

		Else
			Alert("O recurso do seu usuแrio nใo ้ o coordenador deste projeto, entre em contato com o coordenador do projeto para realizar as altera็๕es que voc๊ necessita.")
		EndIf
	Else
		Alert("Por favor, selecione uma linha da grade de projetos para poder editar um projeto.")
	EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339     บAutor  Willian Wamser    บ Data ณ  10/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do oBotIncPro.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnIncPro()
	U_VED338(,,3)
	fBtnAtuali()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339     บAutor  Willian Wamser    บ Data ณ  08/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotReject.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnReject()

	Local nPosCodPro:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "Z15_CODPRO"})

	If(!fValExcPro(fRegMarc())) //Se retornou true quer dizer que nใo ้ recurso e nem coordenador, entใo nใo pode executar.
		fTlRejSeq(fRegMarc())
	EndIf

	fgetDadZ15(RetCodUsr(),0)//atualiza grade de projetos

	If(lEtpAberta)
		fgetDadZ17(,0)
	Else
		fgetDadZ17(oMarkProj:aCols[oMarkProj:nAt][nPosCodPro],0)
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339     บAutor  Willian Wamser    บ Data ณ  08/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por criar tela de sele็ใo de sequencia  บฑฑ
ฑฑบDesc.     ณ para voltar na rejei็ใo do processo.						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTlRejSeq(aItens)

	Local aItensSeq:={}

	Private oDlgRej
	Private cMemObs:=""
	Private cComboSeq:=""
	Private oCbxSeq

	oMainWnd:ReadClientCoords()
	oDlgRej := MsDialog():New(1,1,300/*altura */,600/*largura */,OemToAnsi("Rejei็ใo de Processo"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlgRej:lMaximized := .F.
	oDlgRej:lEscClose  := .F.

	//Pain้is
	oPnlTot := TPanel():New(nil,nil,,oDlgRej,,.T.,.F.,,,600/*Largura */,300/*Altura */,,)
	oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,280,,)
	oPnlCab:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,20,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	//Campos
	aItensSeq:=fBuscaSeq(aItens[Len(aItens)][1],aItens[Len(aItens)][4])
	oCbxSeq := TComboBox():New(01,05,bSetGet(cComboSeq), aItensSeq,293,20,oPnlCab,,/*OnChange*/,,,,.T.,,,,,,,,,,"Sequ๊ncia",1)
	oCbxSeq:lEditable:=.F. //Combobox como nใo editavel
	oCbxSeq:nAt:=Len(aItensSeq)//posiciono sempre na sequencia anterior.
	oCbxSeq:Refresh()

	oMemoObs := tMultiget():new(25,05,bSetGet(cMemObs),oPnlCab,292,96,,,,,,.T.,,,,,,.F.,,,,,,'Motivo',1)

	//Bot๕es
	oBotEfeRej := TButton():New(02,242,"&Efetuar Rejei็ใo",oPnlRodape,{|| fBtnEfeRej(aItens) },55,16,,,,.T.)

	Activate msDialog oDlgRej Centered

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339     บAutor  Willian Wamser    บ Data ณ  08/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evendo onClick do componente 	  บฑฑ
ฑฑบDesc.     ณ oBotEfeRej.												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fBtnEfeRej(aItens)
	If (oCbxSeq:Nat>0)
		If (!Empty(cMemObs))
			If(Len(cMemObs)>250)
				Alert("O motivo deverแ ser de no mแximo 250 caracteres (Letras e espa็os). Voc๊ usou "+cValToChar(Len(AllTrim(cMemObs)))+" caracteres.")
			Else
				If(Aviso("Rejeitar","Deseja realmente rejeitar e voltar ao processo de sequ๊ncia "+StrTran(oCbxSeq:aItems[oCbxSeq:Nat],'=',' - ')+"?",{"Sim","Nใo"})=1)

				If((SubStr(oCbxSeq:aItems[oCbxSeq:Nat],1,At("=",oCbxSeq:aItems[oCbxSeq:Nat])-1))=="" .or. (AllTrim(aItens[len(aItens)][4])==""))
					MsgRun("Aguarde, rejeitando processos..",,{||fRejProces(aItens,cMemObs,oCbxSeq:aItems[oCbxSeq:Nat],1)})
				Else
					MsgRun("Aguarde, rejeitando processos..",,{||fRejProces(aItens,cMemObs,oCbxSeq:aItems[oCbxSeq:Nat],0)})
				EndIf
				
				Close(oDlgRej)
				oBotStart:Disable()
				oBotPause:Disable()
				oBotFinish:Disable()
				oBotReject:Disable()
			EndIf
		EndIf
	Else
		Aviso("Rejeitar","Por favor, preencha o campo motivo.",{"Ok"})
		oMemoObs:SetFocus()
	EndIf
Else
	Aviso("Rejeitar","Por favor, preencha o campo sequ๊ncia.",{"Ok"})
	oCbxSeq:SetFocus()
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339     บAutor  Willian Wamser    บ Data ณ  08/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por rejeitar o processo e voltar ao 	  บฑฑ
ฑฑบDesc.     ณ processo definido pelo usuแrio.						 	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRejProces(aItens,cMotivo,cPrimReg,nOpc)

	Local i:=1
	Local cUpdate:=""
	Local nStatusDel:=0
	Local cUltReg:=aItens[len(aItens)][4]
	Local cCodProj:=aItens[len(aItens)][1]
	Local cQuery:=""
	Local lErro:=.F.
	Local cUsuNome:=""
	
	cUsuNome:=UsrRetName(RetCodUsr())

	If(nOpc=1)

		cPrimReg:=SubStr(cPrimReg,At("*",cPrimReg)+1,8)
		cUltReg:=aItens[len(aItens)][2]
	Else
		cPrimReg:=SubStr(oCbxSeq:aItems[oCbxSeq:Nat],1,At("=",oCbxSeq:aItems[oCbxSeq:Nat])-1)
	EndIf

	//Fecho os registros que estavam iniciados na Z19
	While(i<=len(aItens))

		DbSelectArea('Z19')
		Z19->(DbGoTo(aItens[i][3]))

		If(Empty(Z19->Z19_DTFIM).and.(Z19->Z19_HRFIM<>'' .or. Empty(Z19->Z19_HRFIM)))
			Reclock("Z19" , .F.)
			Z19->Z19_DTFIM:=Date()
			Z19->Z19_HRFIM:=SubStr(Time(),1,5)
			Z19->Z19_OBS2:=cMotivo
			Z19->Z19_DTALTE:=Date()
			Z19->Z19_HRALTE:=Time()
			Z19->Z19_NUSUAL:=cUsuNome 
			Z19->Z19_REJEIT:='1'
			Z19->(MSUnlock())
		EndIf
		i+=1

	EndDo

	//Realizo o update abrindo os processos at้ o processo escolhido pelo usuแrio.
	cUpdate+=" UPDATE "
	cUpdate+=" 	"+RetSqlName("Z17")+" "
	cUpdate+=" SET "
	cUpdate+=" 	Z17_STATUS=0, "
	cUpdate+=" 	Z17_DTALTE ='"+DTOS(Date())+"', "
	cUpdate+=" 	Z17_HRALTE='"+Time()+"', "
	cUpdate+=" 	Z17_NUSUAL='"+UsrRetName(RetCodUsr())+"' "
	cUpdate+=" WHERE "
	cUpdate+=" 	Z17_CODPRO='"+cCodProj+"' "
	cUpdate+=" 	AND "
	If(nOpc=1)
		cUpdate+=" 	Z17_IDENTI IN ('"+cPrimReg+"','"+cUltReg+"') "
	Else
		cUpdate+=" 	CAST(Z17_SEQUEN AS INT) BETWEEN "+cPrimReg+" AND "+cUltReg+" "
	EndIf
	cUpdate+=" 	AND "
	cUpdate+=" 	D_E_L_E_T_<>'*' "
	cUpdate+=" 	AND "
	cUpdate+=" 	Z17_FILIAL='"+xFilial("Z17")+"' "

	nStatusDel := TCSqlExec(cUpdate)

	if (nStatusDel < 0)
		//conout("TCSQLError() " + TCSQLError())
		FWLogMsg("INFO", /*cTransactionId*/, "VED339", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	Else
		fAtzStsZ17(cCodProj,aItens[len(aItens)][2],4)
	endif

	fAtzDtPrev(cCodProj,nOpc)
	fWfRejProc(cCodProj,cUltReg,cPrimReg,cMotivo,nOpc)	//WORKFLOW DE REABRIR PROCESSO

	//Consulta para verificar se tem sub projeto em alguma dos processos que foram reabertos.
	cQuery+=" 	SELECT "
	cQuery+="	 	Z17_COSUPR, "
	cQuery+="	 	Z17_SEQUEN "
	cQuery+=" 	FROM "
	cQuery+=" 	"+RetSqlName("Z17")+" "
	cQuery+=" 	WHERE "
	cQuery+=" 		Z17_CODPRO='"+cCodProj+"' "
	cQuery+=" 		AND "
	If(nOpc=1)
		cQuery+=" 	Z17_IDENTI IN ("+cPrimReg+","+cUltReg+") "
	Else
		cQuery+=" 		CAST(Z17_SEQUEN AS INT) BETWEEN "+cPrimReg+" AND "+cUltReg+" "
	EndIf
	cQuery+=" 		AND "
	cQuery+=" 		D_E_L_E_T_<>'*' "
	cQuery+=" 		AND "
	cQuery+=" 		Z17_FILIAL='"+xFilial("Z17")+"' "
	cQuery+=" 		AND "
	cQuery+="	 	Z17_COSUPR IS NOT NULL "
	cQuery+=" 	ORDER BY "
	cQuery+=" 		Z17_SEQUEN "

	If Select("QRYZ17REJ") <> 0
		QRYZ17REJ->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17REJ"

	While QRYZ17REJ->(!Eof() .and. lErro=.F.)

		If(!Empty(QRYZ17REJ->Z17_COSUPR).and.(AllTrim(QRYZ17REJ->Z17_COSUPR)<>""))
			fAbrSubPro(QRYZ17REJ->Z17_COSUPR)
			fRejSubPro(QRYZ17REJ->Z17_COSUPR)
			fAtzDtPrev(QRYZ17REJ->Z17_COSUPR,0)
		EndIf
		QRYZ17REJ->(DBSkip())
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  09/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que faz update e reabre um projeto ou sub projeto. บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRejSubPro(cCodProj)

	Local cUpdate:=""
	Local nStatusDel:=0

	cUpdate+=" UPDATE "
	cUpdate+=" 	"+RetSqlName("Z17")+" "
	cUpdate+=" SET "
	cUpdate+=" 	Z17_STATUS=0, "
	cUpdate+=" 	Z17_DTALTE ='"+DTOS(Date())+"', "
	cUpdate+=" 	Z17_HRALTE='"+Time()+"', "
	cUpdate+=" 	Z17_NUSUAL='"+UsrRetName(RetCodUsr())+"' "
	cUpdate+=" WHERE "
	cUpdate+=" 	Z17_CODPRO='"+cCodProj+"' "
	cUpdate+=" 	AND "
	cUpdate+=" 	D_E_L_E_T_<>'*' "
	cUpdate+=" 	AND "
	cUpdate+=" 	Z17_FILIAL='"+xFilial("Z17")+"' "

	nStatusDel := TCSqlExec(cUpdate)

	if (nStatusDel < 0)
		FWLogMsg("INFO", /*cTransactionId*/, "VED339", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	Else
		fAtzStsZ15(cCodProj,0)
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  09/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por verificar se existe registro na Z17 บฑฑ
ฑฑบDesc.     ณ se o projeto passado por parโmetro esta presente em 		  บฑฑ
ฑฑบDesc.     ณ algum sub projeto, se tiver abre aquelas etapas.			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAbrSubPro(cCodProj)

	Local cQuery:=""
	
	/*
	0 - Aberto
	1 - Encerrado
	2 - Cancelado
	*/

	cQuery+= "SELECT "
	cQuery+= "	Z17.Z17_CODPRO, "
	cQuery+= "	Z15.Z15_DESCRI, "
	cQuery+= "	Z17.Z17_IDENTI, "
	cQuery+= "	Z17.Z17_SEQUEN "
	cQuery+= "FROM "
	cQuery+= "	"+RetSqlName("Z17")+" Z17 "
	cQuery+= " 	INNER JOIN "+RetSqlName("Z15")+" Z15 ON "
	cQuery+= " 		Z15.Z15_CODPRO=Z17.Z17_CODPRO AND Z15.Z15_FILIAL = '"+xFilial("Z15")+"' AND Z15.D_E_L_E_T_<>'*' AND Z15.Z15_MODELO = 0 AND Z15.Z15_STATUS = 0 "
	cQuery+= "WHERE "
	cQuery+= "	Z17.Z17_COSUPR = '"+cCodProj+"' "
	cQuery+= "	AND "
	cQuery+= "	Z17.D_E_L_E_T_<>'*' "
	cQuery+= "	AND "
	cQuery+= "	Z17.Z17_FILIAL = '"+xFilial("Z17")+"' "
	cQuery+= "	AND "
	cQuery+= "	Z17.Z17_STATUS = 3 "

	If Select("QYZ17ABR") <> 0
		QYZ17ABR->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QYZ17ABR"

	While(QYZ17ABR->(!Eof()))

		
		fAtzStsZ17(QYZ17ABR->Z17_CODPRO,QYZ17ABR->Z17_IDENTI,0)
		
		QYZ17ABR->(Dbskip())

	EndDo

Return //lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  08/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criar workflow de rejei็ใo de etapa.				  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fWfRejProc(cCodProj,cUltReg,cPrimReg,cMotivo,nOpc)

	Local aDados:={}
	Local aDadosCoo:={}
	Local cQuery:=""
	Local cDescProj:=""

	cQuery+= " SELECT TOP 1 "
	cQuery+= " 	AE8.AE8_EMAIL, "
	cQuery+= " 	AE8.AE8_USER, "
	cQuery+= " 	Z15.Z15_DESCRI, "
	cQuery+= " 	AE82.AE8_EMAIL USR_EMAIL, "
	cQuery+= " 	AE82.AE8_USER USR_COORDE "
	cQuery+= " FROM "
	cQuery+= " 	"+RetSqlName("Z19")+" Z19 "

	cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE8 ON "
	cQuery+=" 		AE8.AE8_RECURS=Z19.Z19_RECURS AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "

	cQuery+=" 	INNER JOIN "+RetSqlName("Z15")+" Z15 ON "
	cQuery+=" 		Z15.Z15_CODPRO=Z19.Z19_CODPRO AND Z15.Z15_FILIAL = '"+xFilial("Z15")+"' AND Z15.D_E_L_E_T_<>'*' AND Z15.Z15_MODELO = 0	"

	cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE82 ON "
	cQuery+=" 		AE82.AE8_RECURS=Z15.Z15_COORDE AND AE82.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE82.D_E_L_E_T_<>'*' "

	cQuery+= " WHERE "
	cQuery+= " 	Z19.Z19_IDEETA = ( "
	cQuery+= " 		SELECT  "
	cQuery+= " 			Z17.Z17_IDENTI "
	cQuery+= " 		FROM "
	cQuery+= " 			"+RetSqlName("Z17")+" Z17 "
	cQuery+= " 		WHERE "
	cQuery+= " 			Z17.Z17_CODPRO='"+cCodProj+"' "
	cQuery+= " 			AND "

	If(nOpc=1)
		cQuery+= " 			Z17.Z17_IDENTI = '"+cPrimReg+"' "
	Else
		cQuery+= " 			Z17.Z17_SEQUEN = '"+cPrimReg+"' "
	EndIf

	cQuery+= " 			AND "
	cQuery+= " 			Z17.Z17_FILIAL = '"+xFilial("Z17")+"' "
	cQuery+= " 			AND "
	cQuery+= " 			Z17.D_E_L_E_T_<>'*' "
	cQuery+= " 		) "
	cQuery+= " 	AND "
	cQuery+= " 	Z19.D_E_L_E_T_<>'*' "
	cQuery+= " 	AND "
	cQuery+= " 	Z19.Z19_FILIAL='"+xFilial("Z19")+"' "
	cQuery+= " ORDER BY "
	cQuery+= " 	Z19.R_E_C_N_O_ DESC "

	If Select("QRYZ19WF") <> 0
		QRYZ19WF->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ19WF"

	If (QRYZ19WF->(!Eof()))

		cDescProj:=Lower(AllTrim(QRYZ19WF->Z15_DESCRI))

		If(nOpc=1)
			AAdd(aDados,{"tipo","n๚mero"})
		Else
			AAdd(aDados,{"tipo","sequ๊ncia"})
		EndIf
		AAdd(aDados,{"projeto",cCodProj})
		AAdd(aDados,{"descriprj",cDescProj})
		AAdd(aDados,{"seqetp",AllTrim(cUltReg)})
		AAdd(aDados,{"seqetpant",AllTrim(cPrimReg)})
		AAdd(aDados,{"motivo",AllTrim(cMotivo)})

		aDadosCoo:=aDados

		//workflow para usuแrio normal
		AAdd(aDados,{"usuario",Lower(AllTrim(UsrRetName(QRYZ19WF->AE8_USER)))})
		U_WorkFlow("Projeto: "+cCodProj+" - "+cDescProj,QRYZ19WF->AE8_EMAIL,"WFPRCRJPRJ",aDados)

		//workflow para coordenador
		AAdd(aDadosCoo,{"usuario",Lower(AllTrim(UsrRetName(QRYZ19WF->USR_COORDE)))})
		U_WorkFlow("Projeto: "+cCodProj+" - "+cDescProj,QRYZ19WF->USR_EMAIL,"WFPRCRJCOO",aDadosCoo)
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339     บAutor  Willian Wamser    บ Data ณ  08/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna um array das sequencias do projeto em	  บฑฑ
ฑฑบDesc.     ณ em um array.												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBuscaSeq (cCodProj,cSequencia)
	Local cQuery:=""
	Local aRetorno:={}

	cQuery+=" SELECT "
	cQuery+=" 	Z17.Z17_SEQUEN, "
	cQuery+=" 	Z16_DESCRI, "
	cQuery+=" 	Z17_IDENTI "
	cQuery+=" FROM "
	cQuery+=" "+RetSqlName("Z17")+" Z17"

	cQuery+=" 	INNER JOIN "+RetSqlName("Z16")+" Z16 ON "
	cQuery+=" 		Z16.Z16_CODIGO=Z17.Z17_ETAPA AND Z16.Z16_FILIAL = '"+xFilial("Z16")+"' AND Z16.D_E_L_E_T_<>'*' "

	cQuery+=" WHERE "
	cQuery+=" 	Z17.Z17_CODPRO='"+cCodProj+"' "

	If(!Empty(cSequencia).and. cSequencia<>'')
		cQuery+=" 	AND "
		cQuery+=" 	CAST(Z17.Z17_SEQUEN AS INT)<"+cSequencia+" "
	EndIf

	cQuery+=" 	AND "
	cQuery+=" 	Z17.D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.Z17_FILIAL='"+xFilial("Z17")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.Z17_STATUS=3 "
	cQuery+=" ORDER BY 1 "

	If Select("QRYSEQ") <> 0
		QRYSEQ->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QRYSEQ",.T.,.F.)

	While QRYSEQ->(!Eof())

		AAdd(aRetorno,AllTrim(QRYSEQ->Z17_SEQUEN)+"="+AllTrim(QRYSEQ->Z16_DESCRI)+" *"+AllTrim(QRYSEQ->Z17_IDENTI))
		QRYSEQ->(DBSkip())
	EndDo

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339     บAutor  Willian Wamser    บ Data ณ  03/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotHisEta.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnHisEtp()

	Local nPosCodPro:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_CODPRO"})
	Local nPosIdeEta:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_IDENTI"})

	If(oMarkItem:nat>0)
		If(U_339CEZ19(oMarkItem:aCols[oMarkItem:nAt][nPosCodPro],oMarkItem:aCols[oMarkItem:nAt][nPosIdeEta],0))
			U_339HtZ19(oMarkItem:aCols[oMarkItem:nat][nPosIdeEta],,0)
		Else
			Aviso("Hist๓rico de Etapa","Este processo nใo possui nenhum registro de hist๓rico.",{"Ok"})
		EndIf
	Else
		Aviso("Hist๓rico de Etapa","Por favor, selecione uma linha para abrir o hist๓rico da etapa desejada.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339     บAutor  Willian Wamser    บ Data ณ  04/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por verificar se tem registro da Z19	  บฑฑ
ฑฑบDesc.     ณ para o c๓digo de identifica็ใo da etapa.					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 339CEZ19(cCodProj,cIdeEtapa,nOpc)

	Local lRetorno:=.F.

	DbSelectArea("Z19")

	If(nOpc=0)
		lRetorno:=DBSeek(xFilial("Z19")+cCodProj+cIdeEtapa)
	ElseIf(nOpc=1)
		lRetorno:=DBSeek(xFilial("Z19")+cCodProj)
	EndIf

	DBCloseArea("Z19")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339      บAutor  Willian Wamser    บ Data ณ  03/06/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por criar a tela de Hist๓rico de		  บฑฑ
ฑฑบDesc.     ณ observa็๕es.												  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 339HtZ19(cIdeEtapa,cCodProj,nOpc)

	Local aHeader   	:= {}
	Local aCols 		:= {}
	Local cNomeTela:=""

	Private oDlgHisZ19
	Private lConfirma:=.F.

	If(nOpc=0)
		cNomeTela:="Hist๓rico do processo: "+cIdeEtapa
	ElseIf(nOpc=1)
		cNomeTela:="Hist๓rico do projeto: "+cCodProj
	EndIf
	
	oMainWnd:ReadClientCoords()
	oDlgHisZ19 := MsDialog():New(1,1,450,900,OemToAnsi(cNomeTela),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlgHisZ19:lMaximized := .F.
	
	oPnlCab := TPanel():New(nil,nil,,oDlgHisZ19,,.T.,.F.,,,1,1,,)
	oPnlCab:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oDlgHisZ19,,.T.,.F.,,,50,18,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	aHeader:=fHdrHisZ19()
	aCols:= fgetDadZ19(cIdeEtapa,cCodProj,nOpc)

	oMarkHisZ19 :=MsNewGetDados():New(100,100,100,100,/*GD_UPDATE*/,"AllwaysTrue","AllwaysTrue",,/*{}*/,,,,,,oPnlCab,aHeader,aCols,/*{||U_VD334ALT()}*/)
	oMarkHisZ19:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oMarkHisZ19:oBrowse:SetBlkBackColor({|| GETCLRHE(oMarkHisZ19:aCols,oMarkHisZ19:nAt)})

	oBotFechar:= TButton():New(001,395,"&Fechar",oPnlRodape,{|| Close(oDlgHisZ19)},55,16,,,,.T.)

	ACTIVATE DIALOG oDlgHisZ19 CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339      บAutor  Willian Wamser    บ Data ณ  03/06/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados na Z19010.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ19(cIdeEtapa,cCodProj,nOpc)

	Local cQuery:=""
	Local aItens:={}
	Local cTpTotal:=""
	Local cAprovado:=""

	cQuery+=" SELECT "
	cQuery+=" 	Z19.Z19_DTINI, "
	cQuery+=" 	Z19.Z19_HRINI, "
	cQuery+=" 	Z19.Z19_DTFIM, "
	cQuery+=" 	Z19.Z19_HRFIM, "
	cQuery+=" 	REPLACE(ISNULL(CONVERT(VARCHAR(1024),CONVERT(VARBINARY(1024),Z19_OBS2)),''),CHAR(13) + Char(10) ,' ') AS Z19_OBS2, "
	cQuery+=" 	Z19.R_E_C_N_O_ RECNO, "
	cQuery+=" 	Z19.Z19_RECURS, "
	cQuery+=" 	AE8.AE8_DESCRI, "
	cQuery+=" 	Z19.Z19_REJEIT, "
	cQuery+=" 	Z19.Z19_APROVA, "
	cQuery+=" 	Z16.Z16_DESCRI, "
	cQuery+=" 	Z17.Z17_SEQUEN "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z19")+" Z19 "

	cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE8 ON "
	cQuery+=" 		AE8.AE8_RECURS=Z19.Z19_RECURS AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "

	cQuery+=" 	INNER JOIN "+RetSqlName("Z17")+" Z17 ON "
	cQuery+=" 		Z17.Z17_IDENTI=Z19.Z19_IDEETA AND Z17.Z17_CODPRO=Z19.Z19_CODPRO AND Z17.Z17_FILIAL = '"+xFilial("Z17")+"' AND Z17.D_E_L_E_T_<>'*' "

	cQuery+=" 	INNER JOIN "+RetSqlName("Z16")+" Z16 ON "
	cQuery+=" 		Z16.Z16_CODIGO=Z17.Z17_ETAPA AND Z16.Z16_FILIAL = '"+xFilial("Z16")+"' AND Z16.D_E_L_E_T_<>'*' "

	cQuery+=" WHERE "
	If(nOpc=0)
		cQuery+=" 	Z19.Z19_IDEETA='"+cIdeEtapa+"' "
	ElseIf(nOpc=1)
		cQuery+=" 	Z19.Z19_CODPRO='"+cCodProj+"' "
	EndIf
	cQuery+=" 	AND	"
	cQuery+=" 	Z19.D_E_L_E_T_<>'*'	"
	cQuery+=" 	AND	"
	cQuery+=" 	Z19.Z19_FILIAL='"+xFilial("Z19")+"'	"
	cQuery+=" ORDER BY "
	cQuery+=" 	CAST(Z17.Z17_SEQUEN as INT),Z16.Z16_DESCRI,Z19.R_E_C_N_O_ "

	If Select("QRYZ19") <> 0
		QRYZ19->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ19"

	While QRYZ19->(!Eof())

		If(!Empty(QRYZ19->Z19_HRFIM).and.!Empty(QRYZ19->Z19_HRINI))
			cTpTotal:=U_fMascHr(SubHoras(QRYZ19->Z19_HRFIM,QRYZ19->Z19_HRINI))
		Else
			cTpTotal:="Em andamento.."
		EndIf

		If(QRYZ19->Z19_APROVA="-1")
			cAprovado:="Nใo Utilizado"
		ElseIf(QRYZ19->Z19_APROVA="0")
			cAprovado:="Nใo"
		ElseIf(QRYZ19->Z19_APROVA="1")
			cAprovado:="Sim"
		EndIf

		aadd(aItens,{STOD(QRYZ19->Z19_DTINI),QRYZ19->Z19_HRINI,STOD(QRYZ19->Z19_DTFIM),QRYZ19->Z19_HRFIM,cTpTotal,QRYZ19->Z17_SEQUEN,QRYZ19->Z16_DESCRI,QRYZ19->Z19_OBS2,QRYZ19->Z19_RECURS,QRYZ19->AE8_DESCRI,QRYZ19->RECNO,cAprovado,QRYZ19->Z19_REJEIT,.F.})

		QRYZ19->(Dbskip())
	End

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339    บAutor  Willian Wamser    บ Data ณ  22/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para colorir a grade de hist๓rico de etapas.         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GETCLRHE(aCols,nLinha) // controla as cores da linha

	Local nRet:=0

	Local nPosRecurs:= aScan(oMarkHisZ19:aHeader,{|x| AllTrim(x[2]) == "Z19_REJEIT"})

	if (aCols[nLinha][nPosRecurs]='1')
		nRet:= RGB(255,0,0) //VERMELHO CLARO
	Else
		nRet:= RGB(220,220,220) //CINZA CLARO
	EndIf

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339     บAutor  Willian Wamser    บ Data ณ  03/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMarkHisZ19.                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHdrHisZ19()
	*************************
	Local aHdr := {}

	SX3->(DbSetOrder(2))
	
	/*
	SX3->(dbSeek("Z19_DTINI"))
	Aadd(aHdr,{"Data Inํcio" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z19_DTINI",4,"Data Inํcio")

	/*
	SX3->(dbSeek("Z19_HRINI"))
	Aadd(aHdr,{"Hora Inํcio" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z19_HRINI",4,"Hora Inํcio")

	/*
	SX3->(dbSeek("Z19_DTFIM"))
	Aadd(aHdr,{"Data Fim" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z19_DTFIM",4,"Data Fim")

	/*
	SX3->(dbSeek("Z19_HRFIM"))
	Aadd(aHdr,{"Hora Fim" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z19_HRFIM",4,"Hora Fim")

	Aadd(aHdr,{"Tempo Total","TEMPOTOTAL", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

	/*
	SX3->(dbSeek("Z17_SEQUEN"))
	Aadd(aHdr,{"Seq." , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO   , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z17_SEQUEN",4,"Seq.")

	/*
	SX3->(dbSeek("Z16_DESCRI"))
	Aadd(aHdr,{"Etapa" , SX3->X3_CAMPO , SX3->X3_PICTURE , 87  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z16_DESCRI",4,"Etapa")

	/*
	SX3->(dbSeek("Z19_OBS2"))
	Aadd(aHdr,{"Observa็ใo" , SX3->X3_CAMPO , SX3->X3_PICTURE , 87  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z19_OBS2",4,"Observa็ใo")
	
	/*
	SX3->(dbSeek("Z19_RECURS"))
	Aadd(aHdr,{"C๓d. Recurso" , SX3->X3_CAMPO , SX3->X3_PICTURE ,SX3->X3_TAMANHO, SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z19_RECURS",4,"C๓d. Recurso")

	/*
	SX3->(dbSeek("ZE8_DESCRI"))
	Aadd(aHdr,{"Nome Recurso" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"ZE8_DESCRI",4,"Nome Recurso")

	Aadd(aHdr,{"Registro","RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

	Aadd(aHdr,{"Aprovado","Z19_APROVA", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

	Aadd(aHdr,{"Rejei็ใo","Z19_REJEIT", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  03/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotAnxPro.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnAnxPro()

	Local nPosProj	:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "Z15_CODPRO"})

	If(oMarkProj:nat>0)
		U_338TlAne(oMarkProj:aCols[oMarkProj:nat][nPosProj],"")
	Else
		Aviso("Anexo Projeto","Por favor, selecione uma linha para abrir os anexos do projeto.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED338     บAutor  Willian Wamser    บ Data ณ  03/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotAnxEta.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnAnxEtp()

	Local nPosProj	:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_CODPRO"})
	Local nPosIdeEta:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_IDENTI"})

	If(oMarkItem:nat>0)
		U_338TlAne(oMarkItem:aCols[oMarkItem:nat][nPosProj],oMarkItem:aCols[oMarkItem:nat][nPosIdeEta])
	Else
		Aviso("Anexo Etapa","Por favor, selecione uma linha para abrir os anexos da etapa.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  02/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evento do componente oBotAtuali.			  	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnAtuali()

	fgetDadZ15(RetCodUsr(),0)//atualiza grade de projetos

	If(lEtpAberta)
		fgetDadZ17(,0)
	Else
		fgetDadZ17(oMarkProj:aCols[oMarkProj:nAt][nPosProj],0)
	EndIf

	If(fValEtpIni())
		oBotStart:Disable()
		oBotPause:Enable()
		oBotFinish:Enable()

	Else
		oBotStart:Disable()
		oBotPause:Disable()
		oBotFinish:Disable()
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  01/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evento do componente oBotEtpPen.			  	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnEtpPen()
	fgetDadZ15(RetCodUsr(),0)//atualiza grade de projetos
	fgetDadZ17(,0)
	If(fValEtpIni())
		oBotStart:Disable()
		oBotPause:Enable()
		oBotFinish:Enable()

	Else
		oBotStart:Disable()
		oBotPause:Disable()
		oBotFinish:Disable()
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  05/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que valida se algum dos itens nใo pode ser operado. บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValExcPro(aItens)

	Local i:=1
	Local lErro:=.F.
	Local cCdUsuario:=""
	
	cCdUsuario:=RetCodUsr()

	While (i<=Len(aItens) .and.(lErro=.F.))
		If(!lUsAcTotal)
			If((!U_339CsCoo(aItens[i][1])).and.(AllTrim(aItens[i][5])<>AllTrim(U_339RcUsu(cCdUsuario))))
				Alert("Nใo ้ possivel executar a a็ใo no processo de sequ๊ncia "+AllTrim(aItens[i][4])+" pois voc๊ nใo ้ o recurso do processo e nem o coordenador.")
				lErro:=.T.
			EndIf
		EndIf
		i+=1
	EndDo

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evento do componente oBotStart.			  	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnStart()

	Local nPosProj:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "Z15_CODPRO"})
	Local lErro:=.F.

	If(!fValExcPro(fRegMarc())) //Se retornou true quer dizer que nใo ้ recurso e nem coordenador, entใo nใo pode executar.
		If(!fVlProcAnt(fRegMarc()))

			If(!fValEtpIni())

				MsgRun("Aguarde, iniciando processos..",,{||lErro:=fIniciaZ19(fRegMarc())})
				If(!lErro)
					Aviso("Iniciar","Processos iniciados!",{"Ok"})
				EndIf
				fgetDadZ15(RetCodUsr(),0)//atualiza grade de projetos

				If(lEtpAberta)
					fgetDadZ17(,0)
				Else
					fgetDadZ17(oMarkProj:aCols[oMarkProj:nAt][nPosProj],0)
				EndIf
			Else
				Alert("Por favor, termine os processos iniciados para poder iniciar outros.")
			EndIf

			If(fValEtpIni() .and. !lErro)
				oBotStart:Disable()
				oBotPause:Enable()
				oBotFinish:Enable()
				oBotReject:Enable()
			EndIf
		EndIf
	Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  02/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna situa็ใo do processo repassado por	  บฑฑ
ฑฑบDesc.     ณ parโmetro da Z17.			 							  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetProIni(cCodProj,cIdeEtapa)

	Local nRetorno:=0

	DbSelectArea("Z17")
	DBSeek(xFilial("Z17")+cCodProj+cIdeEtapa)

	nRetorno:=Z17->Z17_STATUS

	DBCloseArea("Z17")

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  01/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que valida etapas anteriores a selecionada		  บฑฑ
ฑฑบDesc.     ณ para ver se foram encerradas.   							  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVlProcAnt (aItens)

	Local i:= 1
	Local cQuery:=""
	Local lRetorno:=.F.

	While(i<=Len(aItens).and.lRetorno=.F.)

		If(fValSegSeq(aItens[i][1],aItens[i][2]))

			cQuery+=" SELECT "
			cQuery+=" 	Z17_SEQUEN "
			cQuery+=" FROM "
			cQuery+=" 	"+RetSqlName("Z17")+" "
			cQuery+=" WHERE "
			cQuery+=" 	Z17_CODPRO = '"+aItens[i][1]+"'  "
			cQuery+=" 	AND "
			cQuery+=" 	Z17_SEQUEN < "+aItens[i][4]+" "
			cQuery+=" 	AND "
			cQuery+=" 	Z17_SEQUEN > 0 "
			cQuery+=" 	AND "
			cQuery+=" 	Z17_STATUS<>'3' "
			cQuery+=" 	AND "
			cQuery+=" 	D_E_L_E_T_<>'*' "
			cQuery+=" 	AND "
			cQuery+=" 	Z17_FILIAL='"+xFilial("Z17")+"' "

			If Select("QRYZ17") <> 0
				QRYZ17->(dbCloseArea())
			End

			cQuery := ChangeQuery(cQuery)
			TCQUERY cQuery NEW ALIAS "QRYZ17"

			lRetorno:=QRYZ17->(!Eof())

		EndIf

		i+=1

	EndDo

	If(lRetorno)
		Alert("O processo de sequ๊ncia "+AllTrim(aItens[i-1][4])+" do projeto de c๓digo "+AllTrim(aItens[i-1][1])+" tem etapas anteriores เ selecionada em aberto, por favor verifique.")
	EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  23/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna se a etapa selecionada segue sequ๊ncia  บฑฑ
ฑฑบDesc.     ณ ou nใo.													  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValSegSeq(cCodProj,cIdenti)

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+=" SELECT "
	cQuery+=" 	Z17_SEGSEQ "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z17")+" "
	cQuery+=" WHERE "
	cQuery+=" 	Z17_CODPRO = '"+cCodProj+"'  "
	cQuery+=" 	AND "
	cQuery+=" 	Z17_IDENTI = '"+cIdenti+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17_FILIAL='"+xFilial("Z17")+"' "

	If Select("QYZ17SGSEQ") <> 0
		QYZ17SGSEQ->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QYZ17SGSEQ"

	If(QYZ17SGSEQ->(!Eof()))
		lRetorno:=QYZ17SGSEQ->Z17_SEGSEQ=='1'
	EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que valida se o recurso do usuแrio tem etapas		  บฑฑ
ฑฑบDesc.     ณ iniciadas na Z19010.										  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValEtpIni()

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+=" SELECT "
	cQuery+=" 	Z17.Z17_IDENTI "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z17")+" Z17 "
	cQuery+="		INNER JOIN "+RetSqlName("Z19")+" Z19 ON "
	cQuery+=" 			Z19.Z19_IDEETA = Z17.Z17_IDENTI AND Z19.D_E_L_E_T_<>'*' AND Z19.Z19_FILIAL='"+xFilial("Z19")+"' "
	cQuery+=" WHERE "
	cQuery+=" 	Z17.Z17_STATUS IN (1)  "
	cQuery+=" 	AND "
	cQuery+=" 	Z19.Z19_RECURS = '"+U_339RcUsu(RetCodUsr())+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z19.Z19_HRFIM = '' AND Z19.Z19_HRFIM = '' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.Z17_FILIAL = '"+xFilial("Z17")+"' "


	If Select("QRYZ172") <> 0
		QRYZ172->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ172"

	IF (QRYZ172->(!Eof()))
		lRetorno:=.T.
	End

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que valida se o recurso do usuแrio tem etapas		  บฑฑ
ฑฑบDesc.     ณ pausadas na Z19010.										  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValEtpPau()

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+=" SELECT "
	cQuery+=" 	Z17.Z17_IDENTI "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z17")+" Z17 "
	cQuery+="		INNER JOIN "+RetSqlName("Z19")+" Z19 ON "
	cQuery+=" 			Z19.Z19_IDEETA = Z17.Z17_IDENTI AND Z19.D_E_L_E_T_<>'*' AND Z19.Z19_FILIAL='"+xFilial("Z19")+"' "
	cQuery+=" WHERE "
	cQuery+=" 	Z17.Z17_STATUS IN (2)  "
	cQuery+=" 	AND "
	cQuery+=" 	Z19.Z19_RECURS = '"+U_339RcUsu(RetCodUsr())+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.Z17_FILIAL = '"+xFilial("Z17")+"' "


	If Select("QRYZ17") <> 0
		QRYZ17->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17"

	IF (QRYZ17->(!Eof()))
		lRetorno:=.T.
	End

Return lRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que insere Registro na Z19010.    				  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fIniciaZ19(aItens)
	Local i:=1
	Local lErro:=.F.
	Local cUsuNome:=""
	Local cCdUsuario:=""
	
	cCdUsuario:=RetCodUsr()
	cUsuNome:=UsrRetName(cCdUsuario)
	
	While(i<=len(aItens).and. (lErro=.F.))

		If((fRetProIni(aItens[i][1],aItens[i][2])=0) .or. (fRetProIni(aItens[i][1],aItens[i][2])=2) .or. (fRetProIni(aItens[i][1],aItens[i][2])=4))

			Reclock("Z19" , .T.)

			Z19->Z19_DTINI:=Date()
			Z19->Z19_HRINI:=SubStr(Time(),1,5)
			Z19->Z19_CODPRO:=aItens[i][1]
			Z19->Z19_IDEETA:=aItens[i][2]
			Z19->Z19_DTCADA:=Date()
			Z19->Z19_HRCADA:=Time()
			Z19->Z19_NUSUCA:=cUsuNome
			Z19->Z19_DTALTE:=Date()
			Z19->Z19_HRALTE:=Time()
			Z19->Z19_NUSUAL:=cUsuNome
			Z19->Z19_FILIAL:= xFilial("Z19")
			Z19->Z19_RECURS:=U_339RcUsu(cCdUsuario)
			Z19->Z19_REJEIT:='0'
			Z19->Z19_APROVA:= '-1'

			Z19->(MSUnlock())

			fAtzStsZ17(aItens[i][1],aItens[i][2],1)
		Else
			lErro:=.T.
			Alert("Processo jแ esta iniciado.")
		EndIf
		i+=1

	EndDo

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza 			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAtzStsZ17(cCodProj,cIdeEtapa,nStatus)

	DbSelectArea('Z17')
	DBSeek(xFilial("Z17")+cCodProj+cIdeEtapa)

	Reclock("Z17" , .F.)
	Z17->Z17_STATUS:=nStatus
	Z17->Z17_DTALTE:=Date()
	Z17->Z17_HRALTE:=Time()
	Z17->Z17_NUSUAL:=UsrRetName(RetCodUsr())

	Z17->(MSUnlock())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna Etapas selecionadas na grade oMarkItem			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRegMarc()

	Local i:=1
	Local aRetorno:={}
	Local nPosFLAG	:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosCodPro:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_CODPRO"})
	Local nPosIdeEta:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_IDENTI"})
	Local nPosz19Rec:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z19_RECNO"})
	Local nPosSequen:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_SEQUEN"})
	Local nPosCodRec:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_RECURS"})
	Local nPosEtapa:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_ETAPA"})
	Local nPosDtPrEn:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_DTPREN"})
	
	While(i<=len(oMarkItem:Acols))

		If oMarkItem:aCols[i][nPosFLAG] == "LBOK"
			AAdd(aRetorno,{oMarkItem:Acols[i][nPosCodPro],oMarkItem:Acols[i][nPosIdeEta],oMarkItem:Acols[i][nPosz19Rec],oMarkItem:Acols[i][nPosSequen],oMarkItem:Acols[i][nPosCodRec],oMarkItem:Acols[i][nPosEtapa],oMarkItem:Acols[i][nPosDtPrEn]})
		EndIf
		i+=1

	EndDo

	/*
	Retorno: 1 - Codigo Projeto, 2 - Identificador Etapa, 3 - Recno Z19, 4 - Sequ๊ncia, 5 - Recurso, 6 - Etapa, 7 - Prev. Dt Entrega
	*/

Return	aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo  do evento do componente oBotPause.				  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnPause()

	Local nPosProj:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_CODPRO"})
	Local lErro:=.F.
	Local aRetorno:={}
	Local cMotivo:=""

	If(!fValExcPro(fRegMarc())) //Se retornou true quer dizer que nใo ้ recurso e nem coordenador, entใo nใo pode executar.

		If(Aviso("Pausar","Deseja realmente pausar os processos selecionados?",{"Sim","Nใo"})=1)

			aRetorno:=fTlObs("Pausar - Motivo") //Chama tela de OBS.
			cMotivo:=aRetorno[1]

			MsgRun("Aguarde, pausando processos..",,{||lErro:=fPausaZ19(fRegMarc(),cMotivo)})

			If(!lErro)
				If(len(cMotivo)>0 .and. aRetorno[2]=.T.)
					fwAvCooPro(oMarkItem:aCols[oMarkItem:nAt][nPosProj],/*oMarkItem:aCols[oMarkItem:nAt][nPosSequen],*/cMotivo,"Pausa")
				EndIf
				Aviso("Pausar","Processos pausados!",{"Ok"})
			EndIf

			fgetDadZ15(RetCodUsr(),0)//atualiza grade de projetos

			If(lEtpAberta)
				fgetDadZ17(,0)
			Else
				fgetDadZ17(oMarkItem:aCols[oMarkItem:nAt][nPosProj],0)
			EndIf

			If(fValEtpPau())
				oBotStart:Disable()
				oBotPause:Disable()
				oBotFinish:Disable()
				oBotReject:Disable()
			EndIf
		EndIf

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por pausar a etapa na Z17 e finaliza a  บฑฑ
ฑฑบDesc.     ณ Z19.														  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPausaZ19(aItens,cMotivo)

	Local i:=1
	Local lErro:=.F.
	Local cHrFinal:=""
	Local cUsuNome:=""
		
	cUsuNome:=UsrRetName(RetCodUsr())

	DbSelectArea('Z19')
	Z19->(DbGoTo(aItens[i][3]))

	If(Z19->Z19_DTINI<>Date())
		Aviso("Pausar","O apontamento nใo foi pausado no dia em que foi iniciado, a seguir, forne็a a hora que ele foi pausado.",{"Ok"})
		cHrFinal:=fTlDtHrApt(Z19_DTINI,Z19_HRINI)
	Else
		cHrFinal:=SubStr(Time(),1,5)
	EndIf

	While(i<=len(aItens) .AND. (lErro=.F.))

		If(fValRecZ19(aItens[i][3]))

			DbSelectArea('Z19')

			Z19->(DbGoTo(aItens[i][3]))

			Reclock("Z19" , .F.)
			Z19->Z19_DTFIM:=Date()
			Z19->Z19_HRFIM:=SubStr(Time(),1,5)
			Z19->Z19_OBS2:=cMotivo
			Z19->Z19_DTALTE:=Date()
			Z19->Z19_HRALTE:=Time()
			Z19->Z19_NUSUAL:=cUsuNome
			Z19->(MSUnlock())

			fAtzStsZ17(aItens[i][1],aItens[i][2],2)
		Else
			lErro:=.T.
			Alert("O recurso que iniciou o processo deve ser o mesmo para pausar.")
		EndIf
		i+=1
	EndDo

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  02/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por pausar a etapa na Z17 e finaliza a  บฑฑ
ฑฑบDesc.     ณ Z19.														  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValRecZ19(cRecno)

	Local lRetorno:=.F.

	DBSelectArea("Z19")
	DBGoTo(cRecno)

	lRetorno:=AllTrim(Z19->Z19_RECURS)==Alltrim(U_339RcUsu(RetCodUsr()))

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que do evento do componente oBotFinish.			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnFinish()

	Local nPosProj:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_CODPRO"})
			
	Local aRetorno:={}
	Local cMotivo:=""

	If(!fValExcPro(fRegMarc())) //Se retornou true quer dizer que nใo ้ recurso e nem coordenador, entใo nใo pode executar.

		If(Aviso("Finalizar","Deseja realmente finalizar os processos selecionados?",{"Sim","Nใo"})=1)

			aRetorno:=fTlObs("Finalizar - Motivo") //Chama tela de OBS.
			cMotivo:=aRetorno[1]

			MsgRun("Aguarde, Finalizando processos..",,{||fFinaliZ19(fRegMarc(),cMotivo)})

			If(len(cMotivo)>0 .and. aRetorno[2]=.T.)
				fwAvCooPro(oMarkItem:aCols[oMarkItem:nAt][nPosProj],/*oMarkItem:aCols[oMarkItem:nAt][nPosSequen],*/cMotivo,"Finalizar")
			EndIf

			Aviso("Finalizar","Processos finalizados!",{"Ok"})
			
			fgetDadZ15(RetCodUsr(),0)//atualiza grade de projetos

			If(lEtpAberta .or.len(oMarkItem:aCols)<1)
				fgetDadZ17(,0)
			Else
				fgetDadZ17(oMarkItem:aCols[oMarkItem:nAt][nPosProj],0)
			EndIf

			oBotStart:Disable()
			oBotPause:Disable()
			oBotFinish:Disable()
			oBotReject:Disable()

		EndIf

	EndIf

Return

Static Function fAtzDtPrev(cProjeto,nOpc)

	Local cQuery:=""
	Local nRecnoAnt:=0
	
	cQuery+=" SELECT "
    cQuery+=" 	Z17.Z17_SEQUEN, "
	cQuery+=" 	Z17.Z17_ETAPA, "
	cQuery+=" 	Z17.Z17_RECURS, "
    cQuery+=" 	Z17.Z17_COSUPR, "
    cQuery+=" 	Z17.Z17_SEGSEQ, "
    cQuery+=" 	Z17.Z17_DEPAPR, "
    cQuery+=" 	Z17.Z17_DIAUTE, "
	cQuery+=" 	Z17.R_E_C_N_O_ RECNO "
    cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z17")+" Z17 " 
	cQuery+=" WHERE "
	cQuery+=" 	Z17.Z17_CODPRO = '"+cProjeto+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+="   Z17.Z17_STATUS IN (0,4) "
	If(nOpc=0)
		cQuery+=" 	AND "
		cQuery+=" 	Z17.Z17_SEGSEQ='1' " //apenas o que seguir sequencia
	EndIf
    cQuery+=" ORDER BY "
    cQuery+=" 	CAST(Z17.Z17_SEQUEN AS INT) "

	/*
		0 - Nใo Iniciado.
		1 - Iniciado.
		2 - Pausado.
		3 - Encerrado.
		4 - Rejeitado.
	*/

	If Select("QRYZ17UPDT") <> 0
		QRYZ17UPDT->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17UPDT"

	While(QRYZ17UPDT->(!Eof()))

		If(nOpc=0)
			fDTPRENZ17(Val(QRYZ17UPDT->Z17_DIAUTE),QRYZ17UPDT->RECNO,nRecnoAnt) 
		ElseIf(nOpc=1)
			fDTPRENZ17(Val(QRYZ17UPDT->Z17_DIAUTE),QRYZ17UPDT->RECNO,0) 
		EndIf

		nRecnoAnt:=QRYZ17UPDT->RECNO
		QRYZ17UPDT->(Dbskip())
	
	EndDo

Return

Static Function fDTPRENZ17(nDiasUteis,nRecno,nRecnoAnt)

	Local nStatusDel:=0
	Local cUpdate:=""
	Local cQuery:=""
	
	cQuery+=" SELECT "
    cQuery+=" 	Z17.Z17_DTPREN "
    cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z17")+" Z17 " 
	cQuery+=" WHERE "
	cQuery+=" 	Z17.R_E_C_N_O_ = "+cValToChar(nRecnoAnt)+" "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.D_E_L_E_T_<>'*' "

	If Select("QRYZ17DTAT") <> 0
		QRYZ17DTAT->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17DTAT"

	cUpdate+= " UPDATE "
	cUpdate+= "		"+RetSqlName("Z17")
	cUpdate+= "	SET "
	If(nRecnoAnt=0)
		cUpdate+= "		Z17_DTPREN="+DtoS(U_ClDtUtil(Date(),nDiasUteis))
	Else
		cUpdate+= "		Z17_DTPREN="+DtoS(U_ClDtUtil(STOD(QRYZ17DTAT->Z17_DTPREN),nDiasUteis))
	EndIf
	cUpdate+= "	WHERE "
	cUpdate+= "		D_E_L_E_T_<>'*' "
	cUpdate+= "		AND "
	cUpdate+= "		Z17_FILIAL='"+xFilial("Z17")+"' "
	cUpdate+= "		AND "
	cUpdate+= "		R_E_C_N_O_= "+cValToChar(nRecno)

	nStatusDel := TCSqlExec(cUpdate)

	if (nStatusDel < 0)
		//conout("fAtzDtPrev() -> TCSQLError(): " + TCSQLError())
		FWLogMsg("INFO", /*cTransactionId*/, "VED339", /*cCategory*/, /*cStep*/, /*cMsgId*/, "fAtzDtPrev() -> TCSQLError(): " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  01/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por finalizar a etapa na Z17 e 		  บฑฑ
ฑฑบDesc.     ณ finaliza a Z19. 											  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fFinaliZ19(aItens,cMotivo)

	Local lWfEnviado:=.F.
	Local lReprovado:=.F.
	Local i:=1
	Local cHrFinal:=""
	Local cUsuNome:=""

	cUsuNome:=UsrRetName(RetCodUsr())
	
	DbSelectArea('Z19')
	Z19->(DbGoTo(aItens[i][3]))

	If(Z19->Z19_DTINI<>Date() .AND. Empty(Z19->Z19_DTFIM))
		Aviso("Finalizar","O apontamento nใo foi fechado no dia em que foi iniciado, a seguir, forne็a a hora que ele foi finalizado.",{"Ok"})
		cHrFinal:=fTlDtHrApt(Z19_DTINI,Z19_HRINI)
	Else
		cHrFinal:=SubStr(Time(),1,5)
	EndIf

	While(i<=len(aItens))

		DbSelectArea('Z19')
		Z19->(DbGoTo(aItens[i][3]))

		If(Empty(Z19_DTFIM).and.(Z19_HRFIM <>'' .or. Empty(Z19_HRFIM)))
			
			Reclock("Z19" , .F.)
			Z19->Z19_DTFIM:=Z19->Z19_DTINI//Date()
			Z19->Z19_HRFIM:=cHrFinal
			Z19->Z19_OBS2:=cMotivo
			Z19->Z19_DTALTE:=Date()
			Z19->Z19_HRALTE:=Time()
			Z19->Z19_NUSUAL:=cUsuNome
			If(fRetDepApr(aItens[i][1],aItens[i][2]))
				If(Aviso("Aprova็ใo de Processo","Este processo que esta sendo finalizado exige a sua aprova็ใo, voc๊ deseja aprovar?",{"Sim","Nao"})=1)
					Z19->Z19_APROVA:= '1'
				Else
					Z19->Z19_APROVA:= '0'
					lReprovado:=.T.
				EndIf
			EndIf

			Z19->(MSUnlock())
		EndIf

		fAtzStsZ17(aItens[i][1],aItens[i][2],3)

		If(lReprovado .and. fExisAbert(aItens[i][1],aItens[i][2]))

			fValProAber(aItens[i][1],1)

		EndIf

		If(!lWfEnviado)

			If(!fValSegSeq(aItens[i][1],aItens[i][2])) //Se o processo nใo seguia a sequencia
				fWfFnProSS(aItens[i][1],aItens[i][6]) //ele manda workflow para todos os participantes do projeto avisando sobre o termino do processo.
			Else
				fWfFinProc(aItens[i][1],aItens[i][4])
			EndIf

			lWfEnviado:=.T.

		EndIf
		If(!fExisAbert(aItens[i][1],aItens[i][2])) //verifico se existe registros de processo em aberto alem deste, se nใo tiver finalizo o projeto.

			fAtzStsZ15(aItens[i][1],1) //Atualiza status do projeto para encerrado.
			fFinSubPro(aItens[i][1]) // Se o projeto estava como subprojetos em outros projetos encerra a etapa que ele estava presente.
			fWfFinProj(aItens[i][1])//Workflow de finaliza็ใo para coordenador

			Aviso('Finalizar','O ๚ltimo processo do projeto '+aItens[i][1]+' foi finalizado, projeto concluํdo!',{"Ok"})

		EndIf
		//Retorno: 1 - Codigo Projeto, 2 - Identificador Etapa, 3 - Recno Z19, 4 - Sequ๊ncia, 5 - Recurso, 6 - Etapa, 7 - Prev. Dt Entrega
		If(Date()>aItens[i][7] .and. fValSegSeq(aItens[i][1],aItens[i][2]) )
			
				fAtzDtPrev(aItens[i][1],0)
			
		EndIf

		i+=1
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  02/07/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por validar as etapas em aberto de um   บฑฑ
ฑฑบDesc.     ณ projeto.													  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValProAber(cCodProj,cSituacaO)

	/*0 - Nใo Iniciado.
	1 - Iniciado.
	2 - Pausado.
	3 - Encerrado.
	4 - Rejeitado.
	5 - Cancelado.*/

	Local cUsuNome:=""
	Local cQuery:=""

	cUsuNome:=UsrRetName(RetCodUsr())

	cQuery+=" SELECT "
	cQuery+=" 	Z17_COSUPR, "
	cQuery+=" 	Z17_STATUS, "
	cQuery+=" 	R_E_C_N_O_ RECNOZ17 "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z17")+" "
	cQuery+=" WHERE "
	cQuery+=" 	Z17_CODPRO = '"+cCodProj+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17_FILIAL='"+xFilial("Z17")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17_STATUS<>3 "

	If Select("QRYZ17ABER") <> 0
		QRYZ17ABER->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17ABER"

	While(QRYZ17ABER->(!Eof()))

		DbSelectArea("Z17")
		Z17->(DbGoTo(QRYZ17ABER->RECNOZ17))

		Reclock("Z17" , .F.)

		Z17->Z17_STATUS:=5
		Z17->Z17_DTALTE:=Date()
		Z17->Z17_HRALTE:=Time()
		Z17->Z17_NUSUAL:=cUsuNome

		Z17->(MSUnlock())

		If(!Empty(QRYZ17ABER->Z17_COSUPR))
			fValProAber(QRYZ17ABER->Z17_COSUPR,2)
		EndIf

		QRYZ17ABER->(Dbskip())

	EndDo

	fAtzStsZ15(cCodProj,cSituacaO)// Altera a situa็ใo do projeto para finalizado

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338    บAutor  Willian Wamser    บ Data ณ  17/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que cria tela colocar data e hora final de		  บฑฑ
ฑฑบDesc.     ณ apontamento fora do dia iniciado.						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTlDtHrApt(dDataIni,cHoraIni)

	Private oDlgDtHrAp

	Private dIptDtFim:=dDataIni
	Private dIptDtIni:=dDataIni
	
	Private dIptHrIni:=cHoraIni
	Private dIptHrFim:="00:00"

	Private cMemObsDt:=""

	oMainWnd:ReadClientCoords()
	oDlgDtHrAp := MsDialog():New(1,1,300/*altura */,300/*largura */,OemToAnsi("Data e hora final de apontamento"),,,.F.,DS_MODALFRAME/*remove BOTรO X*/,,,,oMainWnd,.T.,,,.F.)
	oDlgDtHrAp:lEscClose  := .F.

	//Pain้is
	oPnlTot := TPanel():New(nil,nil,,oDlgDtHrAp,,.T.,.F.,,,600/*Largura */,400/*Altura */,,)
	//oPnlTot:Align :=

	oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,380,,)
	oPnlCab:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,20,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	//Campos
	oIptDtIni:= TGet():New(05,05,bSetGet(dIptDtIni),oPnlCab,42,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,.T.,,,'Data Inํcio',1)
	oIptHrIni:= TGet():New(05,49,bSetGet(dIptHrIni),oPnlCab,42,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,.T.,,,'Hora Inํcio',1)
	
	oIptDtFim:= TGet():New(30,05,bSetGet(dIptDtFim),oPnlCab,42,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,.T.,,,'Data Fim',1)
	oIptHrFim:= TGet():New(30,49,bSetGet(dIptHrFim),oPnlCab,42,14,,,,,,,,.T.,,,{||.T.},,,,.F.,,,,,,,.T.,,,'Hora Fim',1)
	
	//Bot๕es
	oBotGrMtDt   := TButton():New(106,50,"&Gravar",oPnlCab,{|| fbtnGrDtHr(cHoraIni) },55,16,,,,.T.)
	
	Activate msDialog oDlgDtHrAp Centered

Return dIptHrFim

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  17/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evendo OnClick do componente oBotGrMtDt.		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnGrDtHr(cHoraIni)

	If(Len(AllTrim(dIptHrFim))<5)
		Aviso("Data e hora final de apontamento","Por favor, verifique o campo Hora Fim, deve conter 5 caracteres.",{"Ok"})
		oIptHrFim:SetFocus()
	ElseIf(SUBSTR(dIptHrFim,3,1)<>':')
		Aviso("Data e hora final de apontamento","Por favor, verifique o campo Hora Fim, deve conter ':' no terceiro caracter.",{"Ok"})
		oIptHrFim:SetFocus()
	ElseIf(val(SUBSTR(cHoraIni,1,2))>val(SUBSTR(dIptHrFim,1,2)) .or.( val(SUBSTR(cHoraIni,1,2))=val(SUBSTR(dIptHrFim,1,2)) .and. val(SUBSTR(cHoraIni,4,2))>val(SUBSTR(dIptHrFim,4,2)) ))
		Aviso("Data e hora final de apontamento","Por favor, verifique o campo de Hora Fim, ele nใo pode ser menor que a hora inicial do apontamento.",{"Ok"})
		oIptHrFim:SetFocus()
	Else
		Close(oDlgDtHrAp)
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  01/07/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por verificar se o processo depende de  บฑฑ
ฑฑบDesc.     ณ aprova็ใo.												  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetDepApr(cCodProj,cIdenti)

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+= " SELECT "
	cQuery+= " 		Z17_DEPAPR "
	cQuery+= " FROM "
	cQuery+= " 		"+RetSqlName("Z17")+" "
	cQuery+= " WHERE "
	cQuery+= " 		Z17_IDENTI = '"+cIdenti+"' "
	cQuery+= " 		AND "
	cQuery+= " 		Z17_CODPRO = '"+cCodProj+"' "
	cQuery+= " 		AND "
	cQuery+= " 		Z17_FILIAL='"+xFilial("Z17")+"' "
	cQuery+= " 		AND "
	cQuery+= " 		D_E_L_E_T_<>'*' "

	If Select("QRYZ17DA") <> 0
		QRYZ17DA->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17DA"

	If (QRYZ17DA->(!Eof()))

		lRetorno:=(QRYZ17DA->Z17_DEPAPR=="1")

	EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  04/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criar workflow de finaliza็ใo de etapa.			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fWfFinProc(cCodProj,cSequen)
	Local aDados:={}
	Local cQuery:=""
	Local cDescProj:=""



	cQuery+= " SELECT TOP 1 "
	cQuery+= " 		Z17.Z17_SEQUEN, "
	cQuery+= " 		Z15.Z15_DESCRI, "
	cQuery+= " 		AE8.AE8_USER, "
	cQuery+= " 		AE8.AE8_EMAIL "
	cQuery+= " FROM "
	cQuery+= " 		"+RetSqlName("Z17")+" Z17 "

	cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE8 ON "
	cQuery+=" 		AE8.AE8_RECURS=Z17.Z17_RECURS AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "

	cQuery+=" 	INNER JOIN "+RetSqlName("Z15")+" Z15 ON "
	cQuery+=" 		Z15.Z15_CODPRO=Z17.Z17_CODPRO AND Z15.Z15_FILIAL = '"+xFilial("Z15")+"' AND Z15.D_E_L_E_T_<>'*' AND Z15.Z15_MODELO = 0	"

	cQuery+= " 	WHERE "
	cQuery+= " 		Z17.Z17_CODPRO='"+cCodProj+"' "
	cQuery+= " 		AND "
	cQuery+= " 		Z17.Z17_SEQUEN>"+AllTrim(cSequen)+" "
	cQuery+= " 		AND "
	cQuery+= " 		Z17.D_E_L_E_T_<>'*' "
	cQuery+= " 		AND "
	cQuery+= " 		Z17.Z17_STATUS IN (0,4) "
	cQuery+= " 		AND "
	cQuery+= " 		Z17.Z17_FILIAL= '"+xFilial("Z17")+"'"
	cQuery+= " 	ORDER BY  CAST(Z17.Z17_SEQUEN AS INT)"

	If Select("QRYZ17WF") <> 0
		QRYZ17WF->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17WF"

	If (QRYZ17WF->(!Eof()))

		cDescProj:=Lower(AllTrim(QRYZ17WF->Z15_DESCRI))

		AAdd(aDados,{"projeto",cCodProj})
		AAdd(aDados,{"descriprj",cDescProj})
		AAdd(aDados,{"seqetp",AllTrim(QRYZ17WF->Z17_SEQUEN)})
		AAdd(aDados,{"usuario",Lower(AllTrim(UsrRetName(QRYZ17WF->AE8_USER)))})

		U_WorkFlow("Projeto: "+cCodProj+" - "+cDescProj,QRYZ17WF->AE8_EMAIL,"WFPRCCLPRJ",aDados)
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  23/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que manda workflow para todo mundo do projeto quandoบฑฑ
ฑฑบDesc.     ณ uma etapa sem sequencia ้ finalizada						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fWfFnProSS(cCodProj,cEtapa)

	Local aDados:={}
	Local cQuery:=""
	Local cDescProj:=""

	DbSelectArea("Z16")
	DbSetOrder(1)
	DBSeek(xFilial("Z16")+cEtapa) //Z16_FILIAL+Z16_CODIGO



	cQuery+= " SELECT "
	cQuery+= " 		Z15.Z15_DESCRI, "
	cQuery+= " 		AE8.AE8_USER, "
	cQuery+= " 		AE8.AE8_EMAIL "
	cQuery+= " FROM "
	cQuery+= " 		"+RetSqlName("Z17")+" Z17 "

	cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE8 ON "
	cQuery+=" 		AE8.AE8_RECURS=Z17.Z17_RECURS AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "

	cQuery+=" 	INNER JOIN "+RetSqlName("Z15")+" Z15 ON "
	cQuery+=" 		Z15.Z15_CODPRO=Z17.Z17_CODPRO AND Z15.Z15_FILIAL = '"+xFilial("Z15")+"' AND Z15.D_E_L_E_T_<>'*' AND Z15.Z15_MODELO = 0	"

	cQuery+= " 	WHERE "
	cQuery+= " 		Z17.Z17_CODPRO='"+cCodProj+"' "
	
	cQuery+= " 		AND "
	cQuery+= " 		Z17.D_E_L_E_T_<>'*' "
	cQuery+= " 		AND "
	cQuery+= " 		Z17.Z17_STATUS <> 3 "
	cQuery+= " 		AND "
	cQuery+= " 		Z17.Z17_FILIAL= '"+xFilial("Z17")+"'"
	
	If Select("QRYZ17WFSS") <> 0
		QRYZ17WFSS->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17WFSS"

	While (QRYZ17WFSS->(!Eof()))
		
		cDescProj:=Lower(AllTrim(QRYZ17WFSS->Z15_DESCRI))

		AAdd(aDados,{"projeto",cCodProj})
		AAdd(aDados,{"descriprj",cDescProj})
		AAdd(aDados,{"usuario",Lower(AllTrim(UsrRetName(QRYZ17WFSS->AE8_USER)))})
		AAdd(aDados,{"etapa",Lower(cEtapa+" - "+Z16->Z16_DESCRI)})

		U_WorkFlow("Projeto: "+cCodProj+" - "+cDescProj,QRYZ17WFSS->AE8_EMAIL,"WFFNPRSSEQ",aDados)

		QRYZ17WFSS->(Dbskip())

	EndDo

	DBCloseArea("Z16")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  04/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criar workflow de finaliza็ใo de projeto.			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fWfFinProj(cCodProj)
	Local aDados:={}
	Local cQuery:=""
	Local cDescProj:=""

	cQuery+= " SELECT "
	cQuery+= " 		Z15.Z15_DESCRI, "
	cQuery+= " 		AE8.AE8_USER, "
	cQuery+= " 		AE8.AE8_EMAIL "
	cQuery+= " FROM "
	cQuery+= " 		"+RetSqlName("Z15")+" Z15 "

	cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE8 ON "
	cQuery+=" 		AE8.AE8_RECURS=Z15.Z15_COORDE AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "

	cQuery+= " 	WHERE "
	cQuery+= " 		Z15.Z15_CODPRO='"+cCodProj+"' "
	cQuery+= " 		AND "
	cQuery+= " 		Z15.D_E_L_E_T_<>'*' "
	cQuery+= " 		AND "
	cQuery+= " 		Z15.Z15_FILIAL= '"+xFilial("Z15")+"'"
	cQuery+= " 		AND "
	cQuery+= " 		Z15.Z15_MODELO = 0 "

	If Select("QRYZ15WF") <> 0
		QRYZ15WF->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ15WF"

	If (QRYZ15WF->(!Eof()))

		cDescProj:=Lower(AllTrim(QRYZ15WF->Z15_DESCRI))

		AAdd(aDados,{"projeto",cCodProj})
		AAdd(aDados,{"descriprj",cDescProj})
		AAdd(aDados,{"usuario",Lower(AllTrim(UsrRetName(QRYZ15WF->AE8_USER)))})

		U_WorkFlow("Projeto: "+cCodProj+" - "+cDescProj,QRYZ15WF->AE8_EMAIL,"WFCOOCLPRJ",aDados)
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  02/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por verificar se existe registro na Z17 บฑฑ
ฑฑบDesc.     ณ nใo finalizado diferente do atual.	  					  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExisAbert(cCodProj,cIdent)

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+= " SELECT "
	cQuery+= " 		Z17_IDENTI "
	cQuery+= " FROM "
	cQuery+= " 		"+RetSqlName("Z17")+" "
	cQuery+= " 	WHERE "
	cQuery+= " 		Z17_CODPRO='"+cCodProj+"' "
	cQuery+= " 		AND "
	cQuery+= " 		Z17_IDENTI<>'"+cIdent+"' "
	cQuery+= " 		AND "
	cQuery+= " 		D_E_L_E_T_<>'*' "
	cQuery+= " 		AND "
	cQuery+= " 		Z17_STATUS <>3 "
	cQuery+= " 		AND "
	cQuery+= " 		Z17_FILIAL= '"+xFilial("Z17")+"'"

	If Select("QRYZ17") <> 0
		QRYZ17->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17"

	If (QRYZ17->(!Eof()))
		lRetorno:=.T.
	EndIf

Return lRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  04/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por verificar se existe registro na Z17 บฑฑ
ฑฑบDesc.     ณ com sequencia anterior a repassada em aberto.			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExSqAntAb(cCodProj,cSequen)

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+= " SELECT "
	cQuery+= " 		Z17_IDENTI "
	cQuery+= " FROM "
	cQuery+= " 		"+RetSqlName("Z17")+" "
	cQuery+= " 	WHERE "
	cQuery+= " 		Z17_CODPRO='"+cCodProj+"' "
	cQuery+= " 		AND "
	cQuery+= " 		Z17_SEQUEN<'"+cSequen+"' "
	cQuery+= " 		AND "
	cQuery+= " 		D_E_L_E_T_<>'*' "
	cQuery+= " 		AND "
	cQuery+= " 		Z17_STATUS = 0 "
	cQuery+= " 		AND "
	cQuery+= " 		Z17_FILIAL= '"+xFilial("Z17")+"'"

	If Select("QRYZ17SEQ") <> 0
		QRYZ17SEQ->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17SEQ"

	If (QRYZ17SEQ->(!Eof()))
		lRetorno:=.T.
	EndIf

Return lRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  02/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por verificar se existe registro na Z17 บฑฑ
ฑฑบDesc.     ณ se o projeto passado por parโmetro esta presente em 		  บฑฑ
ฑฑบDesc.     ณ algum sub projeto, se tiver encerra aquelas etapas.		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fFinSubPro(cCodProj)

	Local cQuery:=""

	cQuery+= "SELECT "
	cQuery+= "	Z17.Z17_CODPRO, "
	cQuery+= "	Z17.Z17_IDENTI, "
	cQuery+= "	Z17.Z17_SEQUEN "
	cQuery+= "FROM "
	cQuery+= "	"+RetSqlName("Z17")+" Z17 "
	cQuery+=" 	INNER JOIN "+RetSqlName("Z15")+" Z15 ON "
	cQuery+=" 		Z15.Z15_CODPRO=Z17.Z17_CODPRO AND Z15.Z15_FILIAL = '"+xFilial("Z15")+"' AND Z15.D_E_L_E_T_<>'*' AND Z15.Z15_MODELO = 0	"
	cQuery+= "WHERE "
	cQuery+= "	Z17.Z17_COSUPR = '"+cCodProj+"' "
	cQuery+= "	AND "
	cQuery+= "	Z17.D_E_L_E_T_<>'*' "
	cQuery+= "	AND "
	cQuery+= "	Z17.Z17_FILIAL = '"+xFilial("Z17")+"' "
	cQuery+= "	AND "
	cQuery+= "	Z17.Z17_STATUS <> 3 "

	If Select("QYZ17SUPRO") <> 0
		QYZ17SUPRO->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QYZ17SUPRO"

	While(QYZ17SUPRO->(!Eof()))

		fAtzStsZ17(QYZ17SUPRO->Z17_CODPRO,QYZ17SUPRO->Z17_IDENTI,3)

		If(!fExisAbert(QYZ17SUPRO->Z17_CODPRO,Z17_IDENTI))

			fAtzStsZ15(QYZ17SUPRO->Z17_CODPRO,1) //Atualiza status do projeto para encerrado.
			fWfFinProj(QYZ17SUPRO->Z17_CODPRO)

		ElseIf(!fExSqAntAb(QYZ17SUPRO->Z17_CODPRO,QYZ17SUPRO->Z17_SEQUEN))

			fWfFinProc(QYZ17SUPRO->Z17_CODPRO,QYZ17SUPRO->Z17_SEQUEN)
		EndIF

		QYZ17SUPRO->(Dbskip())

	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  02/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza 												  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAtzStsZ15(cCodProj,nStatus)

	Local cUpdate:=""
	Local nStatusDel:=0

 	cUpdate+=" UPDATE "
	cUpdate+=" 	"+RetSqlName("Z15")+" "
	cUpdate+=" SET "
	cUpdate+=" 	Z15_STATUS="+cValToChar(nStatus)+", "
	
	If(nStatus=1)
		cUpdate+=" 	Z15_DTFIM='"+DtoS(Date())+"', "
	EndIf
	
	cUpdate+=" 	Z15_DTALTE='"+DtoS(Date())+"', "
	cUpdate+=" 	Z15_HRALTE='"+Time()+"', "
	cUpdate+=" 	Z15_NUSUAL='"+UsrRetName(RetCodUsr())+"' "
	cUpdate+=" WHERE "
	cUpdate+=" 	Z15_CODPRO='"+cCodProj+"' "
	cUpdate+=" 	AND "
	cUpdate+=" 	Z15_FILIAL = '"+xFilial("Z15")+"' "
	
	nStatusDel := TCSqlExec(cUpdate)

	if (nStatusDel < 0)
		FWLogMsg("INFO", /*cTransactionId*/, "VED339", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		//conout("TCSQLError() " + TCSQLError())
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que cria uma tela para digitar a observa็ใo da Z19. บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTlObs(cNomeCab)

	Private oDlgObs

	Private cMemObs:=""
	Private lCkxCoord:=.F.

	oMainWnd:ReadClientCoords()
	oDlgObs := MsDialog():New(1,1,255/*altura */,600/*largura */,OemToAnsi(cNomeCab),,,.F.,DS_MODALFRAME/*remove BOTรO X*/,,,,oMainWnd,.T.,,,.F.)
	oDlgObs:lMaximized := .F.
	oDlgObs:lEscClose  := .F.

	//Pain้is
	oPnlTot := TPanel():New(nil,nil,,oDlgObs,,.T.,.F.,,,600/*Largura */,400/*Altura */,,)
	//oPnlTot:Align :=

	oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,380,,)
	oPnlCab:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,20,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	//Campos
	oMemoObs := tMultiget():new(05,05,bSetGet(cMemObs),oPnlCab,292,92,,,,,,.T.,,,,,,.F.,,,,,,'Motivo',1)

	//CheckBox
	oCkxCoord := TCheckBox():New(106,05,'Avisar Coordenador',{||lCkxCoord},oPnlCab,100,210,,{||fCkxCoord()},,,,,,.T.,,,)

	//Bot๕es
	oBotGravar   := TButton():New(106,242,"&Gravar",oPnlCab,{|| fBtnGravar() },55,16,,,,.T.)

	Activate msDialog oDlgObs Centered

Return {cMemObs,lCkxCoord}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  15/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo onChange do componente oCkxCoord	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCkxCoord()

	If (lCkxCoord=.F.)
		lCkxCoord:=.T.
	Else
		lCkxCoord:=.F.
	EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  15/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo workflow de aviso ao cordenador na บฑฑ
ฑฑบDesc.     ณ tela de observa็ใo.										  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fwAvCooPro(cCodProj,/*cSequencia,*/cMotivo,cOperacao)

	Local aDados:={}
	Local cQuery:=""
	Local cDescProj:=""

	cQuery+= " SELECT "
	cQuery+= " 		Z15.Z15_DESCRI, "
	cQuery+= " 		AE8.AE8_USER, "
	cQuery+= " 		AE8.AE8_EMAIL "
	cQuery+= " FROM "
	cQuery+= " 		"+RetSqlName("Z15")+" Z15 "

	cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE8 ON "
	cQuery+=" 		AE8.AE8_RECURS=Z15.Z15_COORDE AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "

	cQuery+= " 	WHERE "
	cQuery+= " 		Z15.Z15_CODPRO='"+cCodProj+"' "
	cQuery+= " 		AND "
	cQuery+= " 		Z15.D_E_L_E_T_<>'*' "
	cQuery+= " 		AND "
	cQuery+= " 		Z15.Z15_FILIAL= '"+xFilial("Z15")+"'"
	cQuery+= " 		AND "
	cQuery+= " 		Z15.Z15_MODELO = 0 "

	If Select("QYZ15WFCOO") <> 0
		QYZ15WFCOO->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QYZ15WFCOO"

	If (QYZ15WFCOO->(!Eof()))

		cDescProj:=Lower(AllTrim(QYZ15WFCOO->Z15_DESCRI))

		AAdd(aDados,{"projeto",cCodProj})
		AAdd(aDados,{"descriprj",Alltrim(cDescProj)})
		AAdd(aDados,{"motivo",cMotivo})
		AAdd(aDados,{"operacao",cOperacao})
		AAdd(aDados,{"usuario",Lower(AllTrim(UsrRetName(QYZ15WFCOO->AE8_USER)))})

		U_WorkFlow("Projeto: "+cCodProj+" - "+cDescProj,QYZ15WFCOO->AE8_EMAIL,"WFAVCOOPRJ",aDados)
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que faz o evento OnClick do componente oBotGravar.  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnGravar()
	If(Len(cMemObs)>250)
		Alert("O motivo deverแ ser de no mแximo 250 caracteres (Letras e espa็os). Voc๊ usou "+cValToChar(Len(AllTrim(cMemObs)))+" caracteres.")
	Else
		Close(oDlgObs)
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que faz o evento Double Click do componente		  บฑฑ
ฑฑบDesc.     ณ oMarkItem.                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkItem()

	Local nPosStatus:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "STATUS"})
	Local nPosCOSUPR:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_COSUPR"})
	Local nPosDsSuPr:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z15_DESCRI"})
	Local nPosCodPro:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_CODPRO"})

	If oMarkItem:oBrowse:nColPos == nPosStatus
		VD339LG2()
	ElseIf ((oMarkItem:oBrowse:nColPos == nPosCOSUPR .or. oMarkItem:oBrowse:nColPos == nPosDsSuPr).and.(!Empty(oMarkItem:aCols[oMarkItem:nAt][nPosCOSUPR])))
		fgetDadZ17(oMarkItem:aCols[oMarkItem:nAt][nPosCOSUPR],0)
		//Filtro as os processos do sub projeto da etapa selecionada.
	ElseIf(oMarkItem:oBrowse:nColPos == nPosCodPro)
		U_VED338(,U_338RTREC(oMarkItem:aCols[oMarkItem:nAt][nPosCodPro]),2) //Quando da dois click na grade no campo projeto abre o mesmo em visualiza็ใo.
	Else
		//Se nใo for nenhuma das posi็๕es acima ele faz marca็ใo do item na grade.
		fMrkItem()
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que faz a marca็ใo dos itens do componente oMarkItem.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMrkItem()

	Local nPosFLAG	:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosIdenti	:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_IDENTI"})
	Local nPosProj:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_CODPRO"})

	Local i:=1
	Local lNIniciado:=.F.
	Local lIniciado:=.F.
	Local lPausado:=.F.
	Local lFinalizad:=.F.
	Local lRejeitado:=.F.
	Local nSituacao:=-1

	If(!fValEtpIni()) // Nใo tem processo iniciado?
		If oMarkItem:aCols[oMarkItem:nAt][nPosFLAG] == "LBNO"
			oMarkItem:aCols[oMarkItem:nAt][nPosFLAG]:= "LBOK" // MARCADO
		Else
			oMarkItem:aCols[oMarkItem:nAt][nPosFLAG]:= "LBNO"
		EndIf

		If(fValMark()) //Se tem item na grade marcado como projeto desabilita bot๕es
			oBotStart:Disable()
			oBotPause:Disable()
			oBotFinish:Disable()
		ElseIf(!fValMark().and.fExistMark())//Se nใo tem itens com projetos marcados na grade e tem item marcado

			While(i<=Len(oMarkItem:aCols) /*.and. lAchou=.F.*/)

				If((oMarkItem:aCols[i][nPosFLAG] == "LBOK"))
					nSituacao:=fRetProIni(oMarkItem:aCols[i][nPosProj],oMarkItem:aCols[i][nPosIdenti])

					If(nSituacao=0)
						lNIniciado:=.T.
					ElseIf(nSituacao=1)
						lIniciado:=.T.
					ElseIf(nSituacao=2)
						lPausado:=.T.
					ElseIf(nSituacao=3)
						lFinalizad:=.T.
					ElseIf(nSituacao=4)
						lRejeitado:=.T.
					EndIf

				EndIf

				i+=1

			EndDo
			oBotStart:Disable()
			oBotPause:Disable()
			oBotFinish:Disable()
			oBotReject:Disable()

			If(lNIniciado=.T. .and. lPausado=.T. .and. lIniciado=.F. .and. lFinalizad=.F. .and. lRejeitado=.F.) //Pausado ou iniciado
				oBotStart:Enable()
				oBotPause:Disable()
				oBotFinish:Disable()
				oBotReject:Disable()
			ElseIf(lRejeitado=.T. .and. lNIniciado=.F. .and. lPausado=.T. .and. lIniciado=.F. .and. lFinalizad=.F.) //Pausado ou rejeitado
				oBotStart:Enable()
				oBotPause:Disable()
				oBotFinish:Disable()
				oBotReject:Disable()
			ElseIf(lRejeitado=.T. .and. lNIniciado=.T. .and. lPausado=.T. .and. lIniciado=.F. .and. lFinalizad=.F.) //Pausado ou nใo iniciado ou rejeitado
				oBotStart:Enable()
				oBotPause:Disable()
				oBotFinish:Disable()
				oBotReject:Disable()
			ElseIf(lRejeitado=.T. .and. lNIniciado=.T. .and. lPausado=.F. .and. lIniciado=.F. .and. lFinalizad=.F.) //nใo iniciado ou rejeitado
				oBotStart:Enable()
				oBotPause:Disable()
				oBotFinish:Disable()
				oBotReject:Disable()
			ElseIf(lNIniciado=.F.  .and. lPausado=.F. .and. lIniciado=.T. .and. lFinalizad=.F. .and. lRejeitado=.F.) //Iniciado
				oBotStart:Disable()
				oBotPause:Enable()
				oBotFinish:Enable()
				oBotReject:Enable()
			ElseIf(lNIniciado=.F. .and. lPausado=.T. .and. lIniciado=.F. .and. lFinalizad=.F. .and. lRejeitado=.F.) //Pausado
				oBotStart:Enable()
				oBotPause:Disable()
				oBotFinish:Enable()
				oBotReject:Disable()
			ElseIf(lNIniciado=.T. .and. lPausado=.F. .and. lIniciado=.F. .and. lFinalizad=.F. .and. lRejeitado=.F.) //Nใo iniciado
				oBotStart:Enable()
				oBotPause:Disable()
				oBotFinish:Disable()
				oBotReject:Disable()
			ElseIf(lRejeitado=.T. .and. lNIniciado=.F. .and. lPausado=.F. .and. lIniciado=.F. .and. lFinalizad=.F.) //Rejeitado
				oBotStart:Enable()
				oBotPause:Disable()
				oBotFinish:Disable()
				oBotReject:Disable()
			EndIf

		Else
			oBotStart:Disable()
			oBotPause:Disable()
			oBotFinish:Disable()
			oBotReject:Disable()
		EndIf

		oMarkItem:oBrowse:Refresh()
		oDlg:Refresh()
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se tem algum registro marcado com subprojeto e     บฑฑ
ฑฑบ          ณ retorna .T. se tiver e .F. se nใo tiver.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValMark()

	Local nPosFLAG	:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosSubPro:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_COSUPR"})
	Local i:=1
	Local lAchou:=.F.

	While(i<=Len(oMarkItem:aCols) .and. lAchou=.F.)

		If((oMarkItem:aCols[i][nPosFLAG] == "LBOK").and.(!Empty(oMarkItem:aCols[i][nPosSubPro])))
			lAchou:=.T.
		EndIf
		i+=1

	EndDo

Return lAchou


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  01/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se tem algum registro marcado 	                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExistMark()

	Local nPosFLAG	:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local i:=1
	Local lAchou:=.F.

	While(i<=Len(oMarkItem:aCols) .and. lAchou=.F.)

		If((oMarkItem:aCols[i][nPosFLAG] == "LBOK"))
			lAchou:=.T.
		EndIf
		i+=1

	EndDo

Return lAchou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  03/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda dos dos projetos da grade primแria.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD339LG1()

	Local aSituacoes := {}

	/*0 - Nใo Iniciado.
	1 - Em Andamento.
	2 - Pausado.
	3 - Parado.*/

	aAdd(aSituacoes,{"BR_CINZA"   	,OemToAnsi("Nใo Iniciado.")})
	aAdd(aSituacoes,{"BR_VERDE"		,OemToAnsi("Em Andamento.")})
	aAdd(aSituacoes,{"BR_AMARELO"  	,OemToAnsi("Pausado.")})
	aAdd(aSituacoes,{"BR_VERMELHO" 	,OemToAnsi("Parado.")})

	BrwLegenda("Projeto","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda dos processos da grade secundแria.                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD339LG2()

	Local aSituacoes := {}

	/*0 - Nใo Iniciado.
	1 - Iniciado.
	2 - Pausado.
	3 - Encerrado.
	4 - Rejeitado.
	5 - Cancelado.*/

	aAdd(aSituacoes,{"BR_CINZA"   	,OemToAnsi("Nใo iniciado.")})
	aAdd(aSituacoes,{"BR_AZUL"   	,OemToAnsi("Nใo iniciado mas pronto a ser executado.")})
	aAdd(aSituacoes,{"BR_VERDE"		,OemToAnsi("Iniciado.")})
	aAdd(aSituacoes,{"BR_AMARELO"  	,OemToAnsi("Pausado.")})
	aAdd(aSituacoes,{"BR_VERMELHO" 	,OemToAnsi("Finalizado.")})
	aAdd(aSituacoes,{"BR_CANCEL" 	,OemToAnsi("Rejeitado.")})
	aAdd(aSituacoes,{"BR_VIOLETA"	,OemToAnsi("Rejeitado mas pronto a ser executado.")})

	BrwLegenda("Processos do projeto","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339     บAutor  Willian Wamser    บ Data ณ  27/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMark                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader(nOpcao)
	*************************
	Local aHdr := {}

	//SX3->(DbSetOrder(2))

	If(nOpcao=0)

		Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","","","","",""})

		Aadd(aHdr, {"Anexos","ANEXOS","",2,0,".F.","","C","","","","","",""})

		/*
		SX3->(dbSeek("Z15_CODPRO"))
		Aadd(aHdr,{"C๓d. Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z15_CODPRO",4,"C๓d. Projeto")

		/*
		SX3->(dbSeek("Z15_DESCRI"))
		Aadd(aHdr,{"Desc. Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , 100  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z15_DESCRI",4,"Desc. Projeto")

		/*
		SX3->(dbSeek("Z15_DTINI"))
		Aadd(aHdr,{"Data Ini." , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z15_DTINI",4,"Data Ini.")

		/*
		SX3->(dbSeek("Z15_COORDE"))
		Aadd(aHdr,{"C๓d. Coordenador" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z15_COORDE",4,"C๓d. Coordenador")

		/*
		SX3->(dbSeek("AE8_DESCRI"))
		Aadd(aHdr,{"Nome Coordenador" , "NOME_COORDE" , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"AE8_DESCRI",4,"Nome Coordenador")

		/*
		SX3->(dbSeek("Z15_TIPO"))
		Aadd(aHdr,{"Tipo" ,  SX3->X3_CAMPO , SX3->X3_PICTURE , 40  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z15_TIPO",4,"Tipo")

		Aadd(aHdr,{"Registro","RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

	ElseIf(nOpcao=1)

		Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","","","","",""})

		Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","","","","",""})

		Aadd(aHdr, {"Anexos","ANEXOS","",2,0,".F.","","C","","","","","",""})

		/*
		SX3->(dbSeek("Z17_SEQUEN"))
		Aadd(aHdr,{"Seq." , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_SEQUEN",4,"Seq.")

		/*
		SX3->(dbSeek("Z17_CODPRO"))
		Aadd(aHdr,{"Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_CODPRO",4,"Projeto")

		/*
		SX3->(dbSeek("Z17_ETAPA"))
		Aadd(aHdr,{"C๓d. Etapa" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_ETAPA",4,"C๓d. Etapa")

		/*
		SX3->(dbSeek("Z16_DESCRI"))
		Aadd(aHdr,{"Desc. Etapa" , SX3->X3_CAMPO , SX3->X3_PICTURE , 80  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z16_DESCRI",4,"Desc. Etapa")

		/*
		SX3->(dbSeek("Z17_RECURS"))
		Aadd(aHdr,{"Recurso" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_RECURS",4,"Recurso")

		/*
		SX3->(dbSeek("AE8_DESCRI"))
		Aadd(aHdr,{"Nome Recurso" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"AE8_DESCRI",4,"Nome Recurso")

		/*
		SX3->(dbSeek("Z17_COSUPR"))
		Aadd(aHdr,{"Sub. Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_COSUPR",4,"Sub. Projeto")

		/*
		SX3->(dbSeek("Z15_DESCRI"))
		Aadd(aHdr,{"Desc. Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , 80  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,"","",.F.})
		*/
		U_SX3RETRG(aHdr,"Z15_DESCRI",4,"Desc. Projeto")

		/*
		SX3->(dbSeek("Z17_DTPREN"))
		Aadd(aHdr,{"Prev. Entrega" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_DTPREN",4,"Prev. Entrega")

		/*
		SX3->(dbSeek("Z17_IDENTI"))
		Aadd(aHdr,{"Identificador" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_IDENTI",4,"Identificador")

		Aadd(aHdr,{"Registro","Z19_RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

	EndIf

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339      บAutor  Willian Wamser    บ Data ณ  28/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento Double Click na grade do    บฑฑ
ฑฑบDesc.     ณ o componente oMarkProj.									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkOMrk()

	Local nPosCodPro:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "Z15_CODPRO"})
	Local nPosStatus:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "STATUS"})

	If (oMarkProj:oBrowse:nColPos = nPosStatus)
		VD339LG1()
	Else
		If(Len(oMarkProj:aCols)>0)
			fgetDadZ17(oMarkProj:aCols[oMarkProj:nAt][nPosCodPro],0)
		EndIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339      บAutor  Willian Wamser    บ Data ณ  27/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alterar os dados na Z15010 para     บฑฑ
ฑฑบDesc.     ณ o componente oMarkProj.									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ15(cCodUsu,nOpcao,cCodProd)

	Local cQuery:=""
	Local cLegenda:=""
	Local aItens:={}
	Local nStatusPro:=0
	Local lMosProRec:=.F.
	Local cTipo:=""

	lMosProRec:= (1=SuperGetMV("VD_339FZ17",.F.,"/C/D/"))

	cQuery+=" SELECT "
	cQuery+="   Z15.Z15_CODPRO, "
	cQuery+="   Z15.Z15_DESCRI, "
	cQuery+="   Z15.Z15_DTINI, "
	cQuery+="   Z15.Z15_COORDE, "
	cQuery+="   AE8.AE8_DESCRI NOME_COORDE, "
	cQuery+="   Z15.R_E_C_N_O_ RECNO, "
	cQuery+="   Z15.Z15_TIPO, "

	cQuery+="   (SELECT "
	cQuery+="   COUNT(Z18_CODPRO)  "
	cQuery+="   FROM "
	cQuery+="   "+RetSqlName("Z18")+" "
	cQuery+="   WHERE "
	cQuery+="   Z18_CODPRO = Z15.Z15_CODPRO "
	cQuery+="   AND "
	cQuery+="   Z18_FILIAL='"+xFilial("Z18")+"' "
	cQuery+="   AND "
	cQuery+="   D_E_L_E_T_<>'*' ) AS ANEXOS,"

	cQuery+="   (SELECT "
	cQuery+="   	X5_DESCRI "
	cQuery+="   FROM "
	cQuery+="   	"+RetSqlName("SX5")+" "
	cQuery+="   WHERE "
	cQuery+="   	D_E_L_E_T_<>'*' "
	cQuery+="   	AND "
	cQuery+="   	X5_FILIAL='"+xFilial("SX5")+"' "
	cQuery+="   	AND "
	cQuery+="   	X5_TABELA='ZP' "
	cQuery+="   	AND "
	cQuery+="   	X5_CHAVE= Z15.Z15_GRPTIP) DESC_GRUTIP, "

	cQuery+="   	(SELECT "
	cQuery+="   		Z21.Z21_DESCRI "
	cQuery+="   	FROM "
	cQuery+="   	"+RetSqlName("Z21")+" Z21 "
	cQuery+="   	WHERE "
	cQuery+="   	Z21.Z21_CODIGO = Z15.Z15_TIPO "
	cQuery+="   	AND "
	cQuery+="   	Z21.D_E_L_E_T_<>'*' "
	cQuery+="   	AND "
	cQuery+="   	Z21.Z21_FILIAL='"+xFilial("Z21")+"') DESC_TIPO"

	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z15")+" Z15 "

	cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE8 ON "
	cQuery+=" 		AE8.AE8_RECURS=Z15.Z15_COORDE AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "

	If(!Empty(cCodProd).and.(cCodProd<>""))
		cQuery+=" 	INNER JOIN "+RetSqlName("Z20")+" Z20 ON "
		cQuery+=" 		Z20.Z20_CODPRO=Z15.Z15_CODPRO AND Z20.Z20_FILIAL = '"+xFilial("Z20")+"' AND Z20.D_E_L_E_T_<>'*' "
		cQuery+=" 		AND Z20.Z20_PRODUT =  '"+cCodProd+"' "
	EndIf

	cQuery+=" WHERE "

	If(!Empty(cCodProd).and.(cCodProd<>""))
		//cQuery+="   Z15.Z15_PRODUT='"+cCodProd+"' "
	Else
		If(!lUsAcTotal)
			cQuery+=" ((AE8.AE8_USER = '"+cCodUsu+"')OR(Z15.Z15_CODPRO IN( "
			cQuery+="   SELECT "
			cQuery+="       Z17.Z17_CODPRO "
			cQuery+="   FROM "
			cQuery+="       "+RetSqlName("Z17")+" Z17 "
			cQuery+="       INNER JOIN "+RetSqlName("AE8")+" AE82 ON AE82.AE8_RECURS = Z17.Z17_RECURS "
			cQuery+="           AND AE82.AE8_FILIAL = '"+xFilial("AE8")+"' "
			cQuery+="           AND AE82.D_E_L_E_T_ <> '*' "
			cQuery+="           AND AE82.AE8_USER='"+cCodUsu+"' "
			cQuery+="   WHERE "
			cQuery+="       Z17.D_E_L_E_T_<>'*' "

			If(lMosProRec)
				cQuery+="   	AND Z17.Z17_STATUS IN (0,1,2,3,4) "
			Else
				cQuery+="   	AND Z17.Z17_STATUS IN (0,1,2,4) "
			EndIf

			cQuery+=" ))) "
			cQuery+="   AND Z15.Z15_STATUS=0 "
			cQuery+="   AND "
		Else
			cQuery+="   Z15.Z15_STATUS=0 "
			cQuery+="   AND "
		EndIf

	EndIf

	cQuery+="   Z15.D_E_L_E_T_<>'*' "
	cQuery+="   AND Z15.Z15_MODELO=0 "
	cQuery+="   ORDER BY CAST(Z15.Z15_CODPRO AS INTEGER) "

	If Select("QRYZ15") <> 0
		QRYZ15->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ15"

	While QRYZ15->(!Eof())

		nStatusPro:=U_339Z15ST(QRYZ15->Z15_CODPRO)
		If(nStatusPro=1)
			cLegenda:="BR_VERDE"
		ElseIf(nStatusPro=2)
			cLegenda:="BR_AMARELO"
		ElseIf(nStatusPro=3)
			cLegenda:="BR_VERMELHO"
		ElseIf(nStatusPro=0)
			cLegenda:="BR_CINZA"
		EndIf

		If( !Empty(AllTrim(QRYZ15->DESC_GRUTIP)) /*.AND. !Empty(AllTrim(QRYZ15->DESC_TIPO))*/)
			If(!Empty(AllTrim(QRYZ15->DESC_TIPO)).and.AllTrim(QRYZ15->DESC_TIPO)<>"")
				cTipo:= AllTrim(QRYZ15->DESC_GRUTIP)+" > "+AllTrim(QRYZ15->DESC_TIPO)
			Else
				cTipo:= AllTrim(QRYZ15->DESC_GRUTIP)
			EndIf
		EndIf

		aadd(aItens,{cLegenda,QRYZ15->ANEXOS,QRYZ15->Z15_CODPRO,QRYZ15->Z15_DESCRI,STOD(QRYZ15->Z15_DTINI),QRYZ15->Z15_COORDE,QRYZ15->NOME_COORDE,cTipo,/*QRYZ15->Z15_PRODUT,QRYZ15->B1_DESC,*/QRYZ15->RECNO,.F.})

		QRYZ15->(Dbskip())
	End

	If nOpcao<>1   /// Refresh da tela

		oMarkProj:aCols:=aItens
		oMarkProj:oBrowse:Refresh()

	Endif

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339    บAutor  Willian Wamser    บ Data ณ  03/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por analisar os registros da Z17	e     บฑฑ
ฑฑบDesc.     ณ e retorna um status conforme os status dos itens da Z17    บฑฑ
ฑฑบDesc.     ณ para o projeto repassado via parโmetro.				      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 339Z15ST (cCodProj)
	/*0 - Nใo Iniciado.
	1 - Iniciado.
	2 - Pausado.
	3 - Encerrado.
	4 - Rejeitado.
	5 - Cancelado.*/

	Local cQuery:=""
	Local nRetorno:=0

	Local lNIniciado:=.F.
	Local lIniciado:=.F.
	Local lPausado:=.F.
	Local lFinalizad:=.F.

	cQuery+= " SELECT "
	cQuery+= " 		Z17_STATUS "
	cQuery+= " FROM "
	cQuery+= " 		"+RetSqlName("Z17")+" "
	cQuery+= " 	WHERE "
	cQuery+= " 		Z17_CODPRO='"+cCodProj+"' "
	cQuery+= " 		AND "
	cQuery+= " 		D_E_L_E_T_<>'*' "
	cQuery+= " 		AND "
	cQuery+= " 		Z17_FILIAL= '"+xFilial("Z17")+"'"


	If Select("QRYZ17") <> 0
		QRYZ17->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17"

	While (QRYZ17->(!Eof()))

		If(QRYZ17->Z17_STATUS=0)
			lNIniciado:=.T.
		ElseIf(QRYZ17->Z17_STATUS=1)
			lIniciado:=.T.
		ElseIf(QRYZ17->Z17_STATUS=2)
			lPausado:=.T.
		ElseIf(QRYZ17->Z17_STATUS=3)
			lFinalizad:=.T.
		EndIf

		QRYZ17->(Dbskip())

	EndDo

	If(lIniciado)
		nRetorno:=1
	ElseIf(lPausado)
		nRetorno:=2
	ElseIf(lFinalizad)
		nRetorno:=3
	ElseIf(lNIniciado)
		nRetorno:=0
	EndIf

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339      บAutor  Willian Wamser    บ Data ณ  28/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter codigo recurso do usuario	  บฑฑ
ฑฑบDesc.     ณ logado.													  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 339RcUsu(cCodUsu)

	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+=" 	AE8_RECURS "
	cQuery+=" FROM "+RetSqlName("AE8")+" AE8  "
	cQuery+=" WHERE "
	cQuery+="   AE8.AE8_FILIAL = '"+xFilial("AE8")+"' "
	cQuery+="   AND AE8.D_E_L_E_T_ <> '*' "
	cQuery+="   AND AE8.AE8_USER='"+cCodUsu+"' "


	If Select("QRYAE8") <> 0
		QRYAE8->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYAE8"

Return QRYAE8->AE8_RECURS

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339      บAutor  Willian Wamser    บ Data ณ  28/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados pra grade oMarkItem. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ17(cCodPro,nOpcao,cCodProd)

	Local cQuery:=""
	Local aItens:={}
	Local cLegenda:=""
	Local cCdUsuario:=""
	
	cCdUsuario:=RetCodUsr()

	cQuery+=" SELECT "
	cQuery+=" 	Z17.Z17_SEQUEN, "
	cQuery+=" 	Z17.Z17_ETAPA, "
	cQuery+=" 	Z17.Z17_RECURS, "
	cQuery+="	Z16_DESCRI, "
	cQuery+="	AE8_DESCRI, "
	cQuery+="	Z17_IDENTI, "
	cQuery+=" 	Z17.Z17_COSUPR, "
	cQuery+=" 	Z15.Z15_DESCRI, "
	cQuery+=" 	Z17.Z17_STATUS, "
	cQuery+=" 	Z17.Z17_DTPREN, "
	cQuery+=" 	Z17_CODPRO, "

	cQuery+=" 	( "
	cQuery+=" 	SELECT TOP 1 "
	cQuery+=" 		R_E_C_N_O_ "
	cQuery+=" 	FROM "
	cQuery+=" 		"+RetSqlName("Z19")+" "
	cQuery+=" 	WHERE  "
	cQuery+=" 		Z19_IDEETA= Z17.Z17_IDENTI "
	cQuery+=" 		AND "
	cQuery+=" 		D_E_L_E_T_<>'*' "
	cQuery+=" 		AND "
	cQuery+=" 		Z19_FILIAL = '"+xFilial("Z19")+"' "
	cQuery+=" 	ORDER BY R_E_C_N_O_ DESC "
	cQuery+=" 	) Z19_RECNO, "

	cQuery+=" 	( "
	cQuery+=" 	SELECT TOP 1 "
	cQuery+=" 		Z19_RECURS "
	cQuery+=" 	FROM "
	cQuery+=" 		"+RetSqlName("Z19")+" "
	cQuery+=" 	WHERE  "
	cQuery+=" 		Z19_IDEETA= Z17.Z17_IDENTI "
	cQuery+=" 		AND "
	cQuery+=" 		D_E_L_E_T_<>'*' "
	cQuery+=" 		AND "
	cQuery+=" 		Z19_FILIAL = '"+xFilial("Z19")+"' "
	cQuery+=" 	ORDER BY R_E_C_N_O_ DESC "
	cQuery+=" 	) Z19_RECURS, "

	cQuery+="   (SELECT "
	cQuery+="   COUNT(Z18_CODPRO)  "
	cQuery+="   FROM "
	cQuery+="   "+RetSqlName("Z18")+" "
	cQuery+="   WHERE "
	cQuery+="   Z18_IDEETA = Z17.Z17_IDENTI "
	cQuery+="   AND "
	cQuery+="   Z18_CODPRO = Z17.Z17_CODPRO "
	cQuery+="   AND "
	cQuery+="   Z18_FILIAL='"+xFilial("Z18")+"' "
	cQuery+="   AND "
	cQuery+="   D_E_L_E_T_<>'*' ) AS ANEXOS"

	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z17")+" Z17 "

	cQuery+=" 	INNER JOIN "+RetSqlName("Z16")+" Z16 ON "
	cQuery+=" 		Z16.Z16_CODIGO=Z17.Z17_ETAPA AND Z16.Z16_FILIAL = '"+xFilial("Z16")+"' AND Z16.D_E_L_E_T_<>'*' "

	cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE8 ON "
	cQuery+=" 		AE8.AE8_RECURS=Z17.Z17_RECURS AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "

	cQuery+=" 	INNER JOIN "+RetSqlName("Z15")+" Z152 ON "
	cQuery+=" 		Z152.Z15_CODPRO=Z17.Z17_CODPRO AND Z152.Z15_FILIAL = '"+xFilial("Z15")+"' AND Z152.D_E_L_E_T_<>'*' AND Z152.Z15_MODELO = 0	AND Z152.Z15_STATUS='0' "

	cQuery+=" 	LEFT JOIN "+RetSqlName("Z15")+" Z15 ON "
	cQuery+=" 		Z15.Z15_CODPRO=Z17.Z17_COSUPR AND Z15.Z15_FILIAL = '"+xFilial("Z15")+"' AND Z15.D_E_L_E_T_<>'*'	"

	cQuery+=" WHERE "

	

	If(!Empty(cCodPro) .and. cCodPro<>"")
		cQuery+=" 	Z17.Z17_CODPRO = '"+cCodPro+"' "

		cQuery+=" 	AND "
		cQuery+="   Z17.Z17_STATUS IN (0,1,2,3,4) "

		lEtpAberta:=.F.
	Else
		cQuery+=" 	Z17.Z17_RECURS = '"+U_339RcUsu(RetCodUsr())+"' "
		lEtpAberta:=.T.
		cQuery+=" 	AND "
		cQuery+="   Z17.Z17_STATUS IN (0,1,2,4) "
	EndIf


	cQuery+=" 	AND "
	cQuery+=" 	Z17.D_E_L_E_T_<>'*' "


	cQuery+=" ORDER BY Z17_CODPRO, CAST (Z17.Z17_SEQUEN AS INT) "


	If Select("QRYZ17") <> 0
		QRYZ17->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17"


	While QRYZ17->(!Eof())

		/*
		0 - Nใo Iniciado.
		1 - Iniciado.
		2 - Pausado.
		3 - Encerrado.
		4 - Rejeitado.
		*/

		If(QRYZ17->Z17_STATUS=0)

			If((fVlEtPxEx(QRYZ17->Z17_CODPRO,QRYZ17->Z17_SEQUEN).and. (AllTrim(U_339RcUsu(cCdUsuario))==QRYZ17->Z17_RECURS)) .or. ((!fValSegSeq(QRYZ17->Z17_CODPRO,QRYZ17->Z17_IDENTI)) .and. (AllTrim(U_339RcUsu(cCdUsuario))==QRYZ17->Z17_RECURS)))
				cLegenda:="BR_AZUL"
			Else
				cLegenda:="BR_CINZA"
			EndIf

			cFlag:="LBNO"
		ElseIf(QRYZ17->Z17_STATUS=1)

			cLegenda:="BR_VERDE"
			If(fValEtpIni() .and. (AllTrim(U_339RcUsu(cCdUsuario))==QRYZ17->Z19_RECURS)) // Tem processo iniciado?
				cFlag:="LBOK"
			Else
				cFlag:="LBNO"
			EndIf

		ElseIf(QRYZ17->Z17_STATUS=2)
			cLegenda:="BR_AMARELO"
			cFlag:="LBNO"
		ElseIf(QRYZ17->Z17_STATUS=3)
			cLegenda:="BR_VERMELHO"
			cFlag:="LBNO"
		ElseIf(QRYZ17->Z17_STATUS=4)

			If(fVlEtPxEx(QRYZ17->Z17_CODPRO,QRYZ17->Z17_SEQUEN).and. (AllTrim(U_339RcUsu(cCdUsuario))==QRYZ17->Z17_RECURS))
				cLegenda:="BR_VIOLETA"
			Else
				cLegenda:="BR_CANCEL"
			EndiF
			cFlag:="LBNO"

		EndIf

		aadd(aItens,{cFlag,cLegenda,QRYZ17->ANEXOS,QRYZ17->Z17_SEQUEN,QRYZ17->Z17_CODPRO,QRYZ17->Z17_ETAPA,QRYZ17->Z16_DESCRI,QRYZ17->Z17_RECURS,QRYZ17->AE8_DESCRI,QRYZ17->Z17_COSUPR,QRYZ17->Z15_DESCRI,/*QRYZ17->RECNO,*/STOD(QRYZ17->Z17_DTPREN),QRYZ17->Z17_IDENTI,QRYZ17->Z19_RECNO,.F.})

		QRYZ17->(Dbskip())
	End

	If nOpcao<>1   /// Refresh da tela
		If(Len(aItens)>0)
			oMarkItem:aCols:=aItens
			oMarkItem:oBrowse:Refresh()
			oMarkItem:oBrowse:SetBlkBackColor({|| GETCLR(oMarkItem:aCols,oMarkItem:nAt)})
		EndIf
	Endif

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339    บAutor  Willian Wamser    บ Data ณ  17/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que retorna se a etapa/processo passado por parโmetroบฑฑ
ฑฑบDesc.     ณ้ a pr๓xima a ser executada.								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVlEtPxEx(cCodProj,cSequencia)

	Local cQuery:=""
	Local lRetorno:=.F.

	If(cSequencia=="" .or. Empty(cSequencia))
		cSequencia:="0"
	EndIf

	cQuery+=" select "
	cQuery+=" 	Z17_IDENTI "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z17")+" "
	cQuery+=" WHERE "
	cQuery+=" 	Z17_CODPRO = '"+cCodProj+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17_SEQUEN < "+cSequencia+" "
	
	cQuery+=" 	AND "
	cQuery+=" 	Z17_SEQUEN > 0 "

	cQuery+=" 	AND "
	cQuery+=" 	Z17_STATUS<>3 "
	cQuery+=" 	AND "
	cQuery+=" 	Z17_FILIAL='"+xFilial("Z17")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D_E_L_E_T_<>'*' "

	If Select("QRYZ17ETA") <> 0
		QRYZ17ETA->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17ETA"


	If QRYZ17ETA->(!Eof())
		lRetorno:=.F.
	Else
		lRetorno:=.T.
	EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339    บAutor  Willian Wamser    บ Data ณ  09/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para colorir a grade de recursos                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GETCLR(aCols,nLinha) // controla as cores da linha

	Local nRet:=0

	Local nPosRecurs:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_RECURS"})
	Local nPosDtPrEn:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_DTPREN"})
	Local nPosCodPro:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_CODPRO"})
	Local nPosIdeEta:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "Z17_IDENTI"})

	If(date() > aCols[nLinha][nPosDtPrEn] .AND. !EMPTY(aCols[nLinha][nPosDtPrEn]) .AND. fgetStsZ17(aCols[nLinha][nPosCodPro],aCols[nLinha][nPosIdeEta])<>3)
		nRet:= RGB (255,215,0)//(255,255,0) //AMARELO
	ElseIf (aCols[nLinha][nPosRecurs]==AllTrim(U_339RcUsu(RetCodUsr())))
		nRet:= RGB(144,238,144) //VERDE CLARO

	Else

		nRet:= RGB(220,220,220) //CINZA CLARO
	EndIf

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED339    บAutor  Willian Wamser    บ Data ณ  16/07/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que retorna o status do registro da Z17.             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetStsZ17(cCodProj,cIdeEtapa)

	Local cQuery:=""
	Local cRetorno:=""

	cQuery+= " SELECT "
	cQuery+= " Z17.Z17_STATUS "
	cQuery+= " FROM "
	cQuery+= " "+RetSqlName("Z17")+" Z17 "
	cQuery+= " WHERE "
	cQuery+= " Z17.D_E_L_E_T_<>'*' "
	cQuery+= " AND "
	cQuery+= " Z17.Z17_FILIAL='' "
	cQuery+= " AND "
	cQuery+= " Z17.Z17_CODPRO='"+cCodProj+"' "
	cQuery+= " AND "
	cQuery+= " Z17.Z17_IDENTI='"+cIdeEtapa+"' "

	If Select("QRYZ17STS") <> 0
		QRYZ17STS->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ17STS"

	If QRYZ17STS->(!Eof())
		cRetorno:=QRYZ17STS->Z17_STATUS
	Else
		cRetorno:=-1
	EndIf

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339      บAutor  Willian Wamser    บ Data ณ  01/06/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por verificar se recurso do usuแrio     บฑฑ
ฑฑบDesc.     ณ logado ้ o coordenador do projeto repassado via parโmetro. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 339CsCoo(cCodProj)

	Local lRetorno:=.F.
	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+=" 	Z15_COORDE  "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z15")+" "
	cQuery+=" WHERE "
	cQuery+=" 	Z15_CODPRO='"+cCodProj+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	Z15_FILIAL='"+xFilial("Z15")+"' "

	If Select("QRYZ15COO") <> 0
		QRYZ15COO->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ15COO"

	If QRYZ15COO->(!Eof())
		lRetorno:=Alltrim(QRYZ15COO->Z15_COORDE) == AllTrim(U_339RcUsu(RetCodUsr()))
	EndIf

Return lRetorno

Static function fRefresh()

	Local bOk			:= {|| .T. }
	Local bCancel   	:= {|| oDlg:End() }
	Local aButtons		:= {}

	EnchoiceBar(oDlg,bOk,bCancel,,aButtons)
	oMarkProj:Refresh()
	oDlg:Refresh()

Return
