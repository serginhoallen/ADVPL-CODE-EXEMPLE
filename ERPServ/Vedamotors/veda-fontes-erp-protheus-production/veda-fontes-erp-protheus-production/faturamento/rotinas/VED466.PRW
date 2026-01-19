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
ฑฑบPrograma  ณVED466     บAutor  Willian Wamser    บ Data ณ  23/02/22     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por criar a tela log pedidos atrasados  บฑฑ
ฑฑบDesc.     ณ do cliente.												  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED466(cCliente)

	Local aHeader   	:= {}
	Local aCols 		:= {}
	Local cNomeTela:=""
	
	Private oDlg
	Private lConfirma:=.F.

	cNomeTela:="Log pedidos atrasados do cliente: "+cCliente

	oMainWnd:ReadClientCoords()
	oDlg := MsDialog():New(1,1,300,600,OemToAnsi(cNomeTela),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlg:lMaximized := .F.
	oDlg:lEscClose:=.T.

	oPnlBody := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
	oPnlBody:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,50,18,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	aHeader:=fHdrAnexo()
	aCols:= fgetDadZ52(cCliente,1)

	oMark :=MsNewGetDados():New(100,100,100,100,/*GD_UPDATE*/,"AllwaysTrue","AllwaysTrue",,/*{}*/,,,,,,oPnlBody,aHeader,aCols,/*{||U_VD334ALT()}*/)
	oMark:oBrowse:blDblClick := {|| fMark() }

	oBotAtuali:= TButton():New(001,02,"Atualizar",oPnlRodape,{|| MsgRun("Aguarde, atualizando registros da tela..",,{||fBtnAtuali(cCliente)})},55,16,,,,.T.)
	oBotMarDes:= TButton():New(001,59,"&Marca/Desmarca",oPnlRodape,{|| fbtnMaDeAn()},55,16,,,,.T.)
	oBotDwd:= TButton():New(001,116,"&Baixar",oPnlRodape,{|| fbtnDwdAnx(AllTrim(cCliente))},55,16,,,,.T.)

	oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oMark:oBrowse:lUseDefaultColors := .T. //tiro as cores padr๕es

	ACTIVATE DIALOG oDlg CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED466    บAutor  Willian Wamser    บ Data ณ  24/02/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evento do componente oBotAtuali.			  	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnAtuali(cCliente)
	
	fgetDadZ52(cCliente,0)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED466     บAutor  Willian Wamser    บ Data ณ  23/02/22 	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Faz a marcacao dos anexos selecionados.				      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMark()

	Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})

	If oMark:aCols[oMark:nAt][nPosFLAG] == "LBNO"
		oMark:aCols[oMark:nAt][nPosFLAG]:= "LBOK"           // MARCADO
	Else
		oMark:aCols[oMark:nAt][nPosFLAG]:= "LBNO"
	EndIf

	oMark:oBrowse:Refresh()
	oDlg:Refresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED466  บAutor  ณWillian Wamser    บ Data ณ  23/02/22        บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotMarDes   ฑฑ
ฑฑบDesc.     ณreferente a tela de anexo.								   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnMaDeAn()

	Local i:=1
	Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})

	While i<=Len(oMark:aCols)

		If(oMark:aCols[i][nPosFLAG]="LBOK")
			oMark:aCols[i][nPosFLAG]:="LBNO"
		ElseIf(oMark:aCols[i][nPosFLAG]="LBNO")
			oMark:aCols[i][nPosFLAG]:="LBOK"
		EndIf
		i+=1
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED466     บAutor  Willian Wamser    บ Data ณ  23/02/22 	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotDwd	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnDwdAnx(cCliente)

	Local cCamPadrao:="C:\smartclient\downloads\"
	
	Local i:=1
	Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local cPosDireto	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z52_DIRETO"})
	Local cPosData	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z52_DTCADA"})

    Local cPastaDest:="auditoria\"
	Local cPastaFonte:="CETPEDWF\"
    Local cPastaClie:=cCliente+"\"
	Local cPastaCompleto:=cCamPadrao+cPastaDest+cPastaFonte+cPastaClie
	
	If(fconAnxMrk())

        if(!ExistDir(cCamPadrao,/*uParam2*/,.T.))
			MakeDir(cCamPadrao,/*uParam2*/,.T.)
		EndIf

		if(!ExistDir(cCamPadrao+cPastaDest,/*uParam2*/,.T.))
			MakeDir(cCamPadrao+cPastaDest,/*uParam2*/,.T.)
		EndIf

		if(!ExistDir(cCamPadrao+cPastaDest+cPastaFonte,/*uParam2*/,.T.))
			MakeDir(cCamPadrao+cPastaDest+cPastaFonte,/*uParam2*/,.T.)
		EndIf

        if(!ExistDir(cCamPadrao+cPastaDest+cPastaFonte+cPastaClie,/*uParam2*/,.T.))
			MakeDir(cCamPadrao+cPastaDest+cPastaFonte+cPastaClie,/*uParam2*/,.T.)
		EndIf

		//if(!ExistDir(cPastaCompleto,/*uParam2*/,.T.))
		//	MakeDir(cPastaCompleto,/*uParam2*/,.T.)
		//EndIf

		While((i<=Len(oMark:aCols)))
			If(oMark:aCols[i][nPosFLAG] == "LBOK")
				CpyS2T( oMark:aCols[i][cPosDireto], cPastaCompleto )
			EndIf
			i+=1
		EndDo

		Aviso("Baixar","Workflow baixado com sucesso! Os arquivos baixados estใo em: "+cPastaCompleto+".",{"Ok"})

		if(ExistDir(cPastaCompleto,/*uParam2*/,.T.))
			shellExecute("Open", "C:\Windows\explorer.exe", cPastaCompleto , "C:\", 1) // Abro o explorer com o caminho da pasta do projeto onde foi gravado os arquivos.
		EndIf

	Else
		Aviso("Baixar","Por favor, marque pelo menos um workflow para poder baixar.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED466     บAutor  Willian Wamser    บ Data ณ  23/02/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por verificar se tem anexo marcado no   บฑฑ
ฑฑบDesc.     ณ componente grade oMark.								  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fconAnxMrk()

	Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local i:=1
	Local lAchou:=.F.

	While((i<=Len(oMark:aCols).and.(lAchou=.F.) ))
		If(oMark:aCols[i][nPosFLAG] == "LBOK")
			lAchou:=.T.
		EndIf
		i+=1
	EndDo


Return lAchou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED466     บAutor  Willian Wamser    บ Data ณ  23/02/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMark                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHdrAnexo()
	*************************
	Local aHdr := {}

	SX3->(DbSetOrder(2))

	Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","","","","",""})

    SX3->(dbSeek("Z52_DTCADA"))
	Aadd(aHdr,{"Data" , SX3->X3_CAMPO , SX3->X3_PICTURE , 95 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("Z52_HRCADA"))
	Aadd(aHdr,{"Hora" , SX3->X3_CAMPO , SX3->X3_PICTURE , 95 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

    SX3->(dbSeek("Z52_DIRETO"))
	Aadd(aHdr,{"Diret๓rio" , SX3->X3_CAMPO , SX3->X3_PICTURE , 95 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED466      บAutor  Willian Wamser    บ Data ณ  23/02/22     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados na Z52010.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ52(cCliente,nOpcao)

	Local cQuery:=""
	Local aItens:={}

    cQuery+=" SELECT "
    cQuery+="  Z52_DTCADA, "
    cQuery+="  Z52_HRCADA, "
    cQuery+="  Z52_DIRETO "
    cQuery+=" FROM "
    cQuery+="  "+RetSqlName("Z52")+" "
    cQuery+=" WHERE "
    cQuery+="  D_E_L_E_T_<>'*' "
    cQuery+="  AND "
    cQuery+="  Z52_FILIAL='"+xFilial("Z52")+"' "
    cQuery+="  AND "
    cQuery+="  Z52_CLIENT='"+cCliente+"' "

 	If Select("QRYZ52") <> 0
		QRYZ52->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ52"

	While QRYZ52->(!Eof())

		aadd(aItens,{"LBNO",STOD(QRYZ52->Z52_DTCADA),QRYZ52->Z52_HRCADA,QRYZ52->Z52_DIRETO,.F.})

		QRYZ52->(Dbskip())
	End

	If nOpcao<>1   /// Refresh da tela

		oMark:aCols:=aItens
		oMark:oBrowse:Refresh()

	Endif
Return aItens
