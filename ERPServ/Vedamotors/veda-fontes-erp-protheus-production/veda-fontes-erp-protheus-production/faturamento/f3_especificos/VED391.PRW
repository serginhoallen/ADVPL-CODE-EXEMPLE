#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED391      บAutor  Willian Wamser    บ Data ณ  02/02/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para inserir dados na tabela Z35010.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*
	nOpc
		1=Pesquisa
		2=Visualiza็ใo
		3=Inclusใo
		4=Altera็ใo
		5=Exclusใo
		6=Altera็ใo sem a permissใo para incluir novas linhas. ษ vแlido apenas para os objetos GetDados e GetDb.
		7=Copia de Pedido (Personalizado)
*/

User Function VED391 (cAlias,nRecno,nOpc)
	********************
	Local aCols:={}
	Local aHeader   	:= {}
	Local cNomeCab:=""

	Private lReadOnly:=.F.
	Private nOpcao:=nOpc
	Private nRecnoZ03:=nRecno

	Private cIptCdMod:=Space(10)
	Private cIptDesc:=Space(100)
	Private cCbxExport:=Space(1)
	Private cIptSegmen:=Space(10)
	Private cIptDsSegm:=Space(100)
	Private cIptFabric:=Space(2)
	Private cIptDsFabr:=Space(50)
	Private cIptCC:=Space(5)

	Private oDlg
	Private oMark

	dbSelectArea("Z03")

	If (nOpcao=2)
		cNomeCab:="Visualiza็ใo - Produtos por modelo"
	ElseIf (nOpcao=3)
		cNomeCab:="Inclusใo - Produtos por modelo"
	ElseIf (nOpcao=4)
		cNomeCab:="Altera็ใo - Produtos por modelo"
	EndIf
	
	If (nOpcao=2 .or.(nOpcao=5))
		lReadOnly:=.T.
	EndIf


	oDlg := MsDialog():New(1,1,400,600,OemToAnsi(cNomeCab),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlg:lMaximized := .T.
	oDlg:lEscClose  := .F.
	
	//Pain้is

		oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
		oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT
		
		oPnlGrade := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1,1,,)
		oPnlGrade:Align := CONTROL_ALIGN_ALLCLIENT
		
		oScroll := TScrollArea():New( oPnlTot,01, 01,70,1000 )
		oScroll:Align := CONTROL_ALIGN_TOP

		oPnlCab := TPanel():New(nil,nil,,/*oPnlTot*/,,.T.,.F.,,,1000,70,,)
		//oPnlCab:Align := CONTROL_ALIGN_TOP
		oScroll:SetFrame( oPnlCab ) //COLOCA SCROLL

		oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,50,18,,)
		oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	//Campos - 1 linha
				
		oIptCdMod:= TGet():New(05,05,bSetGet(cIptCdMod),oPnlCab,30,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'C๓d. Modelo',1)
	If(nOpcao=3)
			cIptCdMod:=cValToChar(GetSxeNum("Z03","Z03_CODIGO"))
	EndIf
	
		oIptDscMod:= TGet():New(05,37,bSetGet(cIptDesc),oPnlCab,400,14,,,,,,,,.T.,,,{||.T.},,,,lReadOnly,,,,,,,,,,'Desc. Modelo',1)
				
		oIptCC:= TGet():New(05,439,bSetGet(cIptCC),oPnlCab,40,14,,,,,,,,.T.,,,{||.T.},,,/*{|| fCngClient(cIptClient,"01")}*/,lReadOnly,,"Z02",,,,,.T.,,,'Cilindrada',1)
				
		oCbxExport := TComboBox():New(05,486,bSetGet(cCbxExport), {"N=Nใo","S=Sim"},35,20,oPnlCab,,/*OnChange*/,,,,.T.,,,,,,,,,,'Exporta็ใo',1)
		oCbxExport:lReadOnly:=lReadOnly
	//Campos - 2 linha
				
		oIptSegmen:= TGet():New(30,05,bSetGet(cIptSegmen),oPnlCab,55,14,,,,,,,,.T.,,,{||.T.},,,{|| fCngSegmen(cIptSegmen)},lReadOnly,,"Z32",,,,,.T.,,,'Segmento',1)
		oIptDsSegm:= TGet():New(30,62,bSetGet(cIptDsSegm),oPnlCab,300,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Desc. Segmento',1)

		oIptFabric:= TGet():New(30,364,bSetGet(cIptFabric),oPnlCab,40,14,,,,,,,,.T.,,,{||.T.},,,{|| fCngFabric(cIptFabric)},lReadOnly,,"Z01",,,,,.T.,,,'Fabricante',1)
		oIptDsFabr:= TGet():New(30,406,bSetGet(cIptDsFabr),oPnlCab,300,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Desc. Fabricante',1)
		
	If(nOpcao=2 .or. nOpcao=4 .or. nOpcao=5)
			fgetDados(nRecno)
	EndIf

	//Grade Principal
		aHeader := fHeader()
	If ((nOpcao=4).or.lReadOnly.or.(nOpcao=2))
			aCols:=fgetDadZ35(cIptCdMod,cIptCC,cIptSegmen,cIptFabric)
	EndIf
		
	If(lReadOnly)
			oMark :=MsNewGetDados():New(100,100,100,100,/*visualizacao*/,"AllwaysTrue","AllwaysTrue",,,,1000,,,,oPnlGrade,aHeader,aCols)
	Else
			oMark :=MsNewGetDados():New(100,100,100,100,GD_INSERT+GD_UPDATE+GD_DELETE,"AllwaysTrue","AllwaysTrue",,{'Z35_PRODUT'/*,'Z35_CODOEM'*/,'Z35_ANOINI','Z35_ANOFIM'/*,'Z35_SUCASI'*/},,1000,,,,oPnlGrade,aHeader,aCols)
	EndIf
	
		oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

		oBotPesq  := TButton():New(001,02,"&Pesquisar"	,oPnlRodape,{|| MsgRun("Aguarde, pesquisando ...",,{||fPesquisar()} )}	,55,16,,,,.T.)
	
		Activate msDialog oDlg Centered On Init fRefresh()
	// Painel do rodap้


Return

Static function fRefresh()

	Local bOk			:= {|| fValGravar() }
	Local bCancel   	:= {|| fBtnCancel() }
	Local aButtons		:= {}

	EnchoiceBar(oDlg,bOk,bCancel,,aButtons)
	oMark:Refresh()
	oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED392    บAutor  ณWillian Wamser    บ Data ณ  15/02/2021    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa projeto na grade na grade do componente oMark. 	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPesquisar()
	**************************
	Local cPesquisa := Space(200)

	Local nPosProdut :=gdFieldPos("Z35_PRODUT" , oMark:aHeader)
	//Local nPosCdProd :=gdFieldPos("Z15_PRODUT" , oMark:aHeader)

	Local aOpc 		:= {"1 - C๓d. Produto","2 - Desc. Produto","3 - C๓d. OEM","4 - Ano Inicial","5 - Ano Final","6 - C๓d. Sub. Cat. Site","7 - Desc. Sub. Cat. Site"}
	Local cCombo    := space(1)
	Local nPos		:=0

	oMainWnd:ReadClientCoords()

	oJanPesq:= msDialog():New(0,0,057,365,"Pesquisa - Produtos por modelo",,,.F.,,,,,oMainWnd,.T.,,,.F.)

	oCombo := TComboBox():New(10,010, bSetGet(cCombo), aOpc, 70, 20, oJanPesq,,,,,,.T.,,,)
	oPesquisa := TGet():New(10,85,bSetGet(cPesquisa),oJanPesq,60,14,,,,,,,,.T.,,,{||.T.})

	oBotao := TButton():New(10,150,"&Pesquisar",oJanPesq,{|| oJanPesq:End()},30,16 ,,,,.T.)

	Activate msDialog oJanPesq Centered
	cTmp := AllTrim(substr(cCombo , 1 , At("-",cCombo)-1))

	If cPesquisa != " "
		If(cTmp=="1".or.cTmp=="6")
			nPos := aScan(oMark:aCols , {|x| Upper(AllTrim(x[nPosProdut])) == Upper(AllTrim(cPesquisa)) })
		ElseIf(cTmp=="2".or.cTmp=="7".or.cTmp=="3".or.cTmp=="4".or.cTmp=="5")
			nPos:=U_PsqArray(oMark:aCols,VAL(cTmp),AllTrim(cPesquisa))
		EndIf

		If nPos<>0
			oMark:oBrowse:nAt:=nPos
			oMark:oBrowse:refresh()
		Else
			Aviso("Pesquisa - Produtos por modelo","Nใo foi encontrado nenhum registro com o conte๚do pesquisado, por favor, verifique.",{"Ok"})
		Endif
	End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED391     บAutor  Willian Wamser    บ Data ณ  22/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evendo do botใo Cancelar			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnCancel()

	If(nOpcao<>7)
		oDlg:End()
	Else
	
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  04/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo OnChange do campo oIptClient       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fCngSegmen(cCodSegmen)

	DBSelectArea("Z32")
	DbSetOrder(1)
	DBSeek(xFilial("Z32")+cCodSegmen)
	cIptDsSegm:= Z32->Z32_DESCRI
	DBCloseArea("Z32")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  04/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo OnChange do campo oIptClient       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fCngFabric(cCodFabric)

	DBSelectArea("Z01")
	DbSetOrder(1)
	DBSeek(xFilial("Z01")+cCodFabric)
	cIptDsFabr:= Z01->Z01_DESCRI
	DBCloseArea("Z01")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED391     บAutor  Willian Wamser    บ Data ณ  20/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMark                                                บฑฑ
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

	/*
	SX3->(dbSeek("Z35_PRODUT"))
	Aadd(aHdr,{"Produto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD391APd()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "Z35_PRODUT", 4,"Produto",,,,"U_VD391APd()")

	/*
	SX3->(dbSeek("B1_DESC"))
	Aadd(aHdr,{"Desc. Produto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "B1_DESC", 4,"Desc. Produto")
	
	
	
	//SX3->(dbSeek("Z33_CODOEM"))
	//Aadd(aHdr,{"C๓d. OEM" , SX3->X3_CAMPO , SX3->X3_PICTURE , 50  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,"",,.F./*Obrigatorio = nao*/})
	U_SX3RETRG(aHdr, "Z33_CODOEM", 4,"C๓d. OEM",,,,,.F.)

	/*
	SX3->(dbSeek("Z35_ANOINI"))
	Aadd(aHdr,{"Ano Inicial" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD391ALT()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "Z35_ANOINI", 4,"Ano Inicial",,,,"U_VD391ALT()")

	/*
	SX3->(dbSeek("Z35_ANOFIM"))
	Aadd(aHdr,{"Ano Final" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD391ALT()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr, "Z35_ANOFIM", 4,"Ano Final",,,,"U_VD391ALT()")
		
	Aadd(aHdr,{"Registro","RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

	Aadd(aHdr,{"Alterado","EDITADO", "" , 3 , 0,"",.F.,"","","","" ,"","","",""})

Return aHdr

User Function VD391ALT()
	
	oMark:aCols[oMark:nAt][7]:=.T.

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED391     บAutor  ณWillian Wamser    บ Data ณ  03/02/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para alterar a descri็ใo do PRODUTO e OEM na oMark. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD391APd()

	Local nPosDsProd:=gdFieldPos("B1_DESC" ,oMark:aHeader)
	Local nPosCodOEM:=gdFieldPos("Z33_CODOEM" ,oMark:aHeader)
	Local cOEM:=""


	DBSelectArea("SB1")
	DbSetOrder(1)
	DBSeek(xFilial("SB1")+&(READVAR()))
	oMark:aCols[oMark:nat][nPosDsProd]:= SB1->B1_DESC
	oMark:oBrowse:Refresh()
	DBCloseArea("SB1")

	cOEM:=fConcatOEM(&(READVAR()))

	/*DBSelectArea("Z33")
	DbSetOrder(3)
	DBSeek(xFilial("Z33")+&(READVAR())+cIptCdMod)*/
	oMark:aCols[oMark:nat][nPosCodOEM]:=cOEM
	oMark:oBrowse:Refresh()
	//DBCloseArea("Z33")

	U_VD391ALT()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED391     บAutor  ณWillian Wamser    บ Data ณ  03/02/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para alterar a descri็ใo da sub. Cat. Site na oMark.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD391SCS()

	Local nPosDsSCS:=gdFieldPos("Z34_NOME" ,oMark:aHeader)

	DBSelectArea("Z34")
	DbSetOrder(1)
	DBSeek(xFilial("Z34")+&(READVAR()))
	oMark:aCols[oMark:nat][nPosDsSCS]:= Z34->Z34_DESCRI
	oMark:oBrowse:Refresh()
	DBCloseArea("Z34")

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED336      บAutor  Willian Wamser    บ Data ณ  20/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo pela valida็ใo dos dados da tela antes de salvar    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValGravar()

	Local aZ03Dados:={}

	If(nOpcao <> 2)//se ta em visualizar nใo fa็o nada e fecho a tela
		If(nOpcao <> 5)

			If (Empty(cIptDesc) .or. (cIptDesc==""))
				Alert("Por favor, preencha o campo Desc. Modelo.")
				oIptDscMod:SetFocus()
			ElseIf (Empty(cCbxExport))
				Alert("Por favor, preencha o campo Exporta็ใo.")
				oCbxExport:SetFocus()

			ElseIf(Empty(cIptCC) .or. (cIptCC==""))
				Alert("Por favor, preencha o campo Cilindrada.")
				oIptCC:SetFocus()
			ElseIf(!U_391CsCc(cIptCC))
				Alert("Por favor, verifique a cilindrada, pois o a mesma nใo existe no cadastro.")
				oIptCC:SetFocus()

			ElseIf(Empty(cIptSegmen) .or. (cIptSegmen==""))
				Alert("Por favor, preencha o campo Segmento.")
				oIptSegmen:SetFocus()
			ElseIf(!U_391CsSeg(cIptSegmen))
				Alert("Por favor, verifique o c๓digo do segmento, pois o c๓digo nใo ้ vแlido.")
				oIptSegmen:SetFocus()

			ElseIf(Empty(cIptFabric) .or. (cIptFabric==""))
				Alert("Por favor, preencha o campo Fabricante.")
				oIptFabric:SetFocus()
			ElseIf(!U_391CsFab(cIptFabric))
				Alert("Por favor, verifique o c๓digo do fabricante, pois o c๓digo nใo ้ vแlido.")
				oIptFabric:SetFocus()

			ElseIf (fValGrade())
				//Fun็ใo fValGrade valida e da o aviso ao usuแrio.
			Else
				If(nOpcao = 3)
					MsgRun("Aguarde, gravando o registro..",,{||fInsere()})
					Aviso("Projeto - Inclusใo","Projeto salvo com sucesso!",{"Ok"})
					//fAtzGrade()
					Close(oDlg)
				ElseIf(nOpcao = 4)

					aZ03Dados:=fRetChave(nRecnoZ03)

					MsgRun("Aguarde, gravando o registro..",,{||fAltera()})
					
					fDpsAlterar(aZ03Dados)//Evento depois de alterar

					//fAtzGrade()

					Aviso("Produtos por modelo - Edi็ใo","Dados salvos com sucesso!",{"Ok"})
					Close(oDlg)
				ElseIf(nOpcao = 7)
					Close(oDlg)
				EndIf
			EndIf
		Else
			If(Aviso("Produtos por modelo - Exclusใo","Deseja realmente excluir o modelo "+cIptCdMod+"?",{"Sim","Nao"})=1)
				fExcluiZ03(nRecnoZ03)
			Else
				Aviso("Produtos por modelo - Exclusใo","Opera็ใo abortada!",{"Ok"})
				Close(oDlg)
			Endif
		EndIf


	Else
		Close(oDlg)
	EndIf

Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED391      บAutor  Willian Wamser    บ Data ณ  05/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna a chave do modelo p/  recno do parametroบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetChave(nRecno)

	Local cQuery:=""
	Local aRetorno:={}

	cQuery+=" SELECT "
	cQuery+="  Z03_FABRIC, "
	cQuery+="  Z03_SEGMEN, "
	cQuery+="  Z03_CC, "
	cQuery+="  Z03_CODIGO "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("Z03")+" "
	cQuery+=" WHERE  "
	cQuery+="  D_E_L_E_T_ <> '*' "
	cQuery+="  AND "
	cQuery+="  Z03_FILIAL='"+xFilial("Z03")+"' "
	cQuery+="  AND "
	cQuery+="  R_E_C_N_O_='"+str(nRecno)+"' "

	If Select("QRYZ03") <> 0
		QRYZ03->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ03"

	IF (QRYZ03->(!Eof()))
		AAdd(aRetorno,QRYZ03->Z03_FABRIC)
		AAdd(aRetorno,QRYZ03->Z03_SEGMEN)
		AAdd(aRetorno,QRYZ03->Z03_CC)
		AAdd(aRetorno,QRYZ03->Z03_CODIGO)
	EndIf

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED391      บAutor  Willian Wamser    บ Data ณ  05/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo executada depois de salvar os dados.				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDpsAlterar(aZ03Dados)

	Local cQryUpdate:=""
	Local nStatusDel:=0

	If(cIptCC<>aZ03Dados[3] .or. cIptSegmen<>aZ03Dados[2] .or. cIptFabric<>aZ03Dados[1])
	
		cQryUpdate+=" UPDATE "
		cQryUpdate+=" 	"+RetSqlName("Z35")+" "
		cQryUpdate+=" SET "

		cQryUpdate+=" 	Z35_CC='"+cIptCC+"', "
		cQryUpdate+=" 	Z35_SEGMEN='"+cIptSegmen+"', "
		cQryUpdate+="   Z35_DTHRAL='"+U_DataHora()+"', "            
		cQryUpdate+=" 	Z35_FABRIC='"+cIptFabric+"' "

		cQryUpdate+=" WHERE "
		cQryUpdate+=" 	D_E_L_E_T_<>'*' "
		cQryUpdate+=" 	AND "
		cQryUpdate+=" 	Z35_FILIAL='"+xFilial("Z35")+"' "
		cQryUpdate+=" 	AND "
		cQryUpdate+=" 	Z35_MODELO='"+aZ03Dados[4]+"' "
		cQryUpdate+=" 	AND "
		cQryUpdate+=" 	Z35_CC='"+aZ03Dados[3]+"' "
		cQryUpdate+=" 	AND "
		cQryUpdate+=" 	Z35_SEGMEN='"+aZ03Dados[2]+"' "
		cQryUpdate+=" 	AND "
		cQryUpdate+=" 	Z35_FABRIC='"+aZ03Dados[1]+"' "

		nStatusDel := TCSqlExec(cQryUpdate)

		if (nStatusDel < 0)
			FWLogMsg("INFO", /*cTransactionId*/, "VED391", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		Else
			FWLogMsg("INFO", /*cTransactionId*/, "VED391", /*cCategory*/, /*cStep*/, /*cMsgId*/, "fDpsAlterar(): Update executado com sucesso.", /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		EndIf

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED391      บAutor  Willian Wamser    บ Data ณ  04/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo consulta se c๓digo do segmento realmente existe.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 391CsSeg(cCodSegmen)

	Local lRetorno:=.F.

	DBSelectArea("Z32")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("Z32")+cCodSegmen)
	DBCloseArea("Z32")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED391      บAutor  Willian Wamser    บ Data ณ  04/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo consulta se c๓digo da cilindrada realmente existe.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 391CsCc(cCodCc)

	Local lRetorno:=.F.

	DBSelectArea("Z02")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("Z02")+cCodCc)
	DBCloseArea("Z02")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED391      บAutor  Willian Wamser    บ Data ณ  04/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo consulta se c๓digo do fabricante realmente existe.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 391CsFab(cCodFabric)

	Local lRetorno:=.F.

	DBSelectArea("Z01")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("Z01")+cCodFabric)
	DBCloseArea("Z01")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED336      บAutor  Willian Wamser    บ Data ณ  25/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo consulta se c๓digo de produto realmente existe.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConProdut(cCodProdut)

	Local lRetorno:=.F.

	if(Len(AllTrim(cCodProdut))<15)
		cCodProdut:=cCodProdut+' '
	EndIf

	DBSelectArea("SB1")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("SB1")+cCodProdut)
	DBCloseArea("SB1")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED336      บAutor  Willian Wamser    บ Data ณ  03/02/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Consulta se c๓digo da sub Cat Site realmente existe.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConSuCaSi(cCodSuCaSi)

	Local lRetorno:=.F.

	DBSelectArea("Z34")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("Z34")+cCodSuCaSi)
	DBCloseArea("Z34")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED336      บAutor  Willian Wamser    บ Data ณ  20/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por validar grade oMark antes de gravar บฑฑ
ฑฑบ			 ณ os dados.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValGrade()

	Local i:=1
	Local lErro:=.F.

	Local nPosProdut:=gdFieldPos("Z35_PRODUT" ,oMark:aHeader)
	Local nPosSucasi:=gdFieldPos("Z35_SUCASI" ,oMark:aHeader)
	Local nPosAnoini:=gdFieldPos("Z35_ANOINI" ,oMark:aHeader)
	Local nPosAnoFim:=gdFieldPos("Z35_ANOFIM" ,oMark:aHeader)
	//Local nPosCodOEM:=gdFieldPos("Z35_CODOEM" ,oMark:aHeader)

	while ((i<= Len(oMark:aCols)) .and. (lErro=.F.))

		If(oMark:aCols[i][8]=.F.)

			If (oMark:aCols[i][nPosProdut]="" .or. Empty(oMark:aCols[i][nPosProdut]))
				lErro:=.T.
				Alert("Por favor, preencha a o produto na linha "+cValToChar(i)+" da grade.")
			ElseIf (!fConProdut(oMark:aCols[i][nPosProdut]))
				lErro:=.T.
				Alert("Por favor, verifique o c๓digo do produto na linha "+cValToChar(i)+" da grade, ele nใo ้ vแlido.")
			/*ElseIf (oMark:aCols[i][nPosCodOEM]<>''.and. !Empty(oMark:aCols[i][nPosCodOEM]) .and. (!fValOEM(oMark:aCols[i][nPosProdut],oMark:aCols[i][nPosCodOEM])))
					lErro:=.T.
					Alert("Por favor, verifique o c๓digo OEM "+AllTrim(oMark:aCols[i][nPosCodOEM])+" na linha "+cValToChar(i)+" da grade, o mesmo nใo existe para o produto "+Alltrim(oMark:aCols[i][nPosProdut])+".")
			*/
			ElseIf (fValItemRp())
				lErro:=.T.
			ElseIf (oMark:aCols[i][nPosAnoini]="" .or. Empty(oMark:aCols[i][nPosAnoini]))
				lErro:=.T.
				Alert("Por favor, preencha o ano inicial na linha "+cValToChar(i)+" da grade.")
			ElseIf (AllTrim(oMark:aCols[i][nPosAnoFim])<>"" .and. AllTrim(oMark:aCols[i][nPosAnoini])<>"" .and. (Val(oMark:aCols[i][nPosAnoini])>Val(oMark:aCols[i][nPosAnoFim])) )
				lErro:=.T.
				Alert("Por favor, verifique o ano inicial na linha "+cValToChar(i)+" da grade, o mesmo nใo pode ser maior que o ano final.")

			/*ElseIf (oMark:aCols[i][nPosSucasi]="" .or. Empty(oMark:aCols[i][nPosSucasi]))
				lErro:=.T.
				Alert("Por favor, preencha a sub categoria site na linha "+cValToChar(i)+" da grade.")*/
			
			/*ElseIf ( (oMark:aCols[i][nPosSucasi]<>"" .AND. !Empty(oMark:aCols[i][nPosSucasi])) .AND. !fConSuCaSi(oMark:aCols[i][nPosSucasi]))
				lErro:=.T.
				Alert("Por favor, verifique o c๓digo da sub categoria site na linha "+cValToChar(i)+" da grade, ele nใo ้ vแlido.")*/
			EndIf

		EndIf

		i+=1

	EndDo
	
Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED391      บAutor  Willian Wamser    บ Data ณ  08/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que valida se o c๓digo OEM repassada ้ valido.      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fValOEM(cProduto,cOEM)

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+="	SELECT "
	cQuery+="	 Z33_CODOEM "
	cQuery+="	FROM "
	cQuery+="	 "+RetSqlName("Z33")+" Z33 "
	cQuery+="	WHERE "
	cQuery+="	 Z33.Z33_PRODUT='"+cProduto+"' "
	cQuery+="	 AND "
	cQuery+="	 Z33.Z33_CODOEM='"+cOEM+"' "
	cQuery+="	 AND "
	cQuery+="	 Z33.Z33_FILIAL='"+xFilial("Z33")+"' "
	cQuery+="	 AND "
	cQuery+="	 Z33.D_E_L_E_T_<>'*' "

	If Select("QRYZ33") <> 0
		QRYZ33->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ33"

	IF (QRYZ33->(!Eof()))

		lRetorno:=.T.

	EndIf

Return lRetorno*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED391      บAutor  Willian Wamser    บ Data ณ  04/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo por percorrer a grade e validar itens com mesmo     บฑฑ
ฑฑบDesc.     ณ Produto.												      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValItemRp()

	Local i:=1
	Local iErro:=0
	Local j:=1
	Local jErro:=0
	Local lErro:=.F.

	Local nPosProdut:=gdFieldPos("Z35_PRODUT" ,oMark:aHeader)
	Local nPosAnoini:=gdFieldPos("Z35_ANOINI" ,oMark:aHeader)
	Local nPosAnoFim:=gdFieldPos("Z35_ANOFIM" ,oMark:aHeader)

	While(i<=Len(oMark:aCols).and. (lErro=.F.))
		While(j<=Len(oMark:aCols).and. (lErro=.F.))

			If(i<>j)
				If((oMark:aCols[i][8]=.F.).and.(oMark:aCols[j][8]=.F.))
					If(oMark:aCols[i][nPosProdut]==oMark:aCols[j][nPosProdut] .AND. oMark:aCols[i][nPosAnoini]==oMark:aCols[j][nPosAnoini] .AND. oMark:aCols[i][nPosAnoFim]==oMark:aCols[j][nPosAnoFim])
						lErro:=.T.
						iErro:=i
						jErro:=j
					EndIf
				EndIf
			EndIf

			j+=1
		EndDo
		j:=1
		i+=1
	EndDo
	If(lErro)
		Alert("Por favor, verifique o c๓digo do produto nas linhas "+cValToChar(iErro)+" e "+cValToChar(jErro)+" da grade, sใo os mesmos c๓digos de produto com o mesmo ano de fabrica็ใo.")
	EndIf
Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED391      บAutor  Willian Wamser    บ Data ณ  04/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir os dados na Z03010.	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsere()

	Reclock("Z03" , .T.)

	Z03->Z03_CODIGO:=cIptCdMod
	Z03->Z03_DESCRI:=cIptDesc
	Z03->Z03_CC:=cIptCC
	Z03->Z03_SEGMEN:= cIptSegmen
	Z03->Z03_EXPORT:= cCbxExport
	Z03->Z03_FABRIC:= cIptFabric
	Z03->Z03_FILIAL:= xFilial("Z03")
	Z03->Z03_DTHRAL:=U_DataHora()

	Z03->(MSUnlock())

	fInsAltZ35()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED391      บAutor  Willian Wamser    บ Data ณ  04/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alterar os dados na Z03010.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAltera()

	DbSelectArea('Z03')
	Z03->(DbGoTo(nRecnoZ03))

	Reclock("Z03" , .F.)

	Z03->Z03_DESCRI:=cIptDesc
	Z03->Z03_CC:=cIptCC
	Z03->Z03_SEGMEN:= cIptSegmen
	Z03->Z03_EXPORT:= cCbxExport
	Z03->Z03_FABRIC:= cIptFabric
	Z03->Z03_DTHRAL:=U_DataHora()

	Z03->(MSUnlock())

	fInsAltZ35()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED336      บAutor  Willian Wamser    บ Data ณ  03/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir/alterar os dados na Z35010. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsAltZ35()

	Local i:=1
	Local cqueryDel:=""
	Local nStatusDel:=0

	Local nPosProdut:=gdFieldPos("Z35_PRODUT" ,oMark:aHeader)
	Local nPosSuCaSi:=gdFieldPos("Z35_SUCASI" ,oMark:aHeader)
	Local nPosAnoIni:=gdFieldPos("Z35_ANOINI" ,oMark:aHeader)
	Local nPosAnoFim:=gdFieldPos("Z35_ANOFIM" ,oMark:aHeader)
	//Local nPosCodOEM:=gdFieldPos("Z35_CODOEM" ,oMark:aHeader)
	Local nPosRecno:=gdFieldPos("RECNO" ,oMark:aHeader)

	while (i<= Len(oMark:aCols))

		If(oMark:aCols[i][8]=.F.)

			If(Empty(oMark:aCols[i][nPosRecno]))

				Reclock("Z35" , .T.)

				Z35->Z35_PRODUT:=oMark:aCols[i][nPosProdut]
				//Z35->Z35_SUCASI:=oMark:aCols[i][nPosSuCaSi]
				Z35->Z35_ANOINI:=oMark:aCols[i][nPosAnoIni]
				Z35->Z35_ANOFIM:=oMark:aCols[i][nPosAnoFim]
				//Z35->Z35_CODOEM:=oMark:aCols[i][nPosCodOEM]

				Z35->Z35_MODELO:=cIptCdMod
				Z35->Z35_SEGMEN:=cIptSegmen
				Z35->Z35_FABRIC:=cIptFabric
				Z35->Z35_CC:=cIptCC
				Z35->Z35_DTHRAL:=U_DataHora()

				Z35->(MSUnlock())

			ElseIf(!Empty(oMark:aCols[i][nPosRecno]))

				if(oMark:aCols[i][7])

					cqueryDel+=" UPDATE "
					cqueryDel+=" "+RetSqlName("Z35")+" "
					cqueryDel+=" SET "
					cqueryDel+=" Z35_PRODUT = '"+oMark:aCols[i][nPosProdut]+"', "
					//cqueryDel+=" Z35_SUCASI = '"+oMark:aCols[i][nPosSuCaSi]+"', "
					cqueryDel+=" Z35_DTHRAL='"+U_DataHora()+"', "
					cqueryDel+=" Z35_ANOINI='"+oMark:aCols[i][nPosAnoIni]+"', "
					cqueryDel+=" Z35_ANOFIM= '"+oMark:aCols[i][nPosAnoFim]+"' "
					//cqueryDel+=" Z35_CODOEM= '"+oMark:aCols[i][nPosCodOEM]+"' "
					cqueryDel+=" WHERE "
					cqueryDel+=" R_E_C_N_O_ = '"+cValToChar(oMark:aCols[i][nPosRecno])+"' "
					cqueryDel+=" AND "
					cqueryDel+=" D_E_L_E_T_<>'*' "
					cqueryDel+=" AND "
					cqueryDel+=" Z35_FILIAL='"+xFilial("Z35")+"' "

					nStatusDel := TCSqlExec(cqueryDel)

					if (nStatusDel < 0)
						
						FWLogMsg("INFO", /*cTransactionId*/, "VED391", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
					endif

					cqueryDel:=""
				EndIf
			EndIf
		Else
			If(!Empty(oMark:aCols[i][nPosRecno]))
				//Exclui item da base
				U_392ExZ35(oMark:aCols[i][nPosRecno])
			EndIf
		EndIf

		i+=1

	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED391      บAutor  Willian Wamser    บ Data ณ  03/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por excluir o registro na Z35. 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 392ExZ35(nRecno)

	Local cQryDel:=""
	Local nStatusDel:=0

	cQryDel+=" UPDATE "
	cQryDel+=" 	"+RetSqlName("Z35")+" "
	cQryDel+=" SET "
	cQryDel+=" 	D_E_L_E_T_='*', "
	cQryDel+="  Z35_DTHRAL='"+U_DataHora()+"', "   
	cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
	cQryDel+=" WHERE "
	cQryDel+=" 	R_E_C_N_O_='"+cValToChar(nRecno)+"' "
	cQryDel+=" 	AND "
	cQryDel+=" 	D_E_L_E_T_<>'*' "
	cQryDel+=" 	AND "
	cQryDel+=" 	Z35_FILIAL='"+xFilial("Z35")+"' "

	nStatusDel := TCSqlExec(cQryDel)

	if (nStatusDel < 0)
		FWLogMsg("INFO", /*cTransactionId*/, "VED391", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED336      บAutor  Willian Wamser    บ Data ณ  20/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alterar os dados na Z15010 e Z17010.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDados(nRecno)

	Local cQuery:=""

	cQuery+=" 	SELECT "
	cQuery+=" 	 	Z03.Z03_CODIGO, "
	cQuery+=" 	 	Z03.Z03_DESCRI, "
	cQuery+=" 	 	Z03.Z03_EXPORT, "
	cQuery+=" 	 	Z03.Z03_SEGMEN, "
	cQuery+=" 	 	Z32.Z32_DESCRI, "
	cQuery+=" 	 	Z03.Z03_FABRIC, "
	cQuery+=" 	 	Z01.Z01_DESCRI, "
	cQuery+=" 	 	Z03.Z03_CC, "
	cQuery+=" 	 	Z02.Z02_DESCRI "
	cQuery+=" 	FROM "
	cQuery+=" 		"+RetSqlName("Z03")+" Z03 "

	cQuery+=" 			INNER JOIN "+RetSqlName("Z32")+" Z32 ON Z32.Z32_CODIGO = Z03.Z03_SEGMEN "
	cQuery+=" 			AND Z32.D_E_L_E_T_ <> '*' "

	cQuery+=" 			LEFT JOIN "+RetSqlName("Z01")+" Z01 ON Z01.Z01_CODIGO = Z03.Z03_FABRIC "
	cQuery+=" 			AND Z01.D_E_L_E_T_ <> '*' "

	cQuery+=" 			INNER JOIN "+RetSqlName("Z02")+" Z02 ON Z02.Z02_CODIGO = Z03.Z03_CC "
	cQuery+=" 			AND Z02.D_E_L_E_T_ <> '*' "

	cQuery+=" 	WHERE "
	cQuery+=" 		Z03.R_E_C_N_O_ = '"+cValToChar(nRecno)+"' "
	cQuery+=" 		AND "
	cQuery+=" 		Z03.D_E_L_E_T_<>'*' "

	If Select("QRYZ03") <> 0
		QRYZ03->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ03"

	IF (QRYZ03->(!Eof()))

		cIptCdMod:=QRYZ03->Z03_CODIGO
		cIptDesc:=QRYZ03->Z03_DESCRI
		cCbxExport:=QRYZ03->Z03_EXPORT
		cIptSegmen:=QRYZ03->Z03_SEGMEN
		cIptDsSegm:=QRYZ03->Z32_DESCRI
		cIptFabric:=Z03_FABRIC
		cIptDsFabr:=Z01_DESCRI
		cIptCC:=Z03_CC

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED336      บAutor  Willian Wamser    บ Data ณ  20/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alterar os dados na Z17010.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ35(cModelo,cCC,cSegmento,cFabricante)

	Local cQuery:=""
	Local aItens:={}
	Local cOEM:=""

	cQuery+=" SELECT "
	cQuery+=" 	Z35.Z35_PRODUT, "
	//cQuery+=" 	Z35.Z35_SUCASI, "
	cQuery+=" 	Z35.Z35_ANOINI, "
	cQuery+=" 	Z35.Z35_ANOFIM, "
	cQuery+=" 	SB1.B1_DESC, "
	//cQuery+=" 	Z34.Z34_NOME, "
	//cQuery+=" 	Z35.Z35_CODOEM, "
	cQuery+=" 	Z33.Z33_CODOEM, "
	cQuery+=" 	Z35.R_E_C_N_O_ RECNO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z35")+" Z35 "

	cQuery+=" 		INNER JOIN "+RetSqlName("SB1")+" SB1 ON "
	cQuery+=" 			SB1.B1_COD=Z35.Z35_PRODUT AND SB1.D_E_L_E_T_<>'*' AND SB1.B1_FILIAL='"+xFilial("SB1")+"' "

	cQuery+=" 		LEFT JOIN "+RetSqlName("Z34")+" Z34 ON "
	cQuery+=" 			Z34.Z34_CODIGO=Z35.Z35_SUCASI AND Z34.D_E_L_E_T_<>'*' AND Z34.Z34_FILIAL='"+xFilial("Z34")+"' "

	cQuery+=" 		LEFT JOIN "+RetSqlName("Z33")+" Z33 ON "
	cQuery+=" 			Z33.Z33_PRODUT=SB1.B1_COD AND Z33.D_E_L_E_T_<>'*' AND Z33.Z33_FILIAL='"+xFilial("Z33")+"' AND Z33.Z33_MODELO=Z35.Z35_MODELO "

	cQuery+=" WHERE "
	cQuery+="  Z35.D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  Z35.Z35_MODELO='"+cModelo+"' "
	cQuery+="  AND "
	cQuery+="  Z35.Z35_SEGMEN='"+cSegmento+"' "
	cQuery+="  AND "
	cQuery+="  Z35.Z35_FABRIC='"+cFabricante+"' "
	cQuery+="  AND "
	cQuery+="  Z35.Z35_CC='"+cCC+"' "
	cQuery+="  AND "
	cQuery+="  Z35.Z35_FILIAL='"+xFilial("Z35")+"' "
	cQuery+="  ORDER BY RECNO "

	If Select("QRYZ35") <> 0
		QRYZ35->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ35"

	While QRYZ35->(!Eof())

		cOEM:=fConcatOEM(Z35_PRODUT)

		aadd(aItens,{QRYZ35->Z35_PRODUT,QRYZ35->B1_DESC,cOEM/*QRYZ35->Z33_CODOEM*/,QRYZ35->Z35_ANOINI,QRYZ35->Z35_ANOFIM,/*QRYZ35->Z35_SUCASI,QRYZ35->Z34_NOME,*/QRYZ35->RECNO,.F.,.F.})

		QRYZ35->(Dbskip())
	End

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED391      บAutor  Willian Wamser    บ Data ณ  14/04/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel 										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function fAtzGrade()

	Local aItens:={}

	aItens:=fgetDadZ35(cIptCdMod,cIptCC,cIptSegmen,cIptFabric)

	oMark:aCols:=aItens
	oMark:oBrowse:Refresh()
	oDlg:Refresh()

Return*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED391      บAutor  Willian Wamser    บ Data ณ  26/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel criar string para concatenar os c๓digos บฑฑ
ฑฑบDesc.     ณ OEM do produto do parโmetro sem filtrar por modelo.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConcatOEM(cProduto)

	Local cQuery:=""
	Local cRetorno:=""

	cQuery+="	SELECT "
	cQuery+="	 Z33_CODOEM "
	cQuery+="	FROM "
	cQuery+="	 "+RetSqlName("Z33")+" "
	cQuery+="	WHERE "
	cQuery+="	 D_E_L_E_T_<>'*' "
	cQuery+="	 AND "
	cQuery+="	 Z33_FILIAL='"+xFilial("Z33")+"' "
	cQuery+="	 AND "
	cQuery+="	 Z33_PRODUT ='"+cProduto+"' "

	If Select("QRYZ33") <> 0
		QRYZ33->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ33"

	While QRYZ33->(!Eof())

		cRetorno+=AllTrim(QRYZ33->Z33_CODOEM)+","

		QRYZ33->(Dbskip())
	EndDo

	cRetorno:=SUBSTR(cRetorno,1,Len(cRetorno)-1)

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED391      บAutor  Willian Wamser    บ Data ณ  04/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por excluir o registro na Z03 e Z35.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExcluiZ03(nRecno)

	Local cQryDel:=""
	Local cQryDelZ35:=""
	Local nStatusDel:=0

	cQryDel+=" UPDATE "
	cQryDel+=" 	"+RetSqlName("Z03")+" "
	cQryDel+=" SET "
	cQryDel+=" 	D_E_L_E_T_='*' "
	cQryDel+=" WHERE "
	cQryDel+=" 	R_E_C_N_O_='"+cValToChar(nRecno)+"' "
	cQryDel+=" 	AND "
	cQryDel+=" 	D_E_L_E_T_<>'*' "
	cQryDel+=" 	AND "
	cQryDel+=" 	Z03_FILIAL='"+xFilial("Z03")+"' "

	nStatusDel := TCSqlExec(cQryDel)

	if (nStatusDel < 0)
		FWLogMsg("INFO", /*cTransactionId*/, "VED391", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	Else

		cQryDelZ35+=" UPDATE "
		cQryDelZ35+=" 	"+RetSqlName("Z35")+" "
		cQryDelZ35+=" SET "
		cQryDelZ35+=" 	D_E_L_E_T_='*', "
		cQryDelZ35+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
		cQryDelZ35+=" WHERE "
		cQryDelZ35+=" 	D_E_L_E_T_<>'*' "
		cQryDelZ35+=" 	AND "
		cQryDelZ35+=" 	Z35_FILIAL='"+xFilial("Z35")+"' "
		cQryDelZ35+=" 	AND "
		cQryDelZ35+=" 	Z35_MODELO='"+cIptCdMod+"' "
		cQryDelZ35+=" 	AND "
		cQryDelZ35+=" 	Z35_CC='"+cIptCC+"' "
		cQryDelZ35+=" 	AND "
		cQryDelZ35+=" 	Z35_SEGMEN='"+cIptSegmen+"' "
		cQryDelZ35+=" 	AND "
		cQryDelZ35+=" 	Z35_FABRIC='"+cIptFabric+"' "

		nStatusDel := TCSqlExec(cQryDelZ35)

		if (nStatusDel < 0)
			FWLogMsg("INFO", /*cTransactionId*/, "VED391", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
		Else
			Aviso("Produtos por modelo - Exclusใo","Modelo excluํdo com sucesso!",{"Ok"})
			Close(oDlg)
		Endif

	Endif

Return
