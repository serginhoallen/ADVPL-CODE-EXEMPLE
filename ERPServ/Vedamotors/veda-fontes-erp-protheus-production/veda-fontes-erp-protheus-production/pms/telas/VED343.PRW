#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED343      บAutor  Willian Wamser    บ Data ณ  08/07/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para manuten็ใo de apontamentos/projetos.             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED343()
********************
	
	Local aColsProj:={}
	Local aColsProc:={}
	
	Local aHdrProj:= {}
	Local aHdrProc:={}
	Local aHdrApont:={}
	
	Private oDlg
	Private oMarkProj
    Private oMarkProce
	Private oMarkApont

	Private lUsAcTotal:=.F. //Variavel utilizada para ver se o usuแrio logado tem permissใo total na tela atrav้s do parโmetro VD_339ACGR.

	If(At(cValToChar(RetCodUsr()),AllTrim(SuperGetMV("VD_339ACGR",.F.,"/C/D/")))<>0)
		lUsAcTotal:=.T.
	Else
        Aviso("Manuten็ใo de Apontamentos/Projetos","Seu usuแrio nใo tem permissใo para entrar nessa tela, por favor, verifique com o seu superior.",{"Ok"})
        Return
	EndIf
	
	dbSelectArea("Z15")
	dbSelectArea("Z16")
    dbSelectArea("Z17")
	dbSelectArea("Z19")
	dbSelectArea("Z20")
	
	oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Manuten็ใo de Apontamentos/Projetos"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlg:lMaximized := .T.
	oDlg:lEscClose  := .F.
	
	//Pain้is
		
		//Total
			oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
			oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT

		//Cabe็alho Geral
			oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1000,200,,)
			oPnlCab:Align := CONTROL_ALIGN_TOP
			
			oPnlCabAll := TPanel():New(nil,nil,,oPnlCab,,.T.,.F.,,,50,18,,)
			oPnlCabAll:Align:= CONTROL_ALIGN_ALLCLIENT
		
			oPnlCabBt := TPanel():New(nil,nil,,oPnlCab,,.T.,.F.,,,50,18,,)
			oPnlCabBt:Align:= CONTROL_ALIGN_BOTTOM

		//Body Geral
			oPnlBodAll := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,500,200,,)
			oPnlBodAll:Align:= CONTROL_ALIGN_ALLCLIENT

		//Rodap้ Geral

			oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,300,200,,)
			oPnlRodape:Align := CONTROL_ALIGN_BOTTOM
		
			oPnlRdPeTp := TPanel():New(nil,nil,,oPnlRodape,,.T.,.F.,,,50,18,,)
			oPnlRdPeTp:Align:= CONTROL_ALIGN_TOP

			oPnlRdPeBt := TPanel():New(nil,nil,,oPnlRodape,,.T.,.F.,,,50,18,,)
			oPnlRdPeBt:Align:= CONTROL_ALIGN_BOTTOM

	//oPnlCab	
		//Grade Projeto
			aHdrProj := fHeader(0)
			aColsProj:=fgetDadZ15(1)
			
			oMarkProj :=MsNewGetDados():New(100,100,100,100,/*visualizacao*/,"AllwaysTrue","AllwaysTrue",,/*{'Z17_RECURS','Z17_ETAPA'}*/,,,,,,oPnlCabAll,aHdrProj,aColsProj)
			oMarkProj:oBrowse:blDblClick := {|| fDbClkProj()}
			oMarkProj:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
			
			If(Len(oMarkProj:aCols)>1)
				oMarkProj:nAt:=1
			EndIf
		//oPnlCabBt
			oBotAtuali:= TButton():New(001,02,"Atualizar",oPnlCabBt,{|| MsgRun("Aguarde, atualizando registros da tela..",,{||fBtnAtuali()})},55,16,,,,.T.)
			oBotPesq  := TButton():New(001,59,"&Pesquisar Projeto"	,oPnlCabBt,{|| MsgRun("Aguarde, pesquisando Projeto...",,{||fPesqProj()} )}	,55,16,,,,.T.)
			oBotAltPro:= TButton():New(001,116,"Alterar Projeto",oPnlCabBt,{|| fbtnAltPro()},55,16,,,,.T.)
			oBotVisPro:= TButton():New(001,173,"Visualizar Projeto",oPnlCabBt,{|| fbtnVisPro()},55,16,,,,.T.)
			oBotSvStPj:= TButton():New(001,230,"&Alt. Sit. Projeto"	,oPnlCabBt,{||fbotSvStPj()},55,16,,,,.T.)
				
	//oPnlBodAll
		//oMarkProce
			aHdrProc := fHeader(1)
			nPosProj:=gdFieldPos("Z15_CODPRO" ,oMarkProj:aHeader)
			
			If(Len(oMarkProj:aCols)>1)
				oMarkProj:nAt:=1
			EndIf
										
			oMarkProce :=MsNewGetDados():New(100,100,100,100,GD_UPDATE,"AllwaysTrue","AllwaysTrue",,{'Z17_STATUS'},,,,,,oPnlBodAll,aHdrProc,aColsProc)
			oMarkProce:oBrowse:blDblClick := {|| fDbClkProc() }
			oMarkProce:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	
	//oPnlRodape

		//oPnlRdPeTp
		
			oBotSvStPc  := TButton():New(001,02,"&Alt. Sit. Processo "	,oPnlRdPeTp,{|| fbotSvStPc() }	,55,16,,,,.T.)
		
		//oMarkApont
			aHdrApont := fHeader(2)
								
			oMarkApont :=MsNewGetDados():New(100,100,100,100,GD_INSERT+GD_UPDATE+GD_DELETE,"AllwaysTrue","AllwaysTrue",,{'Z19_DTINI','Z19_HRINI','Z19_DTFIM','Z19_HRFIM','Z19_OBS2','Z19_RECURS','Z19_REJEIT','Z19_APROVA'},,,,,,oPnlRodape,aHdrApont,/**/)
			oMarkApont:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

		//oPnlRdPeBt
	
			oBotSalReg  := TButton():New(001,02,"&Salvar Apontamento"	,oPnlRdPeBt,{|| MsgRun("Aguarde, salvando dados no banco..",,{||fbotSalReg()})}	,55,16,,,,.T.)
			
	Activate msDialog oDlg Centered 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED343    บAutor  Willian Wamser    บ Data ณ  14/08/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evento do componente oBotSvStPc.			  	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbotSvStPc()

	Local cCodProc:=""
	Local nPosCdProj:=gdFieldPos("Z17_CODPRO" , oMarkProce:aHeader)
	Local nPosIdenti:=gdFieldPos("Z17_IDENTI" , oMarkProce:aHeader)
		
	IF(LEN(oMarkProce:aCols)>0 .AND. oMarkProce:Nat>0)

		cCodProc:=oMarkProce:aCols[oMarkProce:Nat][nPosCdProj]+oMarkProce:aCols[oMarkProce:Nat][nPosIdenti]
	
	ELSEIF (LEN(oMarkProce:aCols)>0 .AND. (oMarkProce:Nat=0 .or.oMarkProce:Nat=""))
	
		oMarkProce:Nat:=1
		cCodProc:=oMarkProce:aCols[oMarkProce:Nat][nPosCdProj]+oMarkProce:aCols[oMarkProce:Nat][nPosIdenti]
	
	EndIf

	If(cCodProc<>"")
		
		fTlSitStat(cCodProc,1)
		fBtnAtuali()

	EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED343    บAutor  Willian Wamser    บ Data ณ  14/08/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evento do componente oBotSvStPj.			  	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbotSvStPj()

	Local nPosCdProj:=gdFieldPos("Z15_CODPRO" , oMarkProj:aHeader)
	Local cCodProj:=""


	IF(LEN(oMarkProj:aCols)>0 .AND. oMarkProj:Nat>0)

		cCodProj:=oMarkProj:aCols[oMarkProj:Nat][nPosCdProj]
	
	ELSEIF (LEN(oMarkProj:aCols)>0 .AND. (oMarkProj:Nat=0 .or.oMarkProj:Nat=""))
	
		oMarkProj:Nat:=1
		cCodProj:=oMarkProj:aCols[oMarkProj:Nat][nPosCdProj]
	
	EndIf

	If(cCodProj<>"")
		fTlSitStat(cCodProj,0)
	EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED343    บAutor  Willian Wamser    บ Data ณ  31/07/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evento do componente oBotAtuali.			  	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnAtuali()

	Local nPosIdeEta:=gdFieldPos("Z17_IDENTI" ,oMarkProce:aHeader)
	Local nPosCodPro:=gdFieldPos("Z15_CODPRO" ,oMarkProj:aHeader)

	fgetDadZ15(0)//atualiza grade de projetos
	fgetDadZ17(oMarkProj:aCols[oMarkProj:nAt][nPosCodPro],0)	
	fGetDadZ19(oMarkProce:aCols[oMarkProce:nAt][nPosIdeEta],0)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED343     บAutor  Willian Wamser    บ Data ณ  31/07/20  	  บฑฑ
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
ฑฑบPrograma  ณVED343     บAutor  Willian Wamser    บ Data ณ  31/07/20  	  บฑฑ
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
			fBtnAtuali()			
		
	Else
		Alert("Por favor, selecione uma linha da grade de projetos para poder visualizar um projeto.")
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED343    บAutor  ณWillian Wamser    บ Data ณ  31/07/20     บฑฑ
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
	Local aOpc 		:= {"2 - C๓d. Projeto","3 - Descri็ใo","9 - C๓d. Produto","10 - Desc. Produto"}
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
		If(cTmp=="2")

			nPos := aScan(oMarkProj:aCols , {|x| Upper(AllTrim(x[nPosPed])) == Upper(AllTrim(cPesquisa)) })
		
		ElseIf(cTmp=="3")
			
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
ฑฑบPrograma  ณVED343     บAutor  Willian Wamser    บ Data ณ  31/07/20  	  บฑฑ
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
ฑฑบPrograma  ณVED343     บAutor  Willian Wamser    บ Data ณ  31/07/20  	  บฑฑ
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
ฑฑบPrograma  VED343      บAutor  Willian Wamser    บ Data ณ  29/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo pelo evento Onclick do componente  oBotSalReg.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbotSalReg()

	Local lErro:=.F.
	Local nPosIdeEta:= aScan(oMarkProce:aHeader,{|x| AllTrim(x[2]) == "Z17_IDENTI"})

	If(fValGrdApt()=.F.)
	
		lErro:=fInsAltZ19()
		If(lErro=.F.)
			Aviso("Salvar Apontamento","Registro alterado com sucesso!",{"Ok"})
			fGetDadZ19(oMarkProce:aCols[oMarkProce:nAt][nPosIdeEta],0)
		EndIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339      บAutor  Willian Wamser    บ Data ณ  29/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por validar grade oMark antes de gravar บฑฑ
ฑฑบ			 ณ os dados.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValGrdApt()
	
	Local i:=1
	Local lErro:=.F.
	
	Local nPosDtIni:=gdFieldPos("Z19_DTINI" ,oMarkApont:aHeader)
	Local nPosHrIni:=gdFieldPos("Z19_HRINI" ,oMarkApont:aHeader)
	Local nPosDtFim:=gdFieldPos("Z19_DTFIM" ,oMarkApont:aHeader)
	Local nPosHrFim:=gdFieldPos("Z19_HRFIM" ,oMarkApont:aHeader)
	Local nPosRecurs:=gdFieldPos("Z19_RECURS" ,oMarkApont:aHeader)
	Local nPosRejeit:=gdFieldPos("Z19_REJEIT" ,oMarkApont:aHeader)
	Local nPosAprova:=gdFieldPos("Z19_APROVA" ,oMarkApont:aHeader)	
	
	while ((i<= Len(oMarkApont:aCols)) .and. (lErro=.F.))

		If(oMarkApont:aCols[i][19]=.F.)

			If (Empty(oMarkApont:aCols[i][nPosDtIni]))
				lErro:=.T.
				Alert("Por favor, preencha a data inํcio na linha "+cValToChar(i)+" da grade.")
			ElseIf (oMarkApont:aCols[i][nPosHrIni]="" .or. Empty(oMarkApont:aCols[i][nPosHrIni]))
				lErro:=.T.
				Alert("Por favor, preencha a hora inํcio na linha "+cValToChar(i)+" da grade.")
			ElseIf(Empty(oMarkApont:aCols[i][nPosDtFim]))
				lErro:=.T.
				Alert("Por favor, preencha a data fim na linha "+cValToChar(i)+" da grade.")
			ElseIf (oMarkApont:aCols[i][nPosHrFim]="" .or. Empty(oMarkApont:aCols[i][nPosHrFim]))
				lErro:=.T.
				Alert("Por favor, preencha a hora fim na linha "+cValToChar(i)+" da grade.")
			ElseIf (oMarkApont:aCols[i][nPosRecurs]="" .or. Empty(oMarkApont:aCols[i][nPosRecurs]))
					lErro:=.T.
					Alert("Por favor, preencha o recurso na linha "+cValToChar(i)+" da grade.")
			ElseIf (!U_338CsRec(oMarkApont:aCols[i][nPosRecurs]))
					lErro:=.T.
					Alert("Por favor, verifique o c๓digo do recurso na linha "+cValToChar(i)+" da grade, ele nใo ้ vแlido.")
			ElseIf (Empty(cValToChar(oMarkApont:aCols[i][nPosRejeit])))
					lErro:=.T.
					Alert("Por favor, preencha o campo rejeitado na linha "+cValToChar(i)+" da grade.")
			ElseIf (oMarkApont:aCols[i][nPosAprova]="" .or. Empty(oMarkApont:aCols[i][nPosAprova]))
					lErro:=.T.
					Alert("Por favor, preencha o campo aprova็ใo na linha "+cValToChar(i)+" da grade.")
			EndIf
			
		EndIf

		i+=1

	EndDo
Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED343      บAutor  Willian Wamser    บ Data ณ  29/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir/alterar os dados na Z19010. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsAltZ19()

	Local i:=1
	Local cqueryDel:=""
	Local nStatusDel:=0
	Local lErro:=.F.
		
	Local nPosIdeEta:=gdFieldPos("Z17_IDENTI" ,oMarkProce:aHeader)
	Local nPosCodPro:=gdFieldPos("Z17_CODPRO" ,oMarkProce:aHeader)

	Local nPosRecno:=gdFieldPos("Z19_RECNO" ,oMarkApont:aHeader)
	Local nPosDtIni:=gdFieldPos("Z19_DTINI" ,oMarkApont:aHeader)
	Local nPosHrIni:=gdFieldPos("Z19_HRINI" ,oMarkApont:aHeader)
	Local nPosDtFim:=gdFieldPos("Z19_DTFIM" ,oMarkApont:aHeader)
	Local nPosHrFim:=gdFieldPos("Z19_HRFIM" ,oMarkApont:aHeader)
	Local nPosObs2:=gdFieldPos("Z19_OBS2" ,oMarkApont:aHeader)
	Local nPosRecurs:=gdFieldPos("Z19_RECURS" ,oMarkApont:aHeader)
	Local nPosRejeit:=gdFieldPos("Z19_REJEIT" ,oMarkApont:aHeader)
	Local nPosAprova:=gdFieldPos("Z19_APROVA" ,oMarkApont:aHeader)
	Local cUsuNome:=""

	cUsuNome:=UsrRetName(RetCodUsr())

	while (i<= Len(oMarkApont:aCols))

		If(oMarkApont:aCols[i][19]=.F.)

			If(Empty(oMarkApont:aCols[i][nPosRecno]))

				Reclock("Z19" , .T.)

					Z19->Z19_DTINI:=oMarkApont:aCols[i][nPosDtIni]
					Z19->Z19_HRINI:=oMarkApont:aCols[i][nPosHrIni]
					Z19->Z19_DTFIM:=oMarkApont:aCols[i][nPosDtFim]
					Z19->Z19_HRFIM:=oMarkApont:aCols[i][nPosHrFim]
					Z19->Z19_OBS2:=oMarkApont:aCols[i][nPosObs2]
					Z19->Z19_RECURS:=oMarkApont:aCols[i][nPosRecurs]
					Z19->Z19_REJEIT:=oMarkApont:aCols[i][nPosRejeit]
					Z19->Z19_APROVA:=oMarkApont:aCols[i][nPosAprova]
					Z19->Z19_CODPRO:=oMarkProce:aCols[oMarkProce:nAt][nPosCodPro]
					Z19->Z19_IDEETA:=oMarkProce:aCols[oMarkProce:nAt][nPosIdeEta]
					Z19->Z19_DTCADA:=Date()
					Z19->Z19_HRCADA:=Time()
					Z19->Z19_NUSUCA:=cUsuNome
					Z19->Z19_DTALTE:=Date()
					Z19->Z19_HRALTE:=Time()
					Z19->Z19_NUSUAL:=cUsuNome
					Z19->Z19_FILIAL:= xFilial("Z19")
			
				Z19->(MSUnlock())

			ElseIf(!Empty(oMarkApont:aCols[i][nPosRecno]))

				cqueryDel+=" UPDATE "
				cqueryDel+=" "+RetSqlName("Z19")+" "
				cqueryDel+=" SET "
				cqueryDel+=" Z19_DTINI = '"+DTOS(oMarkApont:aCols[i][nPosDtIni])+"', "
				cqueryDel+=" Z19_HRINI = '"+oMarkApont:aCols[i][nPosHrIni]+"', "
				cqueryDel+=" Z19_DTFIM='"+DTOS(oMarkApont:aCols[i][nPosDtFim])+"', "
				cqueryDel+=" Z19_HRFIM= '"+oMarkApont:aCols[i][nPosHrFim]+"', "
				cqueryDel+=" Z19_OBS2= '"+oMarkApont:aCols[i][nPosObs2]+"', "
				cqueryDel+=" Z19_RECURS= '"+oMarkApont:aCols[i][nPosRecurs]+"', "
				cqueryDel+=" Z19_REJEIT= '"+oMarkApont:aCols[i][nPosRejeit]+"', "
				cqueryDel+=" Z19_APROVA= '"+oMarkApont:aCols[i][nPosAprova]+"', "
				cqueryDel+=" D_E_L_E_T_= '', "
				cqueryDel+=" Z19_DTALTE ='"+DTOS(Date())+"', "
				cqueryDel+=" Z19_HRALTE='"+Time()+"', "
				cqueryDel+=" Z19_NUSUAL='"+cUsuNome+"' "
				cqueryDel+=" WHERE "
				cqueryDel+=" R_E_C_N_O_ = '"+cValToChar(oMarkApont:aCols[i][nPosRecno])+"' "
				/*cqueryDel+=" AND "
				cqueryDel+=" D_E_L_E_T_<>'*' "*/
				cqueryDel+=" AND "
				cqueryDel+=" Z19_FILIAL='"+xFilial("Z19")+"' "

				nStatusDel := TCSqlExec(cqueryDel)

				if (nStatusDel < 0)
					lErro:=.T.
					//conout("TCSQLError() " + TCSQLError())
					FWLogMsg("INFO", /*cTransactionId*/, "VED343", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
				endif

				cqueryDel:=""
			EndIf
		Else
			If(!Empty(oMarkApont:aCols[i][nPosRecno]))
				fExcluiZ19(cValToChar(oMarkApont:aCols[i][nPosRecno]))
			EndIf
		EndIf

		i+=1

	EndDo

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338      บAutor  Willian Wamser    บ Data ณ  31/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por excluir o registro na Z19. 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExcluiZ19(cRecno)

	Local cQryDel:=""
	Local nStatusDel:=0
	
	cQryDel+=" UPDATE "
	cQryDel+=" 	"+RetSqlName("Z19")+" "
	cQryDel+=" SET "
	cQryDel+=" 	D_E_L_E_T_='*', "
	cQryDel+=" 	Z19_DTALTE ='"+DTOS(Date())+"', "
	cQryDel+=" 	Z19_HRALTE='"+Time()+"', "
	cQryDel+=" 	Z19_NUSUAL='"+UsrRetName(RetCodUsr())+"', "
	cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
	cQryDel+=" WHERE "
	cQryDel+=" 	R_E_C_N_O_='"+cRecno+"' "
	cQryDel+=" 	AND "
	cQryDel+=" 	D_E_L_E_T_<>'*' "
	cQryDel+=" 	AND "
	cQryDel+=" 	Z19_FILIAL='"+xFilial("Z19")+"' "

	nStatusDel := TCSqlExec(cQryDel)

	if (nStatusDel < 0)
		//conout("TCSQLError() " + TCSQLError())
		FWLogMsg("INFO", /*cTransactionId*/, "VED343", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED343    บAutor  Willian Wamser    บ Data ณ  28/07/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que faz o evento Double Click do componente		  บฑฑ
ฑฑบDesc.     ณ oMarkProj.                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkProj()
			
	Local nPosStatus:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "STATUS"})
	Local nPosCodPro:= aScan(oMarkProj:aHeader,{|x| AllTrim(x[2]) == "Z15_CODPRO"})

	If oMarkProj:oBrowse:nColPos == nPosStatus
		VD339LG1()
	Else
		fgetDadZ17(oMarkProj:aCols[oMarkProj:nAt][nPosCodPro],0)
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED343    บAutor  Willian Wamser    บ Data ณ  28/07/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que faz o evento Double Click do componente		  บฑฑ
ฑฑบDesc.     ณ oMarkProce.                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkProc()
			
	Local nPosStatus:= aScan(oMarkProce:aHeader,{|x| AllTrim(x[2]) == "STATUS"})
	Local nPosIdeEta:= aScan(oMarkProce:aHeader,{|x| AllTrim(x[2]) == "Z17_IDENTI"})

	If oMarkProce:oBrowse:nColPos == nPosStatus
		VD339LG2()
	Else
		fGetDadZ19(oMarkProce:aCols[oMarkProce:nAt][nPosIdeEta],0)
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED343    บAutor  Willian Wamser    บ Data ณ  28/07/20  	  บฑฑ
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
	//Essa fun็ใo de deverแ sempre seguir a legenda da tela VED339.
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
ฑฑบPrograma  VED343    บAutor  Willian Wamser    บ Data ณ  28/07/20  	  บฑฑ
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
	//Essa fun็ใo de deverแ sempre seguir a legenda da tela VED339.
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

	aAdd(aSituacoes,{"BR_LARANJA"	,OemToAnsi("Cancelado.")}) //Adicionado apenas esta legenda a mais por que na VED339 nใo aparece essa situa็ใo.
	
	BrwLegenda("Processos do projeto","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED343     บAutor  Willian Wamser    บ Data ณ  27/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHdrProj para o componente  บฑฑ
ฑฑบ          ณ grade.		                                              บฑฑ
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
		
		/*
		SX3->(dbSeek("Z15_CODPRO"))
		Aadd(aHdr,{" C๓d. Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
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
		
		Aadd(aHdr,{"Status","Z15_STATUS", "" , 12 , 0,"",.F.,"","","","" ,"","","",""})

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
	
		Aadd(aHdr, {" ","STATUS","@BMP",2,0,".F.","","C","","","","","",""})
		
		/*
		SX3->(dbSeek("Z17_SEQUEN"))
		Aadd(aHdr,{"Seq." , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_SEQUEN",4,"Seq.")

		/*
		SX3->(dbSeek("Z17_CODPRO"))
		Aadd(aHdr,{" Projeto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_CODPRO",4,"Projeto")

		/*
		SX3->(dbSeek("Z17_ETAPA"))
		Aadd(aHdr,{" C๓d. Etapa" , SX3->X3_CAMPO , SX3->X3_PICTURE , 6 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z17_ETAPA",4,"C๓d. Etapa")

		/*
		SX3->(dbSeek("Z16_DESCRI"))
		Aadd(aHdr,{"Desc. Etapa" , SX3->X3_CAMPO , SX3->X3_PICTURE , 80  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
		*/
		U_SX3RETRG(aHdr,"Z16_DESCRI",4,"Desc. Etapa")
		
		Aadd(aHdr,{"Status","Z17_STATUS", "" , 12 , 0,"",.F.,"","","","" ,"","","",""})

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
		
		U_SX3RETRG(aHdr,"Z15_DESCRI",4,"Desc. Projeto",,,,,.F.)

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

	ElseIf(nOpcao=2)
		
			/*
			SX3->(dbSeek("Z19_DTINI"))
			Aadd(aHdr,{"Dt. Inicio" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"Z19_DTINI",4,"Dt. Inicio")

			/*
			SX3->(dbSeek("Z19_HRINI"))
			Aadd(aHdr,{"Hora Inicio" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD343Hr(0)",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"Z19_HRINI",4,"Hora Inicio")
			
			/*
			SX3->(dbSeek("Z19_DTFIM"))
			Aadd(aHdr,{"Dt. Fim" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"Z19_DTFIM",4,"Dt. Fim")
			
			/*
			SX3->(dbSeek("Z19_HRFIM"))
			Aadd(aHdr,{"Hora Fim" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD343Hr(1)",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"Z19_HRFIM",4,"Hora Fim")

			Aadd(aHdr,{"Tempo Total","TEMPOTOTAL", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})
			
			/*
			SX3->(dbSeek("Z19_OBS2"))
			Aadd(aHdr,{"Observa็ใo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"Z19_OBS2",4,"Observa็ใo")
			
			/*
			SX3->(dbSeek("Z19_RECURS"))
			Aadd(aHdr,{"Recurso" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD343ARc()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"Z19_RECURS",4,"Recurso")
			
			/*
			SX3->(dbSeek("AE8_DESCRI"))
			Aadd(aHdr,{"Desc. Recurso" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"AE8_DESCRI",4,"Desc. Recurso")

			/*
			SX3->(dbSeek("Z19_REJEIT"))
			Aadd(aHdr,{"Rejeitado" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"Z19_REJEIT",4,"Rejeitado")
			
			/*
			SX3->(dbSeek("Z19_APROVA"))
			Aadd(aHdr,{"Aprovado" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"Z19_APROVA",4,"Aprovado")

			/*
			SX3->(dbSeek("Z19_DTCADA"))
			Aadd(aHdr,{"Dt. Cadastro" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"Z19_DTCADA",4,"Dt. Cadastro")
			
			/*
			SX3->(dbSeek("Z19_HRCADA"))
			Aadd(aHdr,{"Hora Cadastro" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"Z19_HRCADA",4,"Hora Cadastro")
			
			/*
			SX3->(dbSeek("Z19_NUSUCA"))
			Aadd(aHdr,{"Usu. Cadastro" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"Z19_NUSUCA",4,"Usu. Cadastro")

			/*
			SX3->(dbSeek("Z19_DTALTE"))
			Aadd(aHdr,{"Dt. Altera็ใo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"Z19_DTALTE",4,"Dt. Altera็ใo")

			/*
			SX3->(dbSeek("Z19_HRALTE"))
			Aadd(aHdr,{"Hora Altera็ใo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"Z19_HRALTE",4,"Hora Altera็ใo")
		
			/*
			SX3->(dbSeek("Z19_NUSUAL"))
			Aadd(aHdr,{"Usu. Altera็ใo" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"Z19_NUSUAL",4,"Usu. Altera็ใo")
						
			/*
			SX3->(dbSeek("Z19_IDEETA"))
			Aadd(aHdr,{"Identificador" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
			*/
			U_SX3RETRG(aHdr,"Z19_IDEETA",4,"Identificador")

			Aadd(aHdr,{"Registro","Z19_RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})
	EndIf

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED343     บAutor  ณWillian Wamser    บ Data ณ  18/08/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para alterar o total de horas na oMarkApont.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD343Hr(nOpc)
	
	Local nPosTotHr:=gdFieldPos("TEMPOTOTAL" ,oMarkApont:aHeader)
	Local nPosHrIni:=gdFieldPos("Z19_HRINI" ,oMarkApont:aHeader)
	Local nPosHrFim:=gdFieldPos("Z19_HRFIM" ,oMarkApont:aHeader)
	Local cTotHr:="00:00"

	If(nOpc=0)
		If(!Empty(&(READVAR())).and.!Empty(oMarkApont:aCols[oMarkApont:nat][nPosHrFim]))
			cTotHr:=U_fMascHr(SubHoras(oMarkApont:aCols[oMarkApont:nat][nPosHrFim],&(READVAR())))
		Else
			cTotHr:="Em andamento.."
		EndIf
	ElseIf(nOpc=1)
		If(!Empty(oMarkApont:aCols[oMarkApont:nat][nPosHrIni]).and.!Empty(&(READVAR())))
			cTotHr:=U_fMascHr(SubHoras(&(READVAR()),oMarkApont:aCols[oMarkApont:nat][nPosHrIni]))
		Else
			cTotHr:="Em andamento.."
		EndIf
	EndIf

	oMarkApont:aCols[oMarkApont:nat][nPosTotHr]:= cTotHr
	oMarkApont:oBrowse:Refresh()
	
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED343     บAutor  ณWillian Wamser    บ Data ณ  18/08/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para alterar a descri็ใo do recurso na oMarkApont.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD343ARc()
	
	Local nPosDsRec:=gdFieldPos("AE8_DESCRI" ,oMarkApont:aHeader)
		
	DBSelectArea("AE8")
	DbSetOrder(1)
	DBSeek(xFilial("AE8")+&(READVAR()))
	oMarkApont:aCols[oMarkApont:nat][nPosDsRec]:= AE8->AE8_DESCRI
	oMarkApont:oBrowse:Refresh()
	DBCloseArea("AE8")

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED339      บAutor  Willian Wamser    บ Data ณ  09/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alterar os dados na Z15010 para     บฑฑ
ฑฑบDesc.     ณ o componente oMarkProj.									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ15(nOpcao)

	Local cQuery:=""
	Local cLegenda:=""
	Local aItens:={}
	Local nStatusPro:=0
	Local cDscStatus:=""
	Local cTipo:=""

	cQuery+=" SELECT "
	cQuery+="   Z15.Z15_CODPRO, "
    cQuery+="   Z15.Z15_DESCRI, "
    cQuery+="   Z15.Z15_DTINI, "
    cQuery+="   Z15.Z15_COORDE, "
    cQuery+="   AE8.AE8_DESCRI NOME_COORDE, "
    cQuery+="   Z15.R_E_C_N_O_ RECNO, "
	cQuery+="   Z15.Z15_TIPO, "
	cQuery+="   Z15.Z15_STATUS, "
	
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
	
	cQuery+=" WHERE "
	cQuery+="   Z15.D_E_L_E_T_<>'*' "
	cQuery+="   AND Z15.Z15_MODELO=0 "
	cQuery+="   AND Z15.Z15_FILIAL='"+xFilial("Z15")+"' "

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

		If(QRYZ15->Z15_STATUS=0)
			cDscStatus:="Aberto"
		ElseIF(QRYZ15->Z15_STATUS=1)
			cDscStatus:="Encerrado"
		ElseIF(QRYZ15->Z15_STATUS=2)
			cDscStatus:="Cancelado"
		EndIf
		
		If( !Empty(AllTrim(QRYZ15->DESC_GRUTIP)) /*.AND. !Empty(AllTrim(QRYZ15->DESC_TIPO))*/)
			If(!Empty(AllTrim(QRYZ15->DESC_TIPO)).and.AllTrim(QRYZ15->DESC_TIPO)<>"")
				cTipo:= AllTrim(QRYZ15->DESC_GRUTIP)+" > "+AllTrim(QRYZ15->DESC_TIPO)
			Else
				cTipo:= AllTrim(QRYZ15->DESC_GRUTIP)
			EndIf
		EndIf

		aadd(aItens,{cLegenda,QRYZ15->Z15_CODPRO,QRYZ15->Z15_DESCRI,STOD(QRYZ15->Z15_DTINI),cDscStatus,QRYZ15->Z15_COORDE,QRYZ15->NOME_COORDE,cTipo,QRYZ15->RECNO,.F.})	
		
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
ฑฑบPrograma  VED339      บAutor  Willian Wamser    บ Data ณ  09/07/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados pra grade oMarkProce.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ17(cCodPro,nOpcao)

	Local cQuery:=""
	Local aItens:={}
	Local cLegenda:=""
	Local cDscStatus:=""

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
	cQuery+=" 	CAST (Z17_STATUS AS VARCHAR(1)), "
	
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
	cQuery+=" 		Z152.Z15_CODPRO=Z17.Z17_CODPRO AND Z152.Z15_FILIAL = '"+xFilial("Z15")+"' AND Z152.D_E_L_E_T_<>'*' AND Z152.Z15_MODELO = 0	"

	cQuery+=" 	LEFT JOIN "+RetSqlName("Z15")+" Z15 ON "
	cQuery+=" 		Z15.Z15_CODPRO=Z17.Z17_COSUPR AND Z15.Z15_FILIAL = '"+xFilial("Z15")+"' AND Z15.D_E_L_E_T_<>'*'	"
	
	cQuery+=" WHERE "

	cQuery+=" 	Z17.Z17_CODPRO = '"+cCodPro+"' "
	cQuery+=" 	AND "
	cQuery+="   Z17.Z17_STATUS IN (0,1,2,3,4,5) "
			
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
		5 - Cancelado
		*/

		If(QRYZ17->Z17_STATUS=0)
			cLegenda:="BR_CINZA"
			cDscStatus:="Nใo Iniciado"
		ElseIf(QRYZ17->Z17_STATUS=1)
			cLegenda:="BR_VERDE"
			cDscStatus:="Iniciado"
		ElseIf(QRYZ17->Z17_STATUS=2)
			cLegenda:="BR_AMARELO"
			cDscStatus:="Pausado"
		ElseIf(QRYZ17->Z17_STATUS=3)
			cLegenda:="BR_VERMELHO"
			cDscStatus:="Encerrado"
		ElseIf(QRYZ17->Z17_STATUS=4)
			cLegenda:="BR_CANCEL"
			cDscStatus:="Rejeitado"
		ElseIf(QRYZ17->Z17_STATUS=5)
			cLegenda:="BR_LARANJA"
			cDscStatus:="Cancelado"
		EndIf	

		aadd(aItens,{cLegenda,QRYZ17->Z17_SEQUEN,QRYZ17->Z17_CODPRO,QRYZ17->Z17_ETAPA,QRYZ17->Z16_DESCRI,cDscStatus,QRYZ17->Z17_RECURS,QRYZ17->AE8_DESCRI,QRYZ17->Z17_COSUPR,QRYZ17->Z15_DESCRI,STOD(QRYZ17->Z17_DTPREN),QRYZ17->Z17_IDENTI,QRYZ17->Z19_RECNO,.F.})	
		
		QRYZ17->(Dbskip())
	End
	
	If nOpcao<>1   /// Refresh da tela
		If(Len(aItens)>0)
			oMarkProce:aCols:=aItens
			oMarkProce:oBrowse:Refresh()
		EndIf
	Endif	

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED343      บAutor  Willian Wamser    บ Data ณ  14/08/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados pra grade oMarkApont.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGetDadZ19(cIdeEtapa,nOpcao)

	Local cQuery:=""
	Local aItens:={}
	Local cTpTotal:=""
	Local lDelete:=.F.
		
	cQuery+=" SELECT "
	cQuery+=" 	Z19.Z19_DTINI, "
	cQuery+=" 	Z19.Z19_HRINI, "
	cQuery+=" 	Z19.Z19_DTFIM, "
	cQuery+=" 	Z19.Z19_HRFIM, "
	cQuery+=" 	Z19.Z19_OBS2, "
	cQuery+=" 	Z19.Z19_REJEIT, "
	cQuery+=" 	Z19.Z19_APROVA, "
	cQuery+=" 	Z19.Z19_RECURS, "
	cQuery+=" 	AE8.AE8_DESCRI, "
	cQuery+=" 	Z19.Z19_DTCADA, "
	cQuery+=" 	Z19.Z19_HRCADA, "
	cQuery+=" 	Z19.Z19_NUSUCA, "
	cQuery+=" 	Z19.Z19_DTALTE, "
	cQuery+=" 	Z19.Z19_HRALTE, "
	cQuery+=" 	Z19.Z19_NUSUAL, "
	cQuery+=" 	Z19.Z19_IDEETA,	"
	cQuery+=" 	Z19.D_E_L_E_T_ Z19_DELETE, "
	cQuery+=" 	Z19.R_E_C_N_O_ Z19_RECNO "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("Z19")+" Z19 "
	cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE8 ON  "
	cQuery+=" 		AE8.AE8_RECURS=Z19.Z19_RECURS AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "
	cQuery+=" WHERE "
	cQuery+="  Z19.Z19_FILIAL='"+xFilial("Z19")+"' "
	/*cQuery+="  AND "
	cQuery+="  Z19.D_E_L_E_T_<>'*' "*/
	cQuery+="  AND "
	cQuery+="  Z19.Z19_IDEETA = '"+cIdeEtapa+"' "
	cQuery+=" ORDER BY Z19.R_E_C_N_O_ "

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

		lDelete:= (QRYZ19->Z19_DELETE=='*')

		aadd(aItens,{STOD(QRYZ19->Z19_DTINI),QRYZ19->Z19_HRINI,STOD(QRYZ19->Z19_DTFIM),QRYZ19->Z19_HRFIM,cTpTotal,QRYZ19->Z19_OBS2,QRYZ19->Z19_RECURS,QRYZ19->AE8_DESCRI,QRYZ19->Z19_REJEIT,AllTrim(QRYZ19->Z19_APROVA),STOD(QRYZ19->Z19_DTCADA),QRYZ19->Z19_HRCADA,QRYZ19->Z19_NUSUCA,STOD(QRYZ19->Z19_DTALTE),QRYZ19->Z19_HRALTE,QRYZ19->Z19_NUSUAL,QRYZ19->Z19_IDEETA,QRYZ19->Z19_RECNO,lDelete})	
		
		QRYZ19->(Dbskip())
	End

	If nOpcao<>1   /// Refresh da tela
		If(Len(aItens)>=0)
			oMarkApont:aCols:=aItens
			oMarkApont:oBrowse:Refresh()
			//oMarkProce:oBrowse:SetBlkBackColor({|| GETCLR(oMarkProce:aHdrProj,oMarkProce:nAt)})			
		EndIf
	Endif	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED343      บAutor  Willian Wamser    บ Data ณ  10/08/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pela tela de altera็ใo da situa็ใo do	  บฑฑ
ฑฑบDesc.     ณ processo/projeto.										  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTlSitStat (cCodReg,nOpc)

	
	Local cTitulo:=""
	Local aOpcoes:={}
	Local cComboSts

	Private oDlgVDExp
	Private lConfirma:=.F.
	

	If (nOpc=0)
		cTitulo:="do projeto"

		AAdd(aOpcoes,"0=Aberto")
		AAdd(aOpcoes,"1=Encerrado")
		AAdd(aOpcoes,"2=Cancelado")
		
	ElseIF(nOpc=1)
		cTitulo:="do processo"

		AAdd(aOpcoes,"0=Nใo Iniciado")
		AAdd(aOpcoes,"1=Iniciado")
		AAdd(aOpcoes,"2=Pausado")
		AAdd(aOpcoes,"3=Encerrado")
		AAdd(aOpcoes,"4=Rejeitado")
		AAdd(aOpcoes,"5=Cancelado")

	EndIf

	oDlgSitSt := MsDialog():New(1,1,100,500,OemToAnsi("Altera็ใo de status "+cTitulo),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlgSitSt:lMaximized := .F.
	oDlgSitSt:lEscClose  := .F.

	oPnlSitSt := TPanel():New(nil,nil,,oDlgSitSt,,.T.,.F.,,,1,1,,)
	oPnlSitSt:Align := CONTROL_ALIGN_ALLCLIENT

	oSay := TSay():New(09,05,{|| "Status:"},oPnlSitSt,,,,,,.T.,,,22,20,,,,,,.F.)
	
	If (nOpc=0)
		DbSelectArea("Z15")
		DbSetOrder(1)
		DBSeek(xFilial("Z15")+cCodReg)
		cComboSts:=cValToChar(Z15->Z15_STATUS)
		dbCloseArea("Z15")
	ElseIf (nOpc=1)
		DbSelectArea("Z17")
		DbSetOrder(1)
		DBSeek(xFilial("Z17")+cCodReg)
		cComboSts:=cValToChar(Z17->Z17_STATUS)
		dbCloseArea("Z17")
	EndIf

	oComboSts := TComboBox():New(05,029,bSetGet(cComboSts), aOpcoes,100,20,oPnlSitSt,,/*OnChange*/,,,,.T.,,,)
	oComboSts:lEditable:=.T. //Combobox como nใo editavel
	//oComboSts:Refresh()
	
	oBotSvAtSt := TButton():New(05,131,"&Salvar"	,oPnlSitSt,{|| MsgRun("Aguarde, salvando altera็ใo..",,{||fCgCbSts(cCodReg,nOpc)} )}	,55,16,,,,.T.)

	ACTIVATE DIALOG oDlgSitSt CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED343      บAutor  Willian Wamser    บ Data ณ  10/08/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento do botใo oBotSvAtOp    	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCgCbSts(cCodReg,nOpc)
	
	Local cCodSts:=""
	
	If (oComboSts:nAt>0)
		
		cCodSts:=SubStr(oComboSts:aItems[oComboSts:nAt],1,At("=",oComboSts:aItems[oComboSts:nAt])-1)

		fSlvAltSts(cCodReg,cCodSts,nOpc)
		fBtnAtuali()
		Close(oDlgSitSt)
	Else
		Alert("Por favor, selecione uma situa็ใo para poder salvar.")
		oComboSts:SetFocus()
	EndIf
				
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED343      บAutor  Willian Wamser    บ Data ณ  10/08/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por salvar a situa็ใo alterada do		  บฑฑ
ฑฑบDesc.     ณ processo.												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSlvAltSts (cCodReg,cCodSts,nOpc)
	
	If(nOpc=0)

		DbSelectArea("Z15")
		DbSetOrder(1) 

		If DbSeek(xFilial("Z15")+cCodReg)
			
			Reclock("Z15", .F.)

				Z15->Z15_STATUS:=Val(cCodSts)
				Z15->Z15_NUSUAL:=UsrRetName(RetCodUsr())
				Z15->Z15_DTALTE:=DATE()
				Z15->Z15_HRALTE:=TIME()
			
			Z15->(MSUnlock())
		
		EndIf

	ElseIf(nOpc=1)
		
		DbSelectArea("Z17")
		DbSetOrder(1) 

		If DbSeek(xFilial("Z17")+cCodReg)
			
			Reclock("Z17", .F.)

				Z17->Z17_STATUS:=Val(cCodSts)
				Z17->Z17_NUSUAL:=UsrRetName(RetCodUsr())
				Z17->Z17_DTALTE:=DATE()
				Z17->Z17_HRALTE:=TIME()
			
			Z17->(MSUnlock())
		
		EndIf
		
	EndIf
	
	Aviso("Altera็ใo de Status","Altera็ใo realizada com sucesso!",{"Ok"})

Return
