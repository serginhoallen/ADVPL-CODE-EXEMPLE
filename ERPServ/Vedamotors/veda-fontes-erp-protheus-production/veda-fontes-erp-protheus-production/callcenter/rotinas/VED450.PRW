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
ฑฑบPrograma  ณVED441      บAutor  Willian Wamser    บ Data ณ  04/10/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por criar a tela de anexos para nใo     บฑฑ
ฑฑบDesc.     ณ conformidade/call center.                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED450(aRegistro,cAtendimento)

	Local aHeader   	:= {}
	Local aCols 		:= {}
    Local cNomeTela:=""
		
	Private oDlgAneFNC
	Private lConfirma:=.F.

    
	cNomeTela:="Anexos das FNC do atendimento: "+cAtendimento
	
	
    oMainWnd:ReadClientCoords()
	oDlgAneFNC := MsDialog():New(1,1,300,600,OemToAnsi(cNomeTela),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlgAneFNC:lMaximized := .F.
	oDlgAneFNC:lEscClose  := .F.

	oPnlAnexo := TPanel():New(nil,nil,,oDlgAneFNC,,.T.,.F.,,,1,1,,)
	oPnlAnexo:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oDlgAneFNC,,.T.,.F.,,,50,18,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	aHeader:=fHdrAnexo()
	aCols:= fgetDadZ44(aRegistro,1)

	oMarkAnexo :=MsNewGetDados():New(100,100,100,100,/*GD_UPDATE*/,"AllwaysTrue","AllwaysTrue",,/*{}*/,,,,,,oPnlAnexo,aHeader,aCols,/*{||U_VD334ALT()}*/)
	oMarkAnexo:oBrowse:blDblClick := {|| fMark() }
	
	oBotMarDes:= TButton():New(001,02,"&Marca/Desmarca",oPnlRodape,{|| fbtnMaDeAn()},55,16,,,,.T.)
	oBotExc:= TButton():New(001,59,"&Excluir",oPnlRodape,{|| fbtnExcAnx(aRegistro)},55,16,,,,.T.)
	oBotInsert:= TButton():New(001,116,"&Inserir",oPnlRodape,{|| fBtnInsert(aRegistro)},55,16,,,,.T.)

	If(FunName()=="QNCA040") //Verifica se a tela de FNC ta aberta
		If(!INCLUI .and. !ALTERA) //Variavel que ้ usada quando a rotina VED339 ้ filtrada por produto.
			oBotExc:Disable()
			oBotInsert:Disable()
		EndIf
	EndIf

	oMarkAnexo:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oMarkAnexo:oBrowse:lUseDefaultColors := .T. //tiro as cores padr๕es

	ACTIVATE DIALOG oDlgAneFNC CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED441     บAutor  Willian Wamser    บ Data ณ  04/10/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMarkAnexo                                           บฑฑ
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

	/*
    SX3->(dbSeek("Z44_CODFNC"))
	Aadd(aHdr,{"FNC" , SX3->X3_CAMPO , SX3->X3_PICTURE , 15 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z44_CODFNC",4,"FNC")


	/*
	SX3->(dbSeek("Z44_DIRETO"))
	Aadd(aHdr,{"Caminho Anexo" , SX3->X3_CAMPO , SX3->X3_PICTURE , 95 , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	*/
	U_SX3RETRG(aHdr,"Z44_DIRETO",4,"Caminho Anexo")

	Aadd(aHdr,{"Registro","RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED441     บAutor  Willian Wamser    บ Data ณ  04/10/21 	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Faz a marcacao dos anexos selecionados.				      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMark()

	Local nPosFLAG	:= aScan(oMarkAnexo:aHeader,{|x| AllTrim(x[2]) == "OK"})

	If oMarkAnexo:aCols[oMarkAnexo:nAt][nPosFLAG] == "LBNO"
		oMarkAnexo:aCols[oMarkAnexo:nAt][nPosFLAG]:= "LBOK"           // MARCADO
	Else
		oMarkAnexo:aCols[oMarkAnexo:nAt][nPosFLAG]:= "LBNO"
	EndIf

	oMarkAnexo:oBrowse:Refresh()
	oDlgAneFNC:Refresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED450  บAutor  ณWillian Wamser    บ Data ณ  04/10/21      บฑฑ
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
	Local nPosFLAG	:= aScan(oMarkAnexo:aHeader,{|x| AllTrim(x[2]) == "OK"})

	While i<=Len(oMarkAnexo:aCols)

		If(oMarkAnexo:aCols[i][nPosFLAG]="LBOK")
			oMarkAnexo:aCols[i][nPosFLAG]:="LBNO"
		ElseIf(oMarkAnexo:aCols[i][nPosFLAG]="LBNO")
			oMarkAnexo:aCols[i][nPosFLAG]:="LBOK"
		EndIf
		i+=1
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED441     บAutor  Willian Wamser    บ Data ณ  04/10/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotDwd	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnDwdAnx(aRegistro)

	Local cCamPadrao:="C:\smartclient\"
	Local cCamCompt:=cCamPadrao+"Downloads\anexofnc\"+aRegistro+"\"
	Local i:=1
	Local nPosFLAG	:= aScan(oMarkAnexo:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local cPosAnexo	:= aScan(oMarkAnexo:aHeader,{|x| AllTrim(x[2]) == "Z44_DIRETO"})
    
	If(fconAnxMrk())

		if(!ExistDir(cCamPadrao+"Downloads\",/*uParam2*/,.T.))
			MakeDir(cCamPadrao+"Downloads\",/*uParam2*/,.T.)
		EndIf

		if(!ExistDir(cCamPadrao+"Downloads\anexofnc\",/*uParam2*/,.T.))
			MakeDir(cCamPadrao+"Downloads\anexofnc\",/*uParam2*/,.T.)
		EndIf
		if(!ExistDir(cCamCompt,/*uParam2*/,.T.))
			MakeDir(cCamCompt,/*uParam2*/,.T.)
		EndIf

		While((i<=Len(oMarkAnexo:aCols)))
			If(oMarkAnexo:aCols[i][nPosFLAG] == "LBOK")
				CpyS2T( oMarkAnexo:aCols[i][cPosAnexo], cCamCompt )
			EndIf
			i+=1
		EndDo

		Aviso("Anexo - Baixar","Anexos baixados com sucesso! Os arquivos baixados estใo em: "+cCamCompt+".",{"Ok"})

		if(ExistDir(cCamCompt,/*uParam2*/,.T.))
			shellExecute("Open", "C:\Windows\explorer.exe", cCamCompt , "C:\", 1) // Abro o explorer com o caminho da pasta do projeto onde foi gravado os arquivos.
		EndIf

	Else
		Aviso("Anexo - Baixar","Por favor, marque pelo menos um anexo para poder baixar.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED441     บAutor  Willian Wamser    บ Data ณ  04/10/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por verificar se tem anexo marcado no   บฑฑ
ฑฑบDesc.     ณ componente grade oMarkAnexo.								  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fconAnxMrk()

	Local nPosFLAG	:= aScan(oMarkAnexo:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local i:=1
	Local lAchou:=.F.

	While((i<=Len(oMarkAnexo:aCols).and.(lAchou=.F.) ))
		If(oMarkAnexo:aCols[i][nPosFLAG] == "LBOK")
			lAchou:=.T.
		EndIf
		i+=1
	EndDo


Return lAchou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED441     บAutor  Willian Wamser    บ Data ณ  04/10/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotExc	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnExcAnx(aRegistro)

	Local nPosFLAG	:= aScan(oMarkAnexo:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosRecno:= aScan(oMarkAnexo:aHeader,{|x| AllTrim(x[2]) == "RECNO"})
	Local i:=1

	If(fconAnxMrk())

		While((i<=Len(oMarkAnexo:aCols)))
			If(oMarkAnexo:aCols[i][nPosFLAG] == "LBOK")
				fExcluiZ44(oMarkAnexo:aCols[i][nPosRecno])
			EndIf
			i+=1
		EndDo
		Aviso("Anexo - Exclusใo","Anexos excluํdos com sucesso!",{"Ok"})
		fgetDadZ44(aRegistro,0)

	Else
		Aviso("Anexo - Exclusใo","Por favor, marque pelo menos um anexo para poder excluir.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED441     บAutor  Willian Wamser    บ Data ณ  04/10/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do botใo oBotInsert บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnInsert(aRegistro)

	Local cPastaDest:="/anexoFNC/"
	Local aPastaRaiz:={}
	Local aArquivos:={}
	Local cRetorno:=""
	Local i:=1
    Local j:=1
    
	Aviso("Anexo - Inserir","Por favor, ao inserir anexos remova os acentos e caracteres especiais.",{"Ok"})

	if(!ExistDir(cPastaDest,/*uParam2*/,.T.))
		MakeDir(cPastaDest,/*uParam2*/,.T.)
	EndIf
		
    While (i<=len(aRegistro))

        if(!ExistDir(cPastaDest+aRegistro[i]+"/",/*uParam2*/,.T.))
		    MakeDir(cPastaDest+aRegistro[i]+"/",/*uParam2*/,.T.)
	    EndIf
        aadd(aPastaRaiz,cPastaDest+aRegistro[i]+"/")

		i+=1

	EndDo

    i:=1
	aArquivos:=U_SetFileM(aPastaRaiz,"Todos Arquivos (*.*)|*.*")
    
    While (j<=len(aRegistro))
	    While (i<=len(aArquivos))

		    cRetorno:=fNomeAnexo(aArquivos[i])
		    If(!Empty(cRetorno))
			    fInsereZ44(cPastaDest+aRegistro[j]+"/"+cRetorno,aRegistro[j])

		    EndIf
		    i+=1

	    EndDo
        i:=1
        j+=1
    EndDo

	fgetDadZ44(aRegistro,0)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED450      บAutor  Willian Wamser    บ Data ณ  04/10/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava o anexo na tabela Z44010 vinculando com a            บฑฑ  
ฑฑบDesc.     ณ FNC/CallCenter.                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fInsereZ44(cPastaDest,cRegistro)

	DBSelectArea("Z44")

	Reclock("Z44" , .T.)

	Z44->Z44_CODFNC:=cRegistro
	Z44->Z44_DIRETO:=cPastaDest
	Z44->Z44_DTCADA:=Date()
	Z44->Z44_HRCADA:=Time()
	Z44->Z44_NUSUCA:=UsrRetName(RetCodUsr())
	Z44->Z44_DTALTE:=Date()
	Z44->Z44_HRALTE:=Time()
	Z44->Z44_NUSUAL:=UsrRetName(RetCodUsr())
	Z44->Z44_FILIAL:= xFilial("Z44")
	
	Z44->(MSUnlock())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED441     บAutor  Willian Wamser    บ Data ณ  04/10/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por extrair nome do anexo do caminho.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fNomeAnexo(cCaminho)
	Local cRetorno:=""

	cRetorno:=SUBSTR(cCaminho,RAT("\",cCaminho)+1,Len(cCaminho))

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED450      บAutor  Willian Wamser    บ Data ณ  04/10/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por excluir o registro na Z44. 		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExcluiZ44(nRecno)

	Local cQryDel:=""
	Local nStatusDel:=0

	cQryDel+=" UPDATE "
	cQryDel+=" 	"+RetSqlName("Z44")+" "
	cQryDel+=" SET "
	cQryDel+=" 	D_E_L_E_T_='*', "
	cQryDel+=" 	Z44_DTALTE ='"+DTOS(Date())+"', "
	cQryDel+=" 	Z44_HRALTE='"+Time()+"', "
	cQryDel+=" 	Z44_NUSUAL='"+UsrRetName(RetCodUsr())+"', "
	cQryDel+=" 	R_E_C_D_E_L_=R_E_C_N_O_ "
	cQryDel+=" WHERE "

	
	cQryDel+=" 	R_E_C_N_O_='"+cValToChar(nRecno)+"' "
	

	cQryDel+=" 	AND "
	cQryDel+=" 	D_E_L_E_T_<>'*' "
	cQryDel+=" 	AND "
	cQryDel+=" 	Z44_FILIAL='"+xFilial("Z44")+"' "

	nStatusDel := TCSqlExec(cQryDel)

	if (nStatusDel < 0)
		//conout("TCSQLError() " + TCSQLError())
		FWLogMsg("INFO", /*cTransactionId*/, "VED450", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError() " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED450      บAutor  Willian Wamser    บ Data ณ  04/10/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados na Z44010.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ44(aRegistro,nOpcao)

	Local cQuery:=""
	Local aItens:={}
    Local i:=1

    While(i<=Len(aRegistro))

        cQuery:=" 	SELECT "
        cQuery+=" 		Z44_DIRETO, "
        cQuery+=" 		Z44_CODFNC, "
        cQuery+=" 		R_E_C_N_O_ RECNO "
        cQuery+="	FROM "
        cQuery+=" 		"+RetSqlName("Z44")+" "
        cQuery+=" 	WHERE "
        cQuery+=" 		Z44_CODFNC = '"+aRegistro[i]+"' "
        cQuery+=" 		AND "
        cQuery+=" 		D_E_L_E_T_<>'*' "
        cQuery+=" 		AND "
        cQuery+=" 		Z44_FILIAL='"+xFilial("Z44")+"' "

        If Select("QRYZ44") <> 0
            QRYZ44->(dbCloseArea())
        End

        cQuery := ChangeQuery(cQuery)
        TCQUERY cQuery NEW ALIAS "QRYZ44"

        While QRYZ44->(!Eof())

            aadd(aItens,{"LBNO",QRYZ44->Z44_CODFNC,QRYZ44->Z44_DIRETO,QRYZ44->RECNO,.F.})

            QRYZ44->(Dbskip())
        EndDo
        i+=1
    EndDo

	If nOpcao<>1   /// Refresh da tela

		oMarkAnexo:aCols:=aItens
		oMarkAnexo:oBrowse:Refresh()

	Endif
Return aItens
