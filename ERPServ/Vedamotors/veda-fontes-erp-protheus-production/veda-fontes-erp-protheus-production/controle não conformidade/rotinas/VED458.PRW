#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"
#INCLUDE "PROTHEUS.CH"

Static Function fAjusteSx1(cPerg)
	**********************************

	U_XPutSx1(cPerg,"01","Dt. Registro Inicial"		,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Dt. Registro Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Dt. Registro Final"  		,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Dt. Registro Final"},{""},{""})
	
	U_XPutSx1(cPerg,"03","Dt. Ocorr๊ncia Inicial"	,"","","mv_ch3","D",8,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Dt. Ocorr๊ncia Inicial"},{""},{""})
	U_XPutSx1(cPerg,"04","Dt. Ocorr๊ncia Final"  	,"","","mv_ch4","D",8,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Dt. Ocorr๊ncia Final"},{""},{""})
	
	U_XPutSx1(cPerg,"05","Dt. Previsใo Inicial"		,"","","mv_ch5","D",8,0,1,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"Dt. Previsใo Inicial"},{""},{""})
	U_XPutSx1(cPerg,"06","Dt. Previsใo Final"  		,"","","mv_ch6","D",8,0,1,"G","","","","","mv_par06","","","","","","","","","","","","","","","","",{"Dt. Previsใo Final"},{""},{""})
	
	U_XPutSx1(cPerg,"07","FNC Inicial"				,"","","mv_ch7","C",15,0,1,"G","","QI2","","","mv_par07","","","","","","","","","","","","","","","","",{"FNC Inicial"},{""},{""})
	U_XPutSx1(cPerg,"08","FNC Final"				,"","","mv_ch8","C",15,0,1,"G","","QI2","","","mv_par08","","","","","","","","","","","","","","","","",{"FNC Final"},{""},{""})
	
	U_XPutSx1(cPerg,"09","Atendimento Inicial"		,"","","mv_ch9","C",6,0,1,"G","","SUC","","","mv_par09","","","","","","","","","","","","","","","","",{"Atendimento Inicial"},{""},{""})
	U_XPutSx1(cPerg,"10","Atendimento Final"		,"","","mv_ch10","C",6,0,1,"G","","SUC","","","mv_par10","","","","","","","","","","","","","","","","",{"Atendimento Final"},{""},{""})
	
	U_XPutSx1(cPerg,"11","Cliente Inicial"			,"","","mv_ch11","C",6,0,1,"G","","SA1","","","mv_par11","","","","","","","","","","","","","","","","",{"Cliente Inicial"},{""},{""})
	U_XPutSx1(cPerg,"12","Cliente Final"			,"","","mv_ch12","C",6,0,1,"G","","SA1","","","mv_par12","","","","","","","","","","","","","","","","",{"Cliente Final"},{""},{""})
	
	U_XPutSx1(cPerg,"13","Fornecedor Inicial"		,"","","mv_ch13","C",6,0,1,"G","","SA2","","","mv_par13","","","","","","","","","","","","","","","","",{"Fornecedor Inicial"},{""},{""})
	U_XPutSx1(cPerg,"14","Fornecedor Final"			,"","","mv_ch14","C",6,0,1,"G","","SA2","","","mv_par14","","","","","","","","","","","","","","","","",{"Fornecedor Final"},{""},{""})
	
	U_XPutSx1(cPerg,"15","Produto Inicial"			,"","","mv_ch15","C",15,0,1,"G","","SB1","","","mv_par15","","","","","","","","","","","","","","","","",{"Produto Inicial"},{""},{""})
	U_XPutSx1(cPerg,"16","Produto Final"			,"","","mv_ch16","C",15,0,1,"G","","SB1","","","mv_par16","","","","","","","","","","","","","","","","",{"Produto Final"},{""},{""})
	
	U_XPutSx1(cPerg,"17","Nota Inicial"				,"","","mv_ch17","C",9,0,1,"G","","","","","mv_par17","","","","","","","","","","","","","","","","",{"Nota Inicial"},{""},{""})
	U_XPutSx1(cPerg,"18","Nota Final"				,"","","mv_ch18","C",9,0,1,"G","","","","","mv_par18","","","","","","","","","","","","","","","","",{"Nota Final"},{""},{""})
	
	U_xPutSx1(cPerg,"19","Apenas em aberto"			,"","","mv_ch19","N",1,0,1,"C","","","","","mv_par19","Sim","","","","Nao","","","","","","","","","","","",{"Sim"},{"Nao"})
	
Return

User Function VED458()
	
	Local nRetorno:=0

	nRetorno:=IniValPara()

	If(nRetorno=1)

		MsgRun("Aguarde, carregando..",,{||fCriaTela()})
	
	ElseIf(nRetorno=0)
	
		U_VED458()
	
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED458      บAutor  Willian Wamser    บ Data ณ  06/04/22    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para chamar e validar os parโmetros da tela.        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetono       ณ 0 - Invแlido | 1 - Vแlido | 2 - Cancelado |             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function IniValPara()
	
	Local cPerg:="VED458"
	Local nRetorno:=1

	fAjusteSx1(cPerg)
	If(Pergunte(cPerg,.T.))

		If(Empty(mv_par01))
			Aviso("Apontamento de FNC","O campo 'Dt. Registro Inicial' nใo pode ser vazio.",{"Ok"})
			nRetorno:=0
		ElseIf(Empty(mv_par02))
			Aviso("Apontamento de FNC","O campo 'Dt. Registro Final' nใo pode ser vazio.",{"Ok"})
			nRetorno:=0
		ElseIf(mv_par01>mv_par02)
			Aviso("Apontamento de FNC","O campo 'Dt. Registro Inicial' nใo pode ter uma data maior que o campo 'Dt. Registro Final'.",{"Ok"})
			nRetorno:=0
		
		ElseIf(Empty(mv_par03))
			Aviso("Apontamento de FNC","O campo 'Dt. Ocorr๊ncia Inicial' nใo pode ser vazio.",{"Ok"})
			nRetorno:=0
		ElseIf(Empty(mv_par04))
			Aviso("Apontamento de FNC","O campo 'Dt. Ocorr๊ncia Final' nใo pode ser vazio.",{"Ok"})
			nRetorno:=0
		ElseIf(mv_par03>mv_par04)
			Aviso("Apontamento de FNC","O campo 'Dt. Ocorr๊ncia Inicial' nใo pode ter uma data maior que o campo 'Dt. Ocorr๊ncia Final'.",{"Ok"})
			nRetorno:=0
		
		ElseIf(Empty(mv_par05))
			Aviso("Apontamento de FNC","O campo 'Dt. Previsใo Inicial' nใo pode ser vazio.",{"Ok"})
			nRetorno:=0
		ElseIf(Empty(mv_par06))
			Aviso("Apontamento de FNC","O campo 'Dt. Previsใo Final' nใo pode ser vazio.",{"Ok"})
			nRetorno:=0
		ElseIf(mv_par05>mv_par06)
			Aviso("Apontamento de FNC","O campo 'Dt. Previsใo Inicial' nใo pode ter uma data maior que o campo 'Dt. Previsใo Final'.",{"Ok"})
			nRetorno:=0
		EndIf
	Else
		nRetorno:=2
	EndIf
Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED458      บAutor  Willian Wamser    บ Data ณ  27/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para apontamento dos projetos                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCriaTela()
	********************
	Local aCols:={}
	Local aColsItem:={}
	Local aHeader:= {}
	Local aHdrItem:={}
	Local aUsuQAA:=U_UsuarQAA(RetCodUsr())
	Local aProdQAA:={}

	Private oDlg
	Private oMarkFNC
	Private oMarkApont
	Private lUsAcTotal:=.F. //Variavel utilizada para ver se o usuแrio logado tem permissใo total na tela atrav้s do parโmetro VD_339ACGR.

	If(Len(aUsuQAA)=0)
		Aviso("Apontamento de FNC","Nใo existe um recurso vinculado ao seu usuแrio. Por favor, verifique.",{"Ok"})
		Return
	
	ElseIf(aUsuQAA[1][2]=='' .or. Empty(aUsuQAA[1][2]))
		Aviso("Apontamento de FNC","Nใo existe um produto de custo vinculado ao seu usuแrio no cadastro de Responsแveis/Usuแrios (QNCA070) no m๓dulo 36 - Controle de nใo conformidade. Por favor, verifique.",{"Ok"})
		Return
	Else
		aProdQAA:=U_ConsuSB1(aUsuQAA[1][2])
		If(aProdQAA[1][5]=0 .or. Empty(aProdQAA[1][5]))
			Aviso("Apontamento de FNC","O produto de custo "+AllTrim(aProdQAA[1][1])+" - "+AllTrim(aProdQAA[1][2])+" vinculado ao seu usuแrio/responsแvel estแ com o custo de nใo conformidade com valor zero ou vazio. Por favor, verifique.",{"Ok"})
			Return
		EndIf
	EndIf

	If(At(cValToChar(RetCodUsr()),AllTrim(SuperGetMV("VD458GEREN",.F.,"/C/D/")))<>0)
		lUsAcTotal:=.T.
	EndIf

	dbSelectArea("QI2")
	dbSelectArea("Z50")

	oMainWnd:ReadClientCoords()
	oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Apontamento de FNC"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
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
	aCols:=fgetDadQI2(1)
	
	If(!Empty(aCols))
		oMarkFNC :=MsNewGetDados():New(100,100,100,100,/*visualizacao*/,"AllwaysTrue","AllwaysTrue",,/*{'Z17_RECURS','Z17_ETAPA'}*/,,,,,,oPnlCab,aHeader,aCols)
	Else
		oMarkFNC :=MsNewGetDados():New(100,100,100,100,/*visualizacao*/,"AllwaysTrue","AllwaysTrue",,/*{'Z17_RECURS','Z17_ETAPA'}*/,,,,,,oPnlCab,aHeader,aCols)
	EndIf
	
	oMarkFNC:oBrowse:blDblClick := {|| fDbClkOFnc()}
	oMarkFNC:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	
	If(Len(oMarkFNC:aCols)>0)
		oMarkFNC:oBrowse:SetBlkBackColor({|| GETCLR(oMarkFNC:aCols,oMarkFNC:nAt)})
		oMarkFNC:nAt:=1
	EndIf
			
	//oPnlCabBt

	oBotPesq  := TButton():New(001,02,"&Pesquisar FNC"	,oPnlCabBt,{|| MsgRun("Aguarde, pesquisando FNC...",,{||fPesqFnc()} )}	,55,16,,,,.T.)
	oBotMarDes:= TButton():New(001,59,"&Marca/Desmarca",oPnlCabBt,{|| fbtnMarDes()},55,16,,,,.T.)
	oBotAnxFnc:= TButton():New(001,116,"Anexo FNC",oPnlCabBt,{|| fbtnAnxFnc()},55,16,,,,.T.)
	oBotAltPro:= TButton():New(001,173,"Alterar FNC",oPnlCabBt,{|| fbtnAltFnc()},55,16,,,,.T.)
	oBotVisPro:= TButton():New(001,230,"Visualizar FNC",oPnlCabBt,{|| fbtnVisFnc()},55,16,,,,.T.)
	
	
	//oPnlRodape
	//Grade Item
	aHdrItem := fHeader(1)
	
	oMarkApont :=MsNewGetDados():New(100,100,100,100,/*GD_UPDATE*/,"AllwaysTrue","AllwaysTrue",,/*{'Z17_RECURS','Z17_ETAPA'}*/,,,,,,oPnlRodape,aHdrItem,aColsItem)
	oMarkApont:oBrowse:blDblClick := {|| fDbClkOApt() }
			
	oMarkApont:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	////oPnlRdPeBt
	oBotAtuali:= TButton():New(001,02,"Atualizar",oPnlRdPeBt,{|| MsgRun("Aguarde, atualizando registros da tela..",,{||fBtnAtuali()})},55,16,,,,.T.)
	oBotParam:= TButton():New(001,58,"Parโmetros",oPnlRdPeBt,{|| fBtnParam()},55,16,,,,.T.)
	oBotStart:= TButton():New(001,116,"Iniciar",oPnlRdPeBt,{|| fBtnStart()},55,16,,,,.T.)
	oBotFinish:= TButton():New(001,173,"Finalizar",oPnlRdPeBt,{|| fBtnFinish()},55,16,,,,.T.)
	
	oBotStart:Disable()
	oBotFinish:Disable()

	fAtvDstBtn() //Ativa bot๕es caso ter algo iniciado

	Activate msDialog oDlg Centered //On Init fRefresh()
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458  บAutor  ณWillian Wamser    บ Data ณ  17/01/2022      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotAnxFnc.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnAnxFnc()

	Local nPosFnc:= aScan(oMarkFNC:aHeader,{|x| AllTrim(x[2]) == "FNC"})	

	If(oMarkFNC:nAt>0)
	
		U_VED441(oMarkFNC:aCols[oMarkFNC:nAt][nPosFnc],"VED458")
		fBtnAtuali()
	
	Else
		Aviso("Apontamento de FNC","Por favor, selecione uma linha da grade de projetos para poder visualizar um projeto.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458  บAutor  ณWillian Wamser    บ Data ณ  17/01/2022      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotMarDes.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnMarDes()

	Local i:=1
	Local nPosFLAG	:= aScan(oMarkFnc:aHeader,{|x| AllTrim(x[2]) == "OK"})

	While i<=Len(oMarkFnc:aCols)

		If(oMarkFnc:aCols[i][nPosFLAG]="LBOK")
			oMarkFnc:aCols[i][nPosFLAG]:="LBNO"
		ElseIf(oMarkFnc:aCols[i][nPosFLAG]="LBNO")
			oMarkFnc:aCols[i][nPosFLAG]:="LBOK"
		EndIf
		i+=1
	EndDo

	fAtvDstBtn()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458  บAutor  ณWillian Wamser    บ Data ณ  17/01/2022      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotParam.  ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnParam()
	
	MsgRun("Aguarde, carregando..",,{||fgetDadQI2(2)})

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458  บAutor  ณWillian Wamser    บ Data ณ  17/01/2022      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel por atualizar os totais de tempo e valor  ฑฑ
ฑฑบDesc.     ณna tabela QI2.											   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function 458ATemp(cFnc,cTempo,nvalor)

		Local nSegApt:=0

		nSegApt:=U_hr2SecFl(cTempo)

		DbSelectArea("QI2")
		DbSetOrder(2)
		DbSeek(xFilial("QI2")+cFnc)

	    Reclock("QI2" , .F.)

           QI2->QI2_TOTTEM:=U_Sec2HrFl(U_hr2SecFl(QI2->QI2_TOTTEM)+nSegApt)
		   QI2_TVLAPO:=QI2_TVLAPO+nvalor
		
    	QI2->(MSUnlock())   

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  ณWillian Wamser    บ Data ณ  13/01/22      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa FNC na grade do componente oMarkFNC. 			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPesqFnc()
	**************************
	Local cPesquisa := Space(200)

	Local nPosFnc :=gdFieldPos("FNC" , oMarkFNC:aHeader)
	Local nPosAtend :=gdFieldPos("QI2_NCHAMA" , oMarkFNC:aHeader)
	Local nPosCliFor :=gdFieldPos("QI2_CODCLI" , oMarkFNC:aHeader)
	Local nPosNota :=gdFieldPos("QI2_VENDA" , oMarkFNC:aHeader)
	Local nPosProdut :=gdFieldPos("QI2_CODPRO" , oMarkFNC:aHeader)
		
	Local aOpc 		:= {"3 - C๓d. FNC","4 - Atendimento","7 - Descri็ใo","11 - Cliente","13 - Nome Cliente/Fornecedor","16 - Nota","18 - Produto","19 - Desc. Produto"}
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

			nPos := aScan(oMarkFNC:aCols , {|x| Upper(AllTrim(x[nPosFnc])) == Upper(AllTrim(cPesquisa)) })

		ElseIf(cTmp=="4")

			nPos := aScan(oMarkFNC:aCols , {|x| Upper(AllTrim(x[nPosAtend])) == Upper(AllTrim(cPesquisa)) })
		
		ElseIf(cTmp=="7")

			nPos:=U_PsqArray(oMarkFNC:aCols,VAL(cTmp),AllTrim(cPesquisa))
		
		ElseIf(cTmp=="11")
			
			nPos := aScan(oMarkFNC:aCols , {|x| Upper(AllTrim(x[nPosCliFor])) $ Upper(AllTrim(cPesquisa)) })
		
		ElseIf(cTmp=="13")
			
			nPos:=U_PsqArray(oMarkFNC:aCols,VAL(cTmp),AllTrim(cPesquisa))

		ElseIf(cTmp=="16")
			
			nPos := aScan(oMarkFNC:aCols , {|x| Upper(AllTrim(x[nPosNota])) $ Upper(AllTrim(cPesquisa)) })
		
		ElseIf(cTmp=="18")
			
			nPos := aScan(oMarkFNC:aCols , {|x| Upper(AllTrim(x[nPosProdut])) $ Upper(AllTrim(cPesquisa)) })
		
		ElseIf(cTmp=="19")
			
			nPos:=U_PsqArray(oMarkFNC:aCols,VAL(cTmp),AllTrim(cPesquisa))
						
		EndIf

		If nPos<>0
			oMarkFNC:oBrowse:nAt:=nPos
			oMarkFNC:oBrowse:refresh()
		Else
			Aviso("Pesquisa","Nใo foi encontrado nenhum registro com o conte๚do pesquisado, por favor, verifique.",{"Ok"})
		Endif
	End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED458     บAutor  Willian Wamser    บ Data ณ  15/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do oBotVisPro.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnVisFnc()

	Local nPosRecno:= aScan(oMarkFNC:aHeader,{|x| AllTrim(x[2]) == "RECNO"})
	
	Private INCLUI:=.F.
	Private ALTERA:=.F.

	If(oMarkFNC:nAt>0)

		DbSelectArea("QI2")
		DbSetOrder(2)
		DbGoTo(oMarkFNC:aCols[oMarkFNC:nAt][nPosRecno])

		QNC040Alt("QI2",QI2->(Recno()),2)
		fBtnAtuali()

	Else
		Aviso("Apontamento de FNC","Por favor, selecione uma linha da grade de FNC para poder visualizar uma FNC.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED458     บAutor  Willian Wamser    บ Data ณ  19/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do oBotAltPro.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnAltFnc()

	Local nPosRecno:= aScan(oMarkFNC:aHeader,{|x| AllTrim(x[2]) == "RECNO"})
	
	Private INCLUI:=.F.
	Private ALTERA:=.T.

	If(oMarkFNC:nAt>0)

		DbSelectArea("QI2")
		DbSetOrder(2)
		DbGoTo(oMarkFNC:aCols[oMarkFNC:nAt][nPosRecno])

		QNC040Alt("QI2",QI2->(Recno()),4)
		//DbCloseArea("QI2")
		fBtnAtuali()
	Else
		Aviso("Apontamento de FNC","Por favor, selecione uma linha da grade de FNC para poder editar uma FNC.",{"Ok"})	
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  02/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evento do componente oBotAtuali.			  	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnAtuali()

	fgetDadQI2(0)//atualiza grade de projetos
	
	If(fValEtpIni())
		oBotStart:Disable()
		oBotFinish:Enable()

	Else
		oBotStart:Disable()
		oBotFinish:Disable()
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  14/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evento do componente oBotStart.			  	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnStart()

	Local nPosFnc:= aScan(oMarkFNC:aHeader,{|x| AllTrim(x[2]) == "FNC"})
	Local lErro:=.F.

	If(fExistMark()/*fRegMarc()*/) //Se retornou true quer dizer que nใo ้ recurso e nem coordenador, entใo nใo pode executar.
		

			If(!fValEtpIni())

				MsgRun("Aguarde, iniciando apontamentos..",,{||lErro:=fIniciaZ50(fRegMarc())})
				If(!lErro)
					Aviso("Iniciar","Apontamento iniciado!",{"Ok"})
				EndIf
				fgetDadQI2(0)//atualiza grade de projetos

				fgetDadZ50(oMarkFNC:aCols[oMarkFNC:nAt][nPosFnc],0)
				
			Else
				Aviso("Iniciar","Por favor, termine o apontamento iniciado para poder iniciar outro.",{"Ok"})
			EndIf

			If(fValEtpIni() .and. !lErro)
				
				oBotStart:Disable()
				oBotFinish:Enable()
				
			EndIf
		
	Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  12/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna situa็ใo da FNC repassada por			  บฑฑ
ฑฑบDesc.     ณ parโmetro na QI2.			 							  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetFNCSts(cCodProj,cIdeEtapa)

	Local nRetorno:=0

	DbSelectArea("QI2")
	DBSeek(xFilial("QI2")+cCodProj+cIdeEtapa)

	nRetorno:=val(QI2->QI2_STATUS)

	DBCloseArea("QI2")

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  12/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que valida se o usuแrio tem apontamento iniciado	  บฑฑ
ฑฑบDesc.     ณ na tabela Z50010.										  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValEtpIni()

	Local cQuery:=""
	Local lRetorno:=.F.
	Local aUsuQAA:=U_UsuarQAA(RetCodUsr())
	
	cQuery+=" SELECT "
	cQuery+="  Z50_CODFNC "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("Z50")+" "
	cQuery+=" WHERE "
	cQuery+="  D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  Z50_USUARI='"+aUsuQAA[1][1]+"' " 
	cQuery+="  AND "
	cQuery+="  (Z50_DTINI<>'' AND Z50_HRINI<>'')AND(Z50_DTFIM='' AND Z50_HRFIM='') "


	If Select("QRYZ502") <> 0
		QRYZ502->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ502"

	IF (QRYZ502->(!Eof()))
		lRetorno:=.T.
	End

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  13/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo retorna o status de apontamento da QI2010.		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fFncStsApo(cFnc)

	Local cQuery:=""
	Local nRetorno:=-1
	
	cQuery+=" SELECT "
	cQuery+="  QI2_STSAPO "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("QI2")+" "
	cQuery+=" WHERE "
	cQuery+="  D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  QI2_FNC='"+cFnc+"' "
	cQuery+="  AND "
	cQuery+="  QI2_FILIAL='"+xFilial("QI2")+"' "
	
	If Select("QRYZ504") <> 0
		QRYZ504->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ504"

	IF (QRYZ504->(!Eof()))
		nRetorno:=VAL(QRYZ504->QI2_STSAPO)
	End

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  14/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna situa็ใo de apontamento da FNC repassadaบฑฑ
ฑฑบDesc.     ณ via parโmetro da QI2.			 						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetSitApo(cFnc)

	Local nRetorno:=0

	DbSelectArea("QI2")
	DbSetOrder(2)
	DBSeek(xFilial("QI2")+cFnc)

	nRetorno:=QI2->QI2_STSAPO

	DBCloseArea("QI2")

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  14/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que insere Registro na Z50010.    				  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fIniciaZ50(aItens)
	Local i:=1
	Local lErro:=.F.
	Local aUsuQAA:=U_UsuarQAA(RetCodUsr())
	Local cHrInicio:=Time()
	Local cUsuario:=""
	
	cUsuario:=UsrRetName(RetCodUsr())

	While(i<=len(aItens).and. (lErro=.F.))

		If((fRetSitApo(aItens[i][1])="0") .or. (fRetSitApo(aItens[i][1])="2"))

			Reclock("Z50", .T.)

				Z50->Z50_FILIAL:=xFilial("Z50")		
				Z50->Z50_DTINI:=Date()
				Z50->Z50_HRINI:=cHrInicio
				
				Z50->Z50_TEMPO:="00:00:00"
				Z50->Z50_TEMPOD:=0
				Z50->Z50_VALOR:=0
							
				Z50->Z50_OBSERV:="Apontamento de realiza็ใo de atividade."
							
				Z50->Z50_USUARI:=aUsuQAA[1][1]
				Z50->Z50_PROPOR:=Len(aItens)
				Z50->Z50_CODFNC:=aItens[i][1]
									
				Z50->Z50_DTCADA:=Date()
				Z50->Z50_HRCADA:=Time()
				Z50->Z50_NUSUCA:=cUsuario

				Z50->Z50_DTALTE:=Date()
				Z50->Z50_HRALTE:=Time()
				Z50->Z50_NUSUAL:=cUsuario

				Z50->Z50_FUNCAO:="VED458"
		
    		Z50->(MSUnlock())   
			
			U_StsApQI2(aItens[i][1],"1")
			fStsFNCQI2(aItens[i][1],"2")
		Else
			lErro:=.T.
			
			Aviso("Apontamento de FNC","Processo jแ esta iniciado.",{"Ok"})
			
		EndIf
		i+=1

	EndDo

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  14/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza o campo QI2_STSAPO da FNC repassada via parametro.บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function StsApQI2(cFNC,nStatus)

	DbSelectArea('QI2')
	DbSetOrder(2)
	DBSeek(xFilial("QI2")+cFNC)

	Reclock("QI2" , .F.)
	QI2->QI2_STSAPO:=nStatus
	QI2->QI2_DTALTE:=Date()
	QI2->QI2_HRALTE:=Time()
	QI2->QI2_NUSUAL:=UsrRetName(RetCodUsr())

	QI2->(MSUnlock())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  17/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza o campo QI2_STATUS da FNC repassada via parametro.บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fStsFNCQI2(cFNC,cStatus)

	Local cOrigem:=Iif(cStatus=='5','88888',AllTrim(SuperGetMV("VD457VLR",.F.,"/C/D/")))
	Local cCausa:=Iif(cStatus=='5','88888',AllTrim(SuperGetMV("VD457VLRA",.F.,"/C/D/")))
	Local cEfeito:=Iif(cStatus=='5','88888',AllTrim(SuperGetMV("VD457VLRB",.F.,"/C/D/")))
	Local cCategoria:=Iif(cStatus=='5','88888',AllTrim(SuperGetMV("VD457VLRC",.F.,"/C/D/")))
	Local cDisposica:=Iif(cStatus=='5','88888',AllTrim(SuperGetMV("VD457VLRD",.F.,"/C/D/")))

	DbSelectArea('QI2')
	DbSetOrder(2)
	DBSeek(xFilial("QI2")+cFNC)
	
	If(cStatus<>"5" .and. cStatus<>'4' .and. cStatus<>'3')

		Reclock("QI2" , .F.)
	
			QI2->QI2_STATUS:=cStatus
			QI2->QI2_DTALTE:=Date()
			QI2->QI2_HRALTE:=Time()
			QI2->QI2_NUSUAL:=UsrRetName(RetCodUsr())

		QI2->(MSUnlock())

	ElseIf(cStatus=="3") // Procede

		Reclock("QI2" , .F.)

			QI2->QI2_STATUS:=cStatus
			QI2_CONREA:=Date()
			
			QI2->QI2_DTALTE:=Date()
			QI2->QI2_HRALTE:=Time()
			QI2->QI2_NUSUAL:=UsrRetName(RetCodUsr())

		QI2->(MSUnlock())

	ElseIf(cStatus=="4") //Nใo Procede

		Reclock("QI2" , .F.)

			QI2->QI2_STATUS:=cStatus
			
			QI2_CODORI:=cOrigem
			QI2_CODCAU:=cCausa
			QI2_CODEFE:=cEfeito
			QI2_CODCAT:=cCategoria
			QI2_CODDIS:=cDisposica
			QI2_CONREA:=Date()
			
			QI2->QI2_DTALTE:=Date()
			QI2->QI2_HRALTE:=Time()
			QI2->QI2_NUSUAL:=UsrRetName(RetCodUsr())

		QI2->(MSUnlock())

	ElseIf(cStatus=="5")//Cancelado

		Reclock("QI2" , .F.)

			QI2->QI2_STATUS:=cStatus
			
			QI2_CODORI:=cOrigem
			QI2_CODCAU:=cCausa
			QI2_CODEFE:=cEfeito
			QI2_CODCAT:=cCategoria
			QI2_CODDIS:=cDisposica
			QI2_CONREA:=Date()

			QI2->QI2_DTCANC:=Date()
			QI2->QI2_HRCANC:=Time()
			QI2->QI2_USUCAN:=UsrRetName(RetCodUsr())
			QI2->QI2_DTALTE:=Date()
			QI2->QI2_HRALTE:=Time()
			QI2->QI2_NUSUAL:=UsrRetName(RetCodUsr())

		QI2->(MSUnlock())

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  14/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna Etapas selecionadas na grade oMarkFnc.			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRegMarc()

	Local i:=1
	Local aRetorno:={}
	Local nPosFLAG	:= aScan(oMarkFnc:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosFnc:= aScan(oMarkFnc:aHeader,{|x| AllTrim(x[2]) == "FNC"})
	Local nPosRecno:= aScan(oMarkFnc:aHeader,{|x| AllTrim(x[2]) == "RECNO"})
	Local nPosChama:= aScan(oMarkFnc:aHeader,{|x| AllTrim(x[2]) == "QI2_NCHAMA"})
		
	While(i<=len(oMarkFnc:Acols))

		If oMarkFnc:aCols[i][nPosFLAG] == "LBOK"
			AAdd(aRetorno,{oMarkFnc:Acols[i][nPosFnc],oMarkFnc:Acols[i][nPosRecno],oMarkFnc:Acols[i][nPosChama]})
		EndIf
		i+=1

	EndDo

	/*
	Retorno: 1 - FNC , 2 - RECNO , 3 - Atendimento
	*/

Return	aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que do evento do componente oBotFinish.			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnFinish()

	Local aRegMark:=fRegMarc()
	
	If(Aviso("Finalizar","Deseja realmente finalizar o apontamento?",{"Sim","Nใo"})=1)
					
		MsgRun("Aguarde, Finalizando apontamento..",,{||fFinaliZ50(aRegMark)})


		Aviso("Finalizar","Apontamento finalizado!",{"Ok"})
		
		fgetDadQI2(0)//atualiza grade de projetos

		fgetDadZ50(aRegMark[Len(aRegMark)][1],0)

		oBotStart:Disable()
		oBotFinish:Disable()
		
	EndIf	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  17/01/22 	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por finalizar a etapa na Z17 e 		  บฑฑ
ฑฑบDesc.     ณ finaliza a Z50. 											  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fFinaliZ50(aItens)
	
	Local i:=1
	Local cHrFinal:=Time()
	Local nSegFinal:=U_hr2SecFl(cHrFinal)
	Local aUsuQAA:=U_UsuarQAA(RetCodUsr())
	Local aProdQAA:=U_ConsuSB1(aUsuQAA[1][2])
	Local aItemUnico:={}

	Local cTempo:=""
	Local nTempoD:=0
	Local nValor:=0
	Local nRecno:=0
	Local cUsuario:=""

	cUsuario:=UsrRetName(RetCodUsr())
	
	nRecno:=FAptFncAbt(aItens[i][1])

	DbSelectArea('Z50')
	DbSetOrder(1)
	Z50->(DbGoTo(nRecno))

	If(Z50->Z50_DTINI<>Date()/*dDatabase*/)
		Aviso("Finalizar","O apontamento nใo foi fechado no dia em que foi iniciado, a seguir, forne็a a hora que ele foi finalizado.",{"Ok"})
		cHrFinal:=fTlDtHrApt(Z50->Z50_DTINI,Z50->Z50_HRINI)
		nSegFinal:=U_hr2SecFl(cHrFinal)
	EndIf

	While(i<=len(aItens))

		nRecno:=FAptFncAbt(aItens[i][1])

		DbCloseArea('Z50')
		DbSelectArea('Z50')
		DbSetOrder(1)
		dbGoTop()
		Z50->(DbGoTo(nRecno))

		If(Empty(Z50->Z50_DTFIM).and.(Z50->Z50_HRFIM <>'' .or. Empty(Z50->Z50_HRFIM)))

			cTempo:=U_Sec2HrFl(Int((nSegFinal-U_hr2SecFl(Z50->Z50_HRINI))/Len(aItens)))
			nTempoD:=U_Sec2HrD(nSegFinal-U_hr2SecFl(Z50->Z50_HRINI))/Len(aItens)
			nValor:=(U_Sec2HrD(nSegFinal-U_hr2SecFl(Z50->Z50_HRINI))*aProdQAA[1][5])/Len(aItens)

			Reclock("Z50" , .F.)
			Z50->Z50_DTFIM:=Z50->Z50_DTINI//Date()
			Z50->Z50_HRFIM:=cHrFinal
			            
            Z50->Z50_TEMPO:=cTempo
			Z50->Z50_TEMPOD:=nTempoD
            Z50->Z50_VALOR:=nValor

			Z50->Z50_DTALTE:=Date()
			Z50->Z50_HRALTE:=Time()
			Z50->Z50_NUSUAL:=cUsuario
			
			Z50->(MSUnlock())
			
			U_458ATemp(aItens[i][1],cTempo,nvalor)

			If(Aviso("Finalizar","Deseja encerrar a FNC "+aItens[i][1]+"?",{"Sim","Nใo"})=1)

				If((aItens[i][3]<>'') .and. !Empty(aItens[i][3]))
					If(!U_ExFNCAbe(aItens[i][3]))
						U_TK271WF(aItens[i][3],3,aItens[i][1])// nOpc = 3 ้ encerramento
					EndIf
				EndIf

				U_StsApQI2(aItens[i][1],"3")
				
				aadd(aItemUnico,{aItens[i][1],aItens[i][2]})
				fTlSitStat(aItemUnico)
				aItemUnico:={}
				
			Else

				If((aItens[i][3]<>'') .and. !Empty(aItens[i][3]))
					If(!U_ExFNCAbe(aItens[i][3]))
						U_TK271WF(aItens[i][3],3,aItens[i][1])// nOpc = 3 ้ encerramento
					EndIf
				EndIf

				U_StsApQI2(aItens[i][1],"2")
			EndIf

		EndIf		
				
		i+=1
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458      บAutor  Willian Wamser    บ Data ณ  17/01/22     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pela tela de altera็ใo da situa็ใo do	  บฑฑ
ฑฑบDesc.     ณ da situa็ใo da FNC.										  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTlSitStat(aFnc)

	Local aOpcoes:={}
	Local cComboSts

	Private oDlgVDExp
	Private lConfirma:=.F.
	
	AAdd(aOpcoes,"3=Procede")
	AAdd(aOpcoes,"4=Nใo procede")
	AAdd(aOpcoes,"5=Cancelada")

	oDlgSitSt := MsDialog():New(1,1,100,500,OemToAnsi("Altera็ใo Status da FNC"),,,.F.,DS_MODALFRAME/*remove BOTรO X*/,,,,oMainWnd,.T.,,,.F.)
	oDlgSitSt:lMaximized := .F.
	oDlgSitSt:lEscClose  := .F.

	oPnlSitSt := TPanel():New(nil,nil,,oDlgSitSt,,.T.,.F.,,,1,1,,)
	oPnlSitSt:Align := CONTROL_ALIGN_ALLCLIENT

	oSay := TSay():New(09,05,{|| "Status:"},oPnlSitSt,,,,,,.T.,,,22,20,,,,,,.F.)
	
		

	oComboSts := TComboBox():New(05,029,bSetGet(cComboSts), aOpcoes,100,20,oPnlSitSt,,/*OnChange*/,,,,.T.,,,)
	oComboSts:lEditable:=.T. 
		
	oBotSvAtSt := TButton():New(05,131,"&Salvar"	,oPnlSitSt,{|| MsgRun("Aguarde, salvando altera็ใo..",,{||fCgCbSts(aFnc)} )},55,16,,,,.T.)

	ACTIVATE DIALOG oDlgSitSt CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED348      บAutor  Willian Wamser    บ Data ณ  17/01/22    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento do botใo oBotSvAtOp    	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCgCbSts(aFnc)
	
	Local cCodSts:=""
	Local i:=1

	Private INCLUI:=.F.
	PRIVATE ALTERA:=.T.
	
	If (oComboSts:nAt>0)
		
		cCodSts:=SubStr(oComboSts:aItems[oComboSts:nAt],1,At("=",oComboSts:aItems[oComboSts:nAt])-1)

		While(i<=Len(aFnc))
			fStsFNCQI2(aFnc[i][1],cCodSts)

			If(cCodSts<>'3')
			If(Aviso("Finalizar","Deseja preencher mais algum campo referente a FNC "+aFnc[i][1]+"?",{"Sim","Nใo"})=1)
				/*DbSelectArea("QI2")
				DbSetOrder(2)
				DbGoTo(aFnc[i][1])*/
				//QNC040Alt("QI2",QI2->(Recno()),4)
				QNC040Alt("QI2",aFnc[i][2],4)
			EndIf
			Else
				QNC040Alt("QI2",aFnc[i][2],4)
			EndIf

			i+=1
		EndDo
		
		fBtnAtuali()
		Close(oDlgSitSt)
	Else
		Aviso("Altera็ใo Status da FNC","Por favor, selecione uma situa็ใo para poder salvar.",{"Ok"})
		oComboSts:SetFocus()
	EndIf
				
Return 

/*/{Protheus.doc} nomeStaticFunction
	(long_description)
	@type  Static Function
	@author user
	@since 17/01/2022
	@version version
	@param param_name, param_type, param_descr
	@return return_var, return_type, return_description
	@example
	(examples)
	@see (links_or_references)
/*/
Static Function FAptFncAbt(cFnc)

	Local cQuery:=""
	Local nRecno:=0

	cQuery+=" SELECT R_E_C_N_O_ RECNO "
	cQuery+=" FROM "+RetSqlName("Z50")
	cQuery+=" WHERE D_E_L_E_T_ <> '*' "
	cQuery+="     AND Z50_FILIAL = '"+xFilial("Z50")+"' "
	cQuery+="     AND Z50_CODFNC = '"+cFnc+"' "
	cQuery+="     AND ( Z50_DTFIM = '' AND Z50_HRFIM = '' AND Z50_TEMPO = '00:00:00' AND Z50_VALOR = 0 )"
	cQuery+="     AND ( Z50_DTINI <> '' AND Z50_HRINI <> '') "
	
	If Select("QRYZ50ABER") <> 0
		QRYZ50ABER->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ50ABER"

	If(QRYZ50ABER->(!Eof()))

		nRecno:=QRYZ50ABER->RECNO
		
	EndIf
	
Return nRecno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  19/01/22  	  บฑฑ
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
	Private dIptHrFim:="00:00:00"

	Private cMemObsDt:=""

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
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  19/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evendo OnClick do componente oBotGrMtDt.		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnGrDtHr(cHoraIni)

	If(Len(AllTrim(dIptHrFim))<8)
		Aviso("Data e hora final de apontamento","Por favor, verifique o campo Hora Fim, deve conter 8 caracteres.",{"Ok"})
		oIptHrFim:SetFocus()
	ElseIf(SUBSTR(dIptHrFim,3,1)<>':' .or. SUBSTR(dIptHrFim,6,1)<>':')
		Aviso("Data e hora final de apontamento","Por favor, verifique o campo Hora Fim, deve conter ':' no terceiro e sexto caracter.",{"Ok"})
		oIptHrFim:SetFocus()
	ElseIf(U_hr2SecFl(dIptHrFim)<=U_hr2SecFl(cHoraIni))
		Aviso("Data e hora final de apontamento","Por favor, verifique o campo de Hora Fim, ele nใo pode ser menor ou igual a hora inicial do apontamento.",{"Ok"})
		oIptHrFim:SetFocus()
	Else
		Close(oDlgDtHrAp)
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que faz a marca็ใo dos itens do componente oMarkApont.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMrkItem()

	Local nPosFLAG	:= aScan(oMarkFnc:aHeader,{|x| AllTrim(x[2]) == "OK"})
	
	If(!fValEtpIni()) // Nใo tem processo iniciado?
		If oMarkFnc:aCols[oMarkFnc:nAt][nPosFLAG] == "LBNO"
			oMarkFnc:aCols[oMarkFnc:nAt][nPosFLAG]:= "LBOK" // MARCADO
		Else
			oMarkFnc:aCols[oMarkFnc:nAt][nPosFLAG]:= "LBNO"
		EndIf
		fAtvDstBtn()
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  17/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel por ativar/desativar o botใo de iniciar eบฑฑ
ฑฑบDesc.     ณfinalizar.												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAtvDstBtn()

	Local i:=1
	
	Local lNIniciado:=.F.
	Local lIniciado:=.F.
	Local lPausado:=.F.
	Local lFinalizad:=.F.
	
	Local nSitApont:=-1
	Local aItens:=fRegMarc()
	
	If(fExistMark()) // se tem FNC selecionada

		While(i<=Len(aItens) )
			
			/*
			1 - Registrada
			2 - Em analise
			3 - Procede
			4 - Nใo procede
			5 - Cancelada
			*/
			
			nSitApont:=fFncStsApo(aItens[i][1])
			/*
			0 - Nใo Iniciada
			1 - Iniciada
			2 - Pausada
			3 - Finalizada
			*/

			If((nSitApont=0))
				lNIniciado:=.T.
			ElseIf(nSitApont=1)
				lIniciado:=.T.
			ElseIf(nSitApont=2)
				lPausado:=.T.
			ElseIf(nSitApont=3)
				lFinalizad:=.T.
			EndIf
			
			i+=1

		EndDo
		
		oBotStart:Disable()
		oBotFinish:Disable()
		
		If(lNIniciado=.T. .and. lPausado=.T. .and. lIniciado=.F. .and. lFinalizad=.F.) //Pausado ou iniciado
			
			oBotStart:Enable()
			oBotFinish:Disable()
			
		ElseIf(lNIniciado=.F. .and. lPausado=.T. .and. lIniciado=.F. .and. lFinalizad=.F.) //Pausado 
			
			oBotStart:Enable()
			oBotFinish:Disable()
			
		ElseIf(lNIniciado=.F.  .and. lPausado=.F. .and. lIniciado=.T. .and. lFinalizad=.F.) //Iniciado
			
			oBotStart:Disable()
			oBotFinish:Enable()
			
		ElseIf(lNIniciado=.F. .and. lPausado=.T. .and. lIniciado=.F. .and. lFinalizad=.F.) //Pausado
			
			oBotStart:Enable()
			oBotFinish:Enable()
			
		ElseIf(lNIniciado=.T. .and. lPausado=.F. .and. lIniciado=.F. .and. lFinalizad=.F.) //Nใo iniciado
			
			oBotStart:Enable()
			oBotFinish:Disable()
			
		EndIf

	Else
		oBotStart:Disable()
		oBotFinish:Disable()
	EndIf

	oMarkFnc:oBrowse:Refresh()
	oDlg:Refresh()
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  01/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se tem algum registro marcado 	                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExistMark()

	Local nPosFLAG	:= aScan(oMarkFnc:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local i:=1
	Local lAchou:=.F.

	While(i<=Len(oMarkFnc:aCols) .and. lAchou=.F.)

		If((oMarkFnc:aCols[i][nPosFLAG] == "LBOK"))
			lAchou:=.T.
		EndIf
		i+=1

	EndDo

Return lAchou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  03/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda dos dos projetos da grade primแria.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD3458LG1()

	Local aSituacoes := {}

	/*0 - Nใo Iniciado.
	1 - Iniciado.
	2 - Pausado.
	3 - Finalizado.*/

	aAdd(aSituacoes,{"BR_CINZA"   	,OemToAnsi("Nใo Iniciado.")})
	aAdd(aSituacoes,{"BR_VERDE"		,OemToAnsi("Em Andamento.")})
	aAdd(aSituacoes,{"BR_AMARELO"  	,OemToAnsi("Pausado.")})
	aAdd(aSituacoes,{"BR_VERMELHO" 	,OemToAnsi("Finalizado.")})

	BrwLegenda(" Apontamentos da FNC","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED458     บAutor  Willian Wamser    บ Data ณ  27/05/20  	  บฑฑ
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

		Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","","","","",""})

		Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","","","","",""})
		
		/*SX3->(dbSeek("QI2_FNC"))
		Aadd(aHdr,{"FNC" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})*/

		Aadd(aHdr,{"FNC","FNC", "@R 99999999999/9999" , 15 , 0,"",.F.,"","","","" ,"","","",""})

		/*
		SX3->(dbSeek("QI2_NCHAMA"))
		Aadd(aHdr,{"Atendimento" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"QI2_NCHAMA",4,"Atendimento")

		Aadd(aHdr,{"Status FNC","STATUSFNC", "" , 20 , 0,"",.F.,"","","","" ,"","","",""})
		
		/*
		SX3->(dbSeek("QI2_TOTTEM"))
		Aadd(aHdr,{"Tempo Total" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"QI2_TOTTEM",4,"Tempo Total")

		/*
		SX3->(dbSeek("QI2_DESCR"))
		Aadd(aHdr,{"Descri็ใo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"QI2_DESCR",4,"Descri็ใo")

		/*
		SX3->(dbSeek("QI2_REGIST"))
		Aadd(aHdr,{"Dt. Registro" , SX3->X3_CAMPO , SX3->X3_PICTURE , 4  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"QI2_REGIST",4,"Dt. Registro")

		/*
		SX3->(dbSeek("QI2_OCORRE"))
		Aadd(aHdr,{"Dt. Ocorr๊ncia" , SX3->X3_CAMPO , SX3->X3_PICTURE , 4 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"QI2_OCORRE",4,"Dt. Ocorr๊ncia")

		/*
		SX3->(dbSeek("QI2_CONPRE"))
		Aadd(aHdr,{"Dt. Previsใo" ,  SX3->X3_CAMPO , SX3->X3_PICTURE , 4 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"QI2_CONPRE",4,"Dt. Previsใo")

		/*
		SX3->(dbSeek("QI2_CODCLI"))
		Aadd(aHdr,{"Cliente/Fornecedor" ,  SX3->X3_CAMPO , SX3->X3_PICTURE , 15  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"QI2_CODCLI",4,"Cliente/Fornecedor")

		/*
		SX3->(dbSeek("QI2_LOJCLI"))
		Aadd(aHdr,{"Loja" ,  SX3->X3_CAMPO , SX3->X3_PICTURE , 15  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"QI2_LOJCLI",4,"Loja")

		/*
		SX3->(dbSeek("A1_NOME"))
		Aadd(aHdr,{"Nome Cliente/Fornecedor" ,  SX3->X3_CAMPO , SX3->X3_PICTURE , 65  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"A1_NOME",4,"Nome Cliente/Fornecedor")

		/*
		SX3->(dbSeek("QAA_NOME"))
		Aadd(aHdr,{"Responsแvel" ,  SX3->X3_CAMPO , SX3->X3_PICTURE , 65  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"QAA_NOME",4,"Responsแvel")

		/*
		SX3->(dbSeek("QAD_DESC"))
		Aadd(aHdr,{"Departamento Origem" ,  SX3->X3_CAMPO , SX3->X3_PICTURE , 20  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"QAD_DESC",4,"Departamento Origem")

		/*
		SX3->(dbSeek("QI2_VENDA"))
		Aadd(aHdr,{"Nota" ,  SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"QI2_VENDA",4,"Nota")

		/*
		SX3->(dbSeek("QI2_ITEMVD"))
		Aadd(aHdr,{"Item Nota" ,  SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"QI2_ITEMVD",4,"Item Nota")

		/*
		SX3->(dbSeek("QI2_CODPRO"))
		Aadd(aHdr,{"Produto" ,  SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"QI2_CODPRO",4,"Produto")

		/*
		SX3->(dbSeek("B1_DESC"))
		Aadd(aHdr,{"Desc. Produto" ,  SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"B1_DESC",4,"Desc. Produto")

		/*
		SX3->(dbSeek("QI2_QTDPRO"))
		Aadd(aHdr,{"Qtde." ,  SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"QI2_QTDPRO",4,"Qtde")
		
		/*
		SX3->(dbSeek("X5_DESCRI"))
		Aadd(aHdr,{"Supervisor" ,  SX3->X3_CAMPO , SX3->X3_PICTURE , 20  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"X5_DESCRI",4,"Supervisor")

		Aadd(aHdr,{"Registro","RECNO", "" , 15 , 0,"",.F.,"","","","" ,"","","",""})

	ElseIf(nOpcao=1)

		Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","","","","",""})
		
		/*
		SX3->(dbSeek("Z50_DTINI"))
		Aadd(aHdr,{"Dt. Inicial" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z50_DTINI",4,"Dt. Inicial")

		/*
		SX3->(dbSeek("Z50_HRINI"))
		Aadd(aHdr,{" Hr. Inicial" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z50_HRINI",4,"Hr. Inicial")

		/*
		SX3->(dbSeek("Z50_DTFIM"))
		Aadd(aHdr,{"Dt. Final" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z50_DTFIM",4,"Dt. Final")

		/*
		SX3->(dbSeek("Z50_HRFIM"))
		Aadd(aHdr,{"Hr. Final" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO   , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z50_HRFIM",4,"Hr. Final")

		/*
		SX3->(dbSeek("Z50_TEMPO"))
		Aadd(aHdr,{"Tempo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO   , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z50_HRFIM",4,"Hr. Final")

		/*
		SX3->(dbSeek("Z50_PROPOR"))
		Aadd(aHdr,{"Propor็ใo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z50_PROPOR",4,"Propor็ใo")

		/*
		SX3->(dbSeek("Z50_OBSERV"))
		Aadd(aHdr,{"Observa็ใo" , SX3->X3_CAMPO , SX3->X3_PICTURE , 125  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z50_OBSERV",4,"Observa็ใo")

		/*
		SX3->(dbSeek("QAA_NOME"))
		Aadd(aHdr,{"Resp. Execu็ใo" ,  SX3->X3_CAMPO , SX3->X3_PICTURE , 65  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"QAA_NOME",4,"Resp. Execu็ใo")

	EndIf

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458      บAutor  Willian Wamser    บ Data ณ  28/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento Double Click na grade do    บฑฑ
ฑฑบDesc.     ณ o componente oMarkFNC.									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkOFnc()

	Local nPosFNC:= aScan(oMarkFNC:aHeader,{|x| AllTrim(x[2]) == "FNC"})
	Local nPosStatus:= aScan(oMarkFNC:aHeader,{|x| AllTrim(x[2]) == "STATUS"})
	Local nPosOK:= aScan(oMarkFNC:aHeader,{|x| AllTrim(x[2]) == "OK"})

	If(Len(oMarkFNC:acols)>0)
		If (oMarkFNC:oBrowse:nColPos = nPosOK)
			
			fMrkItem()		

		ElseIf(oMarkFNC:oBrowse:nColPos = nPosStatus)
			VD3458LG1()
		Else
			If(Len(oMarkFNC:aCols)>0)
				fgetDadZ50(oMarkFNC:aCols[oMarkFNC:nAt][nPosFNC],0)
			EndIf
		EndIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458      บAutor  Willian Wamser    บ Data ณ  13/01/22     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento Double Click na grade do    บฑฑ
ฑฑบDesc.     ณ o componente oMarkApont.									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkOApt()

	Local nPosStatus:= aScan(oMarkApont:aHeader,{|x| AllTrim(x[2]) == "STATUS"})
		
	If(Len(oMarkApont:acols)>0)	
		If(oMarkApont:oBrowse:nColPos = nPosStatus)
			VD3458LG2()
		EndIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458    บAutor  Willian Wamser    บ Data ณ  13/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda dos dos projetos da grade secundแria.               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD3458LG2()

	Local aSituacoes := {}
	
	aAdd(aSituacoes,{"BR_VERDE"		,OemToAnsi("Em Andamento.")})
	aAdd(aSituacoes,{"BR_VERMELHO" 	,OemToAnsi("Finalizado.")})

	BrwLegenda("Andamento do apontamento","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458      บAutor  Willian Wamser    บ Data ณ  27/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alterar os dados na Z15010 para     บฑฑ
ฑฑบDesc.     ณ o componente oMarkFNC.									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadQI2(nOpcao)

	Local cQuery:=""
	Local cLegenda:=""
	Local aItens:={}
	Local cFlag:=""
	Local aUsuQAA:=U_UsuarQAA(RetCodUsr())

	Local cCodigo:=""
	Local cLoja:=""
	Local cNome:=""
	Local lErrFiltro:=.F.
	Local nRetorno:=0
	
	If nOpcao=2

		nRetorno:=IniValPara()

		If(nRetorno=1)
		
			oMarkFnc:aCols:={}
			oMarkApont:aCols:={}
		
		ElseIf(nRetorno=0)
		
			fgetDadQI2(2)
			lErrFiltro:=.T.
		
		ElseIf(nRetorno=2)
		
			lErrFiltro:=.T.
		
		EndIf
	EndIf
	
	If(!lErrFiltro)	
		cQuery+=" SELECT "
		cQuery+=" 	QI2.QI2_FNC, "
		cQuery+=" 	QI2.QI2_NCHAMA, "
		cQuery+=" 	QI2.QI2_DESCR, "
		cQuery+=" 	CASE "
		cQuery+=" 		WHEN QI2.QI2_STATUS=1 THEN 'Registrada' "
		cQuery+=" 		WHEN QI2.QI2_STATUS=2 THEN 'Em Anแlise' "
		cQuery+=" 		WHEN QI2.QI2_STATUS=3 THEN 'Procede' "
		cQuery+=" 		WHEN QI2.QI2_STATUS=4 THEN 'Nใo procede' "
		cQuery+=" 		WHEN QI2.QI2_STATUS=5 THEN 'Cancelada' "
		cQuery+=" 	END AS STATUS, "
		cQuery+=" 	QI2.QI2_STATUS, "
		cQuery+=" 	QI2.QI2_REGIST, "
		cQuery+=" 	QI2.QI2_OCORRE, "
		cQuery+=" 	QI2.QI2_CONPRE, "
		cQuery+=" 	QI2.QI2_CODCLI, "
		cQuery+=" 	QI2.QI2_LOJCLI, "
		cQuery+=" 	A1.A1_NOME, "
		cQuery+=" 	QI2.QI2_CODFOR, "
		cQuery+=" 	QI2.QI2_LOJFOR, "
		cQuery+=" 	A2.A2_NOME, "
		cQuery+=" 	QI2.QI2_ORIDEP, "
		cQuery+=" 	QAD.QAD_DESC, "
		cQuery+=" 	QI2.QI2_VENDA, "
		cQuery+=" 	QI2.QI2_ITEMVD, "
		cQuery+=" 	QI2.QI2_CODPRO, "
		cQuery+=" 	B1.B1_DESC, "
		cQuery+=" 	QI2.QI2_QTDPRO, "
		cQuery+=" 	QI2.QI2_SUPERV, "
		cQuery+=" 	X5.X5_DESCRI NOME_SUPERV, "
		cQuery+=" 	QI2.QI2_STSAPO, "
		cQuery+=" 	QI2.R_E_C_N_O_ RECNO, "
		cQuery+=" 	QI2.QI2_TOTTEM, "	
		cQuery+=" 	QAA.QAA_NOME "	
		
		cQuery+=" FROM "
		cQuery+="  "+RetSqlName("QI2")+" QI2 "

		cQuery+=" 	LEFT JOIN "+RetSqlName("SA1")+" A1 ON  "
		cQuery+=" 		A1.A1_COD = QI2.QI2_CODCLI AND A1.A1_LOJA = QI2.QI2_LOJCLI AND A1.A1_FILIAL='"+xFilial("SA1")+"' AND A1.D_E_L_E_T_<>'*' " //CLIENTE

		cQuery+=" 	LEFT JOIN "+RetSqlName("SA2")+" A2 ON  "
		cQuery+=" 		A2.A2_COD = QI2.QI2_CODFOR AND A2.A2_LOJA = QI2.QI2_LOJFOR AND A2.A2_FILIAL='"+xFilial("SA2")+"' AND A2.D_E_L_E_T_<>'*' " //FORNECEDOR

		cQuery+=" 	INNER JOIN "+RetSqlName("SB1")+" B1 ON  "
		cQuery+=" 		B1.B1_COD = QI2.QI2_CODPRO AND B1.B1_FILIAL='"+xFilial("SB1")+"' AND B1.D_E_L_E_T_<>'*' " //PRODUTO

		cQuery+=" 	INNER JOIN "+RetSqlName("QAD")+" QAD ON  "
		cQuery+=" 		QAD.QAD_CUSTO = QI2.QI2_ORIDEP AND QAD.QAD_FILIAL='"+xFilial("QAD")+"' AND QAD.D_E_L_E_T_<>'*' " //ORIGEM DEPARTAMENTO

		cQuery+=" 	INNER JOIN "+RetSqlName("SX5")+" X5 ON  "
		cQuery+=" 	    		X5.X5_CHAVE=QI2.QI2_SUPERV AND X5.X5_TABELA='ZX' AND X5.X5_FILIAL='"+xFilial("SX5")+"' AND X5.D_E_L_E_T_<>'*' " //Supervisor

		cQuery+=" 	INNER JOIN "+RetSqlName("QAA")+" QAA ON  "
		cQuery+=" 		QAA.QAA_MAT = QI2.QI2_MATRES AND QAA.QAA_FILIAL='"+xFilial("QAA")+"' AND QAA.D_E_L_E_T_<>'*' " //RESPONSAVEL

		cQuery+=" WHERE  "
		cQuery+=" 	QI2.D_E_L_E_T_<>'*' "
		cQuery+=" 	AND "
		cQuery+=" 	QI2.QI2_FILIAL='"+xFilial("QI2")+"' "
		
		If(mv_par19=1) //Apenas abertos = Sim
			cQuery+=" 	AND "
			cQuery+=" 	QI2_STATUS IN ('1','2') "
		EndIf

		cQuery+=" 	AND "
		cQuery+=" 	QI2_REGIST BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
		cQuery+=" 	AND "
		cQuery+=" 	QI2_OCORRE BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
		cQuery+=" 	AND "
		cQuery+=" 	QI2_CONPRE BETWEEN '"+DTOS(mv_par05)+"' AND '"+DTOS(mv_par06)+"' "
		cQuery+=" 	AND "
		cQuery+=" 	QI2.QI2_FNC BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' "
		cQuery+=" 	AND "
		cQuery+=" 	QI2.QI2_NCHAMA BETWEEN '"+mv_par09+"' AND '"+mv_par10+"' "
		cQuery+=" 	AND "
		cQuery+=" 	QI2.QI2_CODCLI BETWEEN '"+mv_par11+"' AND '"+mv_par12+"' "
		cQuery+=" 	AND "
		cQuery+=" 	QI2.QI2_CODFOR BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
		cQuery+=" 	AND "
		cQuery+=" 	QI2.QI2_CODPRO BETWEEN '"+mv_par15+"' AND '"+mv_par16+"' "
		cQuery+=" 	AND "
		cQuery+=" 	QI2.QI2_VENDA BETWEEN '"+mv_par17+"' AND '"+mv_par18+"' "

		If(!lUsAcTotal)
			cQuery+="  AND "
			cQuery+="  QI2_MATRES='"+aUsuQAA[1][1]+"' " 
		EndIf
		
		cQuery+=" 	ORDER BY QI2.R_E_C_N_O_ "

		If Select("QRYQI2") <> 0
			QRYQI2->(dbCloseArea())
		End

		cQuery := ChangeQuery(cQuery)
		TCQUERY cQuery NEW ALIAS "QRYQI2"
		
		If(QRYQI2->(!Eof()))

			While QRYQI2->(!Eof())

				If(QRYQI2->QI2_STSAPO=='0')
					cLegenda:="BR_CINZA"
					cFlag:="LBNO"
				ElseIf(QRYQI2->QI2_STSAPO=='1')
					cLegenda:="BR_VERDE"
					cFlag:="LBOK"
				ElseIf(QRYQI2->QI2_STSAPO=='2')
					cLegenda:="BR_AMARELO"
					cFlag:="LBNO"
				ElseIf(QRYQI2->QI2_STSAPO=='3')
					cLegenda:="BR_VERMELHO"
					cFlag:="LBNO"
				EndIf

				If(QRYQI2->QI2_CODCLI<>'' .and. !Empty(QRYQI2->QI2_CODCLI))//Cliente
					cCodigo:=QRYQI2->QI2_CODCLI
					cLoja:=QRYQI2->QI2_LOJCLI
					cNome:=QRYQI2->A1_NOME
				ElseIf(QRYQI2->QI2_CODCLI<>'' .and. !Empty(QRYQI2->QI2_CODCLI))//Fornecedor
					cCodigo:=QRYQI2->QI2_CODFOR
					cLoja:=QRYQI2->QI2_LOJFOR
					cNome:=QRYQI2->A2_NOME
				EndIf
				
				aadd(aItens,{;
					cFlag,;
					cLegenda,;
					AllTrim(QRYQI2->QI2_FNC),;
					AllTrim(QRYQI2->QI2_NCHAMA),;
					AllTrim(QRYQI2->STATUS),;
					AllTrim(QRYQI2->QI2_TOTTEM),;
					AllTrim(QRYQI2->QI2_DESCR),;
					STOD(QRYQI2->QI2_REGIST),;
					STOD(QRYQI2->QI2_OCORRE),;
					STOD(QRYQI2->QI2_CONPRE),;
					AllTrim(cCodigo),;
					AllTrim(cLoja),;
					AllTrim(cNome),;
					AllTrim(QRYQI2->QAA_NOME),;				
					AllTrim(QRYQI2->QI2_ORIDEP)+" - "+AllTrim(QRYQI2->QAD_DESC),;
					AllTrim(QRYQI2->QI2_VENDA),;
					AllTrim(QRYQI2->QI2_ITEMVD),;
					AllTrim(QRYQI2->QI2_CODPRO),;
					AllTrim(QRYQI2->B1_DESC),;
					QRYQI2->QI2_QTDPRO,;
					AllTrim(QRYQI2->QI2_SUPERV)+" - "+AllTrim(QRYQI2->NOME_SUPERV),;
					QRYQI2->RECNO,;
					.F.;
					})
				cFlag:=""
				QRYQI2->(Dbskip())
			EndDo
		Else
			Aviso("Apontamento de FNC","Nใo foram encontrados registros de FNC dentro dos parโmetros selecionados. Por favor, verifique.",{"Ok"})
		EndIf

		If nOpcao<>1   /// Refresh da tela

			oMarkFNC:aCols:=aItens
			oMarkFNC:oBrowse:Refresh()
			
			If(Len(aItens)>0)
				oMarkFNC:oBrowse:SetBlkBackColor({|| GETCLR(oMarkFNC:aCols,oMarkFNC:nAt)})
			EndIf
			
			oMarkApont:aCols:={}
			oMarkApont:oBrowse:Refresh()

		Endif
	Endif

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED458      บAutor  Willian Wamser    บ Data ณ  28/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados pra grade oMarkApont. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ50(cFNC,nOpcao)

	Local cQuery:=""
	Local aItens:={}
	Local cLegenda:=""

	cQuery+=" SELECT "
	cQuery+="  Z50.Z50_DTINI, "
	cQuery+="  Z50.Z50_HRINI, "
	cQuery+="  Z50.Z50_DTFIM, "
	cQuery+="  Z50.Z50_HRFIM, "
	cQuery+="  Z50.Z50_TEMPO, "
	cQuery+="  Z50.Z50_PROPOR, "
	cQuery+="  Z50.Z50_OBSERV,  "
	cQuery+="  QAA.QAA_NOME  "

	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("Z50")+" Z50 "

	cQuery+=" 	INNER JOIN "+RetSqlName("QAA")+" QAA ON  "
	cQuery+=" 		QAA.QAA_MAT = Z50.Z50_USUARI AND QAA.QAA_FILIAL='"+xFilial("QAA")+"' AND QAA.D_E_L_E_T_<>'*' " //RESPONSAVEL

	cQuery+=" WHERE "
	cQuery+="  Z50.D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  Z50.Z50_FILIAL='"+xFilial("Z50")+"' "
	cQuery+="  AND "
	cQuery+="  Z50.Z50_CODFNC='"+cFNC+"' "

	If Select("QRYZ50") <> 0
		QRYZ50->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ50"


	While QRYZ50->(!Eof())

		/*
		0 - Nใo Iniciado.
		1 - Iniciado.
		2 - Pausado.
		3 - Encerrado.
		4 - Rejeitado.
		*/

		If((QRYZ50->Z50_HRINI<>'' .and. !Empty(QRYZ50->Z50_HRINI)) .and. (QRYZ50->Z50_HRFIM=='' .or. Empty(QRYZ50->Z50_HRFIM)))
			cLegenda:="BR_VERDE"
		ElseIf((QRYZ50->Z50_HRINI<>'' .and. !Empty(QRYZ50->Z50_HRINI)) .and. (QRYZ50->Z50_HRFIM<>'' .and. !Empty(QRYZ50->Z50_HRFIM)))
			cLegenda:="BR_VERMELHO"
		EndIf

		aadd(aItens,{;
			cLegenda,;
			STOD(QRYZ50->Z50_DTINI),;
			QRYZ50->Z50_HRINI,;
			STOD(QRYZ50->Z50_DTFIM),;
			QRYZ50->Z50_HRFIM,;
			QRYZ50->Z50_TEMPO,;
			QRYZ50->Z50_PROPOR,;
			AllTrim(QRYZ50->Z50_OBSERV),;
			AllTrim(QRYZ50->QAA_NOME),;
			.F.;
		})

		QRYZ50->(Dbskip())
	End

	If nOpcao<>1   /// Refresh da tela
		
		oMarkApont:aCols:=aItens
		oMarkApont:oBrowse:Refresh()
		
	Endif

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED458    บAutor  Willian Wamser    บ Data ณ  18/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para colorir a grade de FNC.	                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GETCLR(aCols,nLinha) // controla as cores da linha

	Local nRet:=0
	Local nPosFnc:= aScan(oMarkFnc:aHeader,{|x| AllTrim(x[2]) == "FNC"})
	Local nPosDtPrEn:= aScan(oMarkFnc:aHeader,{|x| AllTrim(x[2]) == "QI2_CONPRE"})
	
	If(date() > aCols[nLinha][nPosDtPrEn] .AND. !EMPTY(aCols[nLinha][nPosDtPrEn]) .AND. ((fRetSitApo(aCols[nLinha][nPosFnc])="0") .or. (fRetSitApo(aCols[nLinha][nPosFnc])="1") .or. (fRetSitApo(aCols[nLinha][nPosFnc])="2")))
		nRet:= RGB (255,215,0)//(255,255,0) //AMARELO
	ElseIf(date()== aCols[nLinha][nPosDtPrEn] .AND. !EMPTY(aCols[nLinha][nPosDtPrEn]) .AND. ((fRetSitApo(aCols[nLinha][nPosFnc])="0") .or. (fRetSitApo(aCols[nLinha][nPosFnc])="1") .or. (fRetSitApo(aCols[nLinha][nPosFnc])="2")))
		nRet:= RGB(131,111,255) //VERDE CLARO*/
	Else
		nRet:= RGB(220,220,220) //CINZA CLARO*/
	EndIf

Return nRet

Static function fRefresh()

	Local bOk			:= {|| .T. }
	Local bCancel   	:= {|| oDlg:End() }
	Local aButtons		:= {}

	EnchoiceBar(oDlg,bOk,bCancel,,aButtons)
	oMarkFNC:Refresh()
	oDlg:Refresh()

Return
