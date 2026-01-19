#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED410      บAutor  Willian Wamser    บ Data ณ  26/04/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para apontamento dos projetos                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED410()
	********************
	Local aCols:={}
	Local aColsItem:={}
	Local aHeader:= {}
	Local aHdrItem:={}

	Private oDlg
	Private oMark
	Private oMarkItem

	Private cIptProdut:=""
	Private cIptDsProd:=""

	dbSelectArea("Z37")
	dbSelectArea("Z38")

	oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Rastreamento de teste de produtos"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlg:lMaximized := .T.
	oDlg:lEscClose  := .F.

	//Pain้is
	oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
	oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlCab:= TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1000,200,,)
	oPnlCab:Align := CONTROL_ALIGN_TOP

	oPnlCabTp := TPanel():New(nil,nil,,oPnlCab,,.T.,.F.,,,50,30,,)
	oPnlCabTp:Align:= CONTROL_ALIGN_TOP

	oPnlCabBt := TPanel():New(nil,nil,,oPnlCab,,.T.,.F.,,,50,18,,)
	oPnlCabBt:Align:= CONTROL_ALIGN_BOTTOM

	oPnlRodape:=TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1,1,,)
	oPnlRodape:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRdPeBt := TPanel():New(nil,nil,,oPnlRodape,,.T.,.F.,,,50,18,,)
	oPnlRdPeBt:Align:= CONTROL_ALIGN_BOTTOM

	//oPnlCabTp

	DbSelectArea("SB1")
	cIptProdut:=SB1->B1_COD
	cIptDsProd:=SB1->B1_DESC
	oIptProdut:= TGet():New(05,05,bSetGet(cIptProdut),oPnlCabTp,40,14,,,,,,,,.T.,,,{||.T.},,,,.T./*lReadOnly*/,,/*CONSULTA PADRAO*/,,,,,.T.,,,'Produto',1)
	oIptDcProd:= TGet():New(05,46,bSetGet(cIptDsProd),oPnlCabTp,300,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Desc. Produto',1)

	//oPnlCab
	//Grade Projeto
	aHeader := fHeader(0)
	aCols:=fgetDadZ37(1)

	oMark :=MsNewGetDados():New(100,100,100,100,/*visualizacao*/,"AllwaysTrue","AllwaysTrue",,/*{'Z17_RECURS','Z17_ETAPA'}*/,,,,,,oPnlCab,aHeader,aCols)
	oMark:oBrowse:blDblClick := {|| fDbClkOMrk()}
	oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	//oPnlCabBt

	oBotPesq  := TButton():New(001,02,"&Pesquisar"	,oPnlCabBt,{|| MsgRun("Aguarde, pesquisando Projeto...",,{||fPesqProj()} )}	,55,16,,,,.T.)

	//oPnlRodape
	//Grade Item
	aHdrItem := fHeader(1)

	oMarkItem :=MsNewGetDados():New(100,100,100,100,/*GD_UPDATE*/,"AllwaysTrue","AllwaysTrue",,/*{'Z17_RECURS','Z17_ETAPA'}*/,,,,,,oPnlRodape,aHdrItem,aColsItem)
	oMarkItem:oBrowse:blDblClick := {|| fClkOMrk2()}
	oMarkItem:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	//oPnlRdPeBt
	oBotAtuali:= TButton():New(001,02,"Atualizar",oPnlRdPeBt,{|| MsgRun("Aguarde, atualizando registros da tela..",,{||fBtnAtuali()})},55,16,,,,.T.)

	Activate msDialog oDlg Centered //On Init fRefresh()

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

	fgetDadZ37(0)
	getDadZ382(0,"000000000")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED410    บAutor  ณWillian Wamser    บ Data ณ  26/04/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa projeto na grade na grade do componente oMark.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPesqProj()
	**************************
	Local cPesquisa := Space(200)

	Local nPosPed :=gdFieldPos("Z37_NUMSER" , oMark:aHeader)

	Local aOpc 		:= {"1 - N๚m. S้rie"}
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

			nPos := aScan(oMark:aCols , {|x| Upper(AllTrim(x[nPosPed])) == Upper(AllTrim(cPesquisa)) })

		ElseIf(cTmp=="4")

			nPos:=U_PsqArray(oMark:aCols,VAL(cTmp),AllTrim(cPesquisa))
			nPos:=fPesqProd(UPPER(AllTrim(cPesquisa)),1)
		EndIf

		If nPos<>0
			oMark:oBrowse:nAt:=nPos
			oMark:oBrowse:refresh()
		Else
			Aviso("Pesquisa","Nใo foi encontrado nenhum registro com o conte๚do pesquisado, por favor, verifique.",{"Ok"})
		Endif
	End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED410    บAutor  Willian Wamser    บ Data ณ  03/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda dos dos projetos da grade primแria.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD410LG1()

	Local aSituacoes := {}

	aAdd(aSituacoes,{"BR_VERDE"		,OemToAnsi("Aprovado.")})
	aAdd(aSituacoes,{"BR_VERMELHO" 	,OemToAnsi("Reprovado.")})
	BrwLegenda("Rastreamento de teste de produtos","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED410     บAutor  Willian Wamser    บ Data ณ  27/05/20  	  บฑฑ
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

	SX3->(DbSetOrder(2))

	If(nOpcao=0)

		SX3->(dbSeek("Z37_NUMSER"))
		Aadd(aHdr,{" N๚m. S้rie " , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		Aadd(aHdr,{"Testes Realizados","QTDE", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

	ElseIf(nOpcao=1)

		Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","","","","",""})

		SX3->(dbSeek("Z37_TESTE"))
		Aadd(aHdr,{"Teste" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_DATA"))
		Aadd(aHdr,{"Data" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_HORA"))
		Aadd(aHdr,{"Hora" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_OP"))
		Aadd(aHdr,{"OP" , SX3->X3_CAMPO , SX3->X3_PICTURE , 15  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_NUMSER"))
		Aadd(aHdr,{" N๚m. S้rie " , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_FASE"))
		Aadd(aHdr,{"Fase" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_APROVA"))
		Aadd(aHdr,{"Aprovado" , SX3->X3_CAMPO , SX3->X3_PICTURE , 15  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_FALHA"))
		Aadd(aHdr,{"Falha" , SX3->X3_CAMPO , SX3->X3_PICTURE , 10  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z38_DESCRI"))
		Aadd(aHdr,{"Desc. Falha" , SX3->X3_CAMPO , SX3->X3_PICTURE , 30  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_PATE01"))
		Aadd(aHdr,{"Parโm. Teste 01" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_PATE02"))
		Aadd(aHdr,{"Parโm. Teste 02" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_PATE03"))
		Aadd(aHdr,{"Parโm. Teste 03" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_PATE04"))
		Aadd(aHdr,{"Parโm. Teste 04" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_PATE05"))
		Aadd(aHdr,{"Parโm. Teste 05" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_PATE06"))
		Aadd(aHdr,{"Parโm. Teste 06" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_PATE07"))
		Aadd(aHdr,{"Parโm. Teste 07" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_PATE08"))
		Aadd(aHdr,{"Parโm. Teste 08" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_PATE09"))
		Aadd(aHdr,{"Parโm. Teste 09" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_PATE10"))
		Aadd(aHdr,{"Parโm. Teste 10" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z37_PATE11"))
		Aadd(aHdr,{"Parโm. Teste 11" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		Aadd(aHdr,{"Registro","Z37_RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

	EndIf

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED410      บAutor  Willian Wamser    บ Data ณ  28/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento Double Click na grade do    บฑฑ
ฑฑบDesc.     ณ o componente oMark.									      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkOMrk()

	Local nPosNumSer:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z37_NUMSER"})

	If(Len(oMark:aCols)>0)
		getDadZ382(0,oMark:aCols[oMark:nAt][nPosNumSer])
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED410      บAutor  Willian Wamser    บ Data ณ  28/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento Double Click na grade do    บฑฑ
ฑฑบDesc.     ณ o componente oMark.									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fClkOMrk2()

	Local nPosStatus:= aScan(oMarkItem:aHeader,{|x| AllTrim(x[2]) == "STATUS"})

	If (oMarkItem:oBrowse:nColPos = nPosStatus)
		VD410LG1()
	Else
		//caso clicar em outras colunas
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED410      บAutor  Willian Wamser    บ Data ณ  27/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alterar os dados na Z15010 para     บฑฑ
ฑฑบDesc.     ณ o componente oMark.									      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ37(nOpcao)

	Local cQuery:=""
	Local aItens:={}
	Local cProduto:=""

	DbSelectArea("SB1")
	cProduto:=SB1->B1_COD

	cQuery+=" SELECT "
	cQuery+="  Z37.Z37_NUMSER, "
	cQuery+="  (
	cQuery+=" SELECT
	cQuery+=" 	COUNT(R_E_C_N_O_)
	cQuery+=" FROM
	cQuery+=" 	Z37010 Z372
	cQuery+=" WHERE
	cQuery+=" 	Z372.Z37_NUMSER=Z37.Z37_NUMSER
	cQuery+=" 	AND
	cQuery+=" 	D_E_L_E_T_<>'*'
	cQuery+=" 	AND
	cQuery+=" 	Z37_FILIAL='01'
	cQuery+=" ) QTDE

	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("Z37")+" Z37 "

	cQuery+="  INNER JOIN "+RetSqlName("SC2")+" SC2 ON "
	cQuery+="  	SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN=Z37.Z37_OP AND SC2.C2_FILIAL='"+xFilial("SC2")+"' AND SC2.D_E_L_E_T_<>'*' "

	cQuery+=" WHERE "
	cQuery+="  SC2.D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  Z37.Z37_FILIAL='"+xFilial("Z37")+"' "
	cQuery+="  AND "
	cQuery+="  Z37.Z37_TESTE=1 "

	cQuery+="  AND "
	cQuery+="  SC2.C2_PRODUTO='"+cProduto+"' "
	cQuery+=" ORDER BY CAST(Z37_NUMSER AS INTEGER) "

	If Select("QRYZ37") <> 0
		QRYZ37->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ37"

	While QRYZ37->(!Eof())

		aadd(aItens,{QRYZ37->Z37_NUMSER,QRYZ37->QTDE,.F.})

		QRYZ37->(Dbskip())
	End

	If nOpcao<>1   /// Refresh da tela

		oMark:aCols:=aItens
		oMark:oBrowse:Refresh()

	Endif

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED410      บAutor  Willian Wamser    บ Data ณ  28/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados pra grade oMarkItem. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function getDadZ382(nOpcao,cNumSer)

	Local cQuery:=""
	Local aItens:={}
	Local cLegenda:=""

	cQuery+=" SELECT "
	cQuery+="  Z37.Z37_TESTE, "
	cQuery+="  Z37.Z37_DATA, "
	cQuery+="  Z37.Z37_HORA, "
	cQuery+="  Z37.Z37_OP, "
	cQuery+="  Z37_NUMSER, "
	cQuery+="  Z37.Z37_FASE, "
	cQuery+="  Z37.Z37_APROVA, "
	cQuery+="  Z37.Z37_FALHA, "
	cQuery+="  Z38.Z38_DESCRI, "
	cQuery+="  Z37.Z37_PATE01, "
	cQuery+="  Z37.Z37_PATE02, "
	cQuery+="  Z37.Z37_PATE03, "
	cQuery+="  Z37.Z37_PATE04, "
	cQuery+="  Z37.Z37_PATE05, "
	cQuery+="  Z37.Z37_PATE06, "
	cQuery+="  Z37.Z37_PATE07, "
	cQuery+="  Z37.Z37_PATE08, "
	cQuery+="  Z37.Z37_PATE09, "
	cQuery+="  Z37.Z37_PATE10, "
	cQuery+="  Z37.Z37_PATE11, "
	cQuery+="  Z37.R_E_C_N_O_ Z37_RECNO "

	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("Z37")+" Z37 "

	cQuery+="  INNER JOIN "+RetSqlName("SC2")+" SC2 ON "
	cQuery+="  	SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN=Z37.Z37_OP AND SC2.C2_FILIAL='"+xFilial("SC2")+"' AND SC2.D_E_L_E_T_<>'*' "

	cQuery+="  LEFT JOIN "+RetSqlName("Z38")+" Z38 ON "
	cQuery+=" 	Z38.Z38_CODIGO=Z37.Z37_FALHA AND Z38.Z38_PRODUT=SC2.C2_PRODUTO AND Z38.Z38_FILIAL='"+xFilial("Z38")+"' AND Z38.D_E_L_E_T_<>'*' "

	cQuery+=" WHERE "
	cQuery+="  Z37.D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  Z37_FILIAL='"+xFilial("Z37")+"' "
	cQuery+="  AND "
	cQuery+="  Z37_NUMSER='"+cNumSer+"' "
	cQuery+=" ORDER BY CAST(Z37_DATA AS DATE) "

	If Select("QRYZ372") <> 0
		QRYZ372->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ372"

	If(QRYZ372->(!Eof()))

		While QRYZ372->(!Eof())

			If(QRYZ372->Z37_APROVA=='1')
				cLegenda:="BR_VERDE"
			ElseIf(QRYZ372->Z37_APROVA=='0')
				cLegenda:="BR_VERMELHO"
			EndIf

			aadd(aItens,{cLegenda,QRYZ372->Z37_TESTE,STOD(QRYZ372->Z37_DATA),QRYZ372->Z37_HORA,QRYZ372->Z37_OP,QRYZ372->Z37_NUMSER,QRYZ372->Z37_FASE,QRYZ372->Z37_APROVA,QRYZ372->Z37_FALHA,QRYZ372->Z38_DESCRI,QRYZ372->Z37_PATE01,QRYZ372->Z37_PATE02,QRYZ372->Z37_PATE03,QRYZ372->Z37_PATE04,QRYZ372->Z37_PATE05,QRYZ372->Z37_PATE06,QRYZ372->Z37_PATE07,QRYZ372->Z37_PATE08,QRYZ372->Z37_PATE09,QRYZ372->Z37_PATE10,QRYZ372->Z37_PATE11,QRYZ372->Z37_RECNO,.F.})

			QRYZ372->(Dbskip())
		EndDo

	Else
		aadd(aItens,{,,,,,,,,,,,,,,,,,,,,,.F.})
	EndIf

	If nOpcao<>1   /// Refresh da tela
		If(Len(aItens)>0)
			oMarkItem:aCols:=aItens
			oMarkItem:oBrowse:Refresh()
		EndIf
	Endif

Return aItens
