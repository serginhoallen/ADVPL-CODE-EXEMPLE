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
ฑฑบPrograma  ณVED412      บAutor  Willian Wamser    บ Data ณ  30/04/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para movimenta็ใo da Z39.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED412()
	********************
	Local aCols:={}
	Local aHeader:= {}

	Private cPerg	:= 'VED412'
	Private oDlg
	Private oMark
	Private oMarkItem

	Private cFilLocFab:=""
	Private cIptLocFab:=""

	dbSelectArea("Z37")
	dbSelectArea("Z38")
	dbSelectArea("Z39")
	dbSelectArea("Z40")

	/*1-Embalagem.
	2-Descarrego.
	3-Almoxarifado.*/

	fAjusSX1(cPerg)
	If(Pergunte(cPerg,.T.))

		If(MV_PAR01 = 1)
            cFilLocFab:="1"
			cIptLocFab:="Embalagem"
		ElseIf(MV_PAR01 = 2)
            cFilLocFab:="2"
			cIptLocFab:="Descarrego"
		EndIf
	

		oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Movimenta็ใo produ็ใo p/ almoxarifado"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
		oDlg:lMaximized := .T.
		oDlg:lEscClose  := .F.

		//Pain้is
		oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
		oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT

		oPnlCab:= TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,50,18,,)
		oPnlCab:Align := CONTROL_ALIGN_TOP
		
		oPnlRodape:=TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,50,18,,)
		oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

		//oPnlCab

		/*1-Embalagem.	
		2-Descarrego.
		3-Almoxarifado.*/

		oIptDcProd:= TGet():New(001,002,bSetGet(cIptLocFab),oPnlCab,50,14,,,,,,,,.T.,,,{||.T.},,,,.T.,,,,,,,,,,'Local Fแbrica',2)

		//Body
		//Grade
		aHeader := fHeader()
		aCols:=fgetDadZ39(1,cFilLocFab)

		oMark:=MsNewGetDados():New(100,100,100,100,GD_UPDATE,"AllwaysTrue","AllwaysTrue",,{'QTDEREC'},,,,,,oPnlTot,aHeader,aCols)
		oMark:oBrowse:blDblClick := {|| fDbClkOMrk()}
		oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT	

		//oPnlRodape

		oBotAtuali:= TButton():New(001,002,"Atualizar"			,oPnlRodape,{|| MsgRun("Aguarde, atualizando registros da tela..",,{||fBtnAtuali()})},55,16,,,,.T.)
		oBotParame:= TButton():New(001,059,"Parโmetros"			,oPnlRodape,{|| fbtnParame()},55,16,,,,.T.)
		oBotPesq  := TButton():New(001,116,"&Pesquisar"			,oPnlRodape,{|| MsgRun("Aguarde, pesquisando Projeto...",,{||fPesqProj()} )}	,55,16,,,,.T.)
		oBotMarDes:= TButton():New(001,173,"&Marca/Desmarca"	,oPnlRodape,{|| fbtnMarDes()},55,16,,,,.T.)
		oBotTransf:= TButton():New(001,230,"&Transferir"		,oPnlRodape,{|| fBtnTransf()},55,16,,,,.T.)	

		Activate msDialog oDlg Centered //On Init fRefresh()

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED412    บAutor  Willian Wamser    บ Data ณ  04/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna Etapas selecionadas na grade oMark.				  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnParame()

	If(Pergunte(cPerg,.T.))
		If(MV_PAR01 = 1)
            cFilLocFab:="1"
			cIptLocFab:="Embalagem"
		ElseIf(MV_PAR01 = 2)
            cFilLocFab:="2"
			cIptLocFab:="Descarrego"
		EndIf
		oMark:aCols:={}
		fgetDadZ39(0,cFilLocFab)
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED412    บAutor  Willian Wamser    บ Data ณ  03/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna Etapas selecionadas na grade oMark.				  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRegMarc()

	Local i:=1
	Local aRetorno:={}
	Local nPosFLAG	:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosOp:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z39_OP"})
	Local nPosProdut:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "B1_COD"})
	Local nPosDsProd:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "B1_DESC"})
	Local nPosQtdRec:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "QTDEREC"})
	//Local nPosIdenti:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z39_IDENT"})

	While(i<=len(oMark:Acols))

		If oMark:aCols[i][nPosFLAG] == "LBOK"
			AAdd(aRetorno,{oMark:Acols[i][nPosOp],oMark:Acols[i][nPosProdut],oMark:Acols[i][nPosDsProd],oMark:Acols[i][nPosQtdRec]/*,oMark:Acols[i][nPosIdenti]*/})
		EndIf
		i+=1

	EndDo

	/*
	Retorno: 1 - OP, 2 - Produto,3 - Desc. Produto, 4 - Quantidade recolhida
	*/

Return	aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338  บAutor  ณWillian Wamser    บ Data ณ  03/05/2021      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel pelo evento OnClick do botใo oBotMarDes   ฑฑ
ฑฑบDesc.     ณreferente a tela de anexo.								   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnMarDes()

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
ฑฑบPrograma  VED412    บAutor  Willian Wamser    บ Data ณ  03/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evento do componente fBtnTransf.			  	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnTransf()

	Local aRegistros:={}
	Local i:=1
	Local nQtdeApt:=0
	Local lErro:=.F.
	Local cMensagem:=""
	
	aRegistros:=fRegMarc()//Retorno: 1 - OP, 2 - Produto,3 - Desc. Produto, 4 - Quantidade recolhida
	
	If(Len(aRegistros)>0)
		If(Aviso("Movimenta็ใo produ็ใo p/ almoxarifado","Deseja realmente transferir os registros marcados?",{"Sim","Nใo"})=1)

			While(i<=len(aRegistros) /*.and. lErro=.F.*/)

				nQtdeApt:=fConsQtde(aRegistros[i][1],cFilLocFab)

				If(nQtdeApt<>aRegistros[i][4])
					lErro:=.T.
					cMensagem+="OP: "+aRegistros[i][1]+" | Produto: "+aRegistros[i][2]+" "+Chr(13)+Chr(10) 
				EndIf

				i+=1

			EndDo

			If(lErro)
				Aviso("Movimenta็ใo produ็ใo p/ almoxarifado","Por favor, verifique a quantidade recolhida, ela nใo ้ igual a quantidade que foi produzida para a seguinte(s) OP."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+cMensagem,{"Ok"})
			Else
				If(cFilLocFab=="1")
					fTransf()
				ElseIf(cFilLocFab=="2")
					fTelaMovim(aRegistros)
					fMovEndere(aRegistros)
					Aviso("Movimenta็ใo produ็ใo p/ almoxarifado","Movimenta็ใo realizada!",{"Ok"})
					fBtnAtuali()
				EndIf

			EndIf

		EndIf
	Else
		Aviso("Movimenta็ใo produ็ใo p/ almoxarifado","Por favor, selecione pelo menos um registro na grade.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED412    บAutor  Willian Wamser    บ Data ณ  10/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ realiza o movimento de endere็o.							  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMovEndere(aRegistros)

	Local i:=1
	Local j:=1
	Local cUsuario:=""
	Local aRegZ39:={}
	
	cUsuario:=UsrRetName(RetCodUsr())
		
	//Retorno: 1 - OP, 2 - Produto,3 - Desc. Produto, 4 - Quantidade recolhida
	While(i<=Len(aRegistros))
		aRegZ39:={}
		aRegZ39:=fRetRegOP(aRegistros[i][1],'2') //{QRYZ39REG->Z39_OP,QRYZ39REG->Z39_PRODUT,QRYZ39REG->Z39_QUANT,QRYZ39REG->Z39_IDENT}
		While(j<=Len(aRegZ39))
			fUpdateZ39("2",aRegZ39[j][1])
			U_fCadaZ39(aRegZ39[j][1],"2",aRegZ39[j][3],"S",cUsuario,"2",aRegZ39[j][3],aRegZ39[j][4])
			U_fCadaZ39(aRegZ39[j][1],"3",aRegZ39[j][3],"E",cUsuario,"2",aRegZ39[j][3],aRegZ39[j][4])
			j+=1
		EndDo
		j:=1
		i+=1
	EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED412    บAutor  Willian Wamser    บ Data ณ  04/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que monta a tela de movimenta็ใo de endere็o.		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTelaMovim(aRegistros)

	//Private cIptEndere:=space(30)
	Private oDlgVDExp
	Private lConfirma:=.F.

	oDlgEndPro := MsDialog():New(1,1,600,1100,OemToAnsi("Endere็o de produto"),,,.F.,DS_MODALFRAME/*remove botใo X*/,,,,oMainWnd,.T.,,,.F.)
	oDlgEndPro:lMaximized := .F.
	oDlgEndPro:lEscClose  := .F.

	oPnlBody := TPanel():New(nil,nil,,oDlgEndPro,,.T.,.F.,,,1,1,,)
	oPnlBody:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPnlRodape := TPanel():New(nil,nil,,oDlgEndPro,,.T.,.F.,,,50,18,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM
	
	//oIptEndere:= TGet():New(001,002,bSetGet(cIptEndere),oPnlEndPro,100,14,,,,,,,,.T.,,,{||.T.},,,,.F./*READONLY*/,,,,,,,,,,'Endere็o:',2)

	aHeaderMov := fHeaderMov()
	aColsMov:=fgetDadMov(aRegistros)
	oMarkMov:=MsNewGetDados():New(100,100,100,100,GD_UPDATE,"AllwaysTrue","AllwaysTrue",,{'B1_LOCFIS'},,,,,,oPnlBody,aHeaderMov,aColsMov)
	oMarkMov:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	
	oBotSalvar := TButton():New(001,002,"&Salvar"	,oPnlRodape,{|| MsgRun("Aguarde, endere็ando produto..",,{||fbtnSalvar(fgetDadMov(aRegistros),oMarkMov:aCols)} )}	,55,16,,,,.T.)

	ACTIVATE DIALOG oDlgEndPro CENTER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED412     บAutor  Willian Wamser    บ Data ณ  03/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMarkMov                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeaderMov()
	*************************

	Local aHdr := {}

	DbSelectArea("SX3")
	//SX3->(DbSetOrder(1))
	SX3->(DbSetOrder(2))

	//Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","","","","",""})

	SX3->(dbSeek("Z39_OP"))
	Aadd(aHdr,{"OP" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("B1_COD"))
	Aadd(aHdr,{"Produto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("B1_DESC"))
	Aadd(aHdr,{"Desc. Produto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("B1_LOCFIS"))
	Aadd(aHdr,{"Local Fํsico" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
	//Aadd(aHdr,{"Registro","Z37_RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED412      บAutor  Willian Wamser    บ Data ณ  21/05/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados para o componente    บฑฑ
ฑฑบDesc.     ณ oMarkMov.    											  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadMov(aRegistros)

	Local cQuery:=""
	Local aItens:={}
	Local i:=1

	While(i<=Len(aRegistros))
	
		cQuery:=""
		cQuery+=" SELECT "
		cQuery+="   C2.C2_PRODUTO, "
		cQuery+="   B1.B1_DESC, "
		cQuery+="   B1.B1_LOCFIS "
		cQuery+=" FROM "
		cQuery+="  SC2010 C2 "
		cQuery+="  INNER JOIN SB1010 B1 on "
		cQuery+=" 	B1.B1_COD=C2_PRODUTO AND B1.D_E_L_E_T_<>'*' AND B1.B1_FILIAL='"+xFilial("SB1")+"' "
		cQuery+=" WHERE "
		cQuery+=" 	C2.D_E_L_E_T_<>'*' "
		cQuery+=" 	AND "
		cQuery+=" 	C2.C2_FILIAL='"+xFilial("SC2")+"' "
		cQuery+=" 	AND "
		cQuery+=" 	C2.C2_NUM+C2.C2_ITEM+C2.C2_SEQUEN = '"+aRegistros[i][1]+"' "

		If Select("QRYSC2") <> 0
			QRYSC2->(dbCloseArea())
		End

		cQuery := ChangeQuery(cQuery)
		TCQUERY cQuery NEW ALIAS "QRYSC2"

		If(QRYSC2->(!Eof()))

			aadd(aItens,{aRegistros[i][1],QRYSC2->C2_PRODUTO,QRYSC2->B1_DESC,QRYSC2->B1_LOCFIS,.F.})
			
		EndIf

		//QRYSC2->(Dbskip())
		i+=1

	EndDo

	//oMark:aCols:=aItens
	//oMark:oBrowse:Refresh()
	
Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED412      บAutor  Willian Wamser    บ Data ณ  04/05/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento do botใo oBotSalvar.    	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnSalvar(aRegistros,aItemGrade)
	
	Local i:=1
	Local j:=1
	Local aRegZ39:={}
	Local cLocPad:=""
		
	//If (cIptEndere<>"" .and. !Empty(cIptEndere))
		
		While(i<=Len(aRegistros))
			
			If((AllTrim(fLocFisSB1(aRegistros[i][2]))<>AllTrim(aItemGrade[i][4])) .and. (!Empty(aItemGrade[i][4]).and.aItemGrade[i][4]<>''))
				
				aRegZ39:={}
				aRegZ39:=fRetRegOP(aRegistros[i][1],'2')	//{QRYZ39REG->Z39_OP,QRYZ39REG->Z39_PRODUT,QRYZ39REG->Z39_QUANT,QRYZ39REG->Z39_IDENT}
				
				While(j<=len(aRegZ39))		
				
					//U_fCadaZ40(aRegistros[i][2],cIptEndere,aRegistros[i][4],"VED412") //Retorno: 1 - OP, 2 - Produto,3 - Desc. Produto, 4 - Quantidade recolhida
					U_fCadaZ40(aRegZ39[j][2],aItemGrade[i][4],aRegZ39[j][3],"VED412",aRegZ39[j][4]) //Retorno: 1 - OP, 2 - Produto,3 - Desc. Produto, 4 - Quantidade recolhida
					j+=1
				EndDo
				j:=1

			ElseIf( (AllTrim(fLocFisSB1(aRegistros[i][2]))==AllTrim(aItemGrade[i][4])) .or. ((AllTrim(fLocFisSB1(aRegistros[i][2]))<>AllTrim(aItemGrade[i][4])).and.(Empty(aItemGrade[i][4]).or.aItemGrade[i][4]=='')) )
				
				aRegZ39:={}
				aRegZ39:=fRetRegOP(aRegistros[i][1],'2')	//{QRYZ39REG->Z39_OP,QRYZ39REG->Z39_PRODUT,QRYZ39REG->Z39_QUANT,QRYZ39REG->Z39_IDENT}
				cLocPad:=AllTrim(fLocFisSB1(aRegistros[i][2]))
				
				While(j<=len(aRegZ39))		
				
					//U_fCadaZ40(aRegistros[i][2],cLocPad,aRegistros[i][4],"VED412") //Retorno: 1 - OP, 2 - Produto,3 - Desc. Produto, 4 - Quantidade recolhida
					U_fCadaZ40(aRegZ39[j][2],cLocPad,aRegZ39[j][3],"VED412",aRegZ39[j][4]) //Retorno: 1 - OP, 2 - Produto,3 - Desc. Produto, 4 - Quantidade recolhida
					j+=1
				EndDo
				j:=1

			EndIf
			
			i+=1
		EndDo
		Close(oDlgEndPro)
	
	/*Else
		Aviso("Movimenta็ใo produ็ใo p/ almoxarifado","Por favor, preencha o campo de endere็o",{"Ok"})
		oIptEndere:SetFocus()
	EndIf*/
				
Return 

Static Function fLocFisSB1(cProduto)

	Local cQuery:=""
	Local cRetorno:=""

	cquery+= "	SELECT "
	cquery+= "		B1_LOCFIS "
	cquery+= "	FROM "
	cquery+= "		SB1010 "
	cquery+= "	WHERE "
	cquery+= "		D_E_L_E_T_<>'*' "
	cquery+= "		AND "
	cquery+= "		B1_FILIAL='"+xFilial("SB1")+"' "
	cquery+= "		AND "
	cquery+= "		B1_COD='"+cProduto+"' "

	If Select("QRYSB1") <> 0
		QRYSB1->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSB1"

	If(QRYSB1->(!Eof()))
		cRetorno:=QRYSB1->B1_LOCFIS
	EndIf

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED412    บAutor  Willian Wamser    บ Data ณ  03/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que consulta a quantidade dos apontamentos da OP.	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConsQtde(cOp,cLocFab)

	Local cQuery:=""
	Local nRetorno:=0

	cQuery+=" SELECT "
	cQuery+=" 	SUM(Z39_QUANT) Z39_QUANT "
	cQuery+=" FROM "
	cQuery+=" 	Z39010 "
	cQuery+=" WHERE "
	cQuery+=" 	Z39_FILIAL='"+xFilial("Z39")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	Z39_PENDEN='1' "
	cQuery+=" 	AND "
	cQuery+=" 	Z39_LOCFAB='"+cLocFab+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z39_OP='"+cOp+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z39_ESTORN='N' "
	cQuery+=" GROUP BY  "
	cQuery+=" 	Z39_OP "

	If Select("QRYZ392") <> 0
		QRYZ392->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ392"

	If(QRYZ392->(!Eof()))
		nRetorno:=QRYZ392->Z39_QUANT
		QRYZ392->(Dbskip())
	EndIf

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED412    บAutor  Willian Wamser    บ Data ณ  03/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que faz a transferencia entre os locais da fabrica. บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTransf()

	Local cOp:=""
	Local nQuant:=0
	//Local cIdent:=""
	Local cUsuario:=""

	Local aRegistros:={}
	Local aRegZ39:={}
	Local i:=1
	Local j:=1

	aRegistros:=fRegMarc()

	If(Len(aRegistros)>0)
		
		cUsuario:=UsrRetName(RetCodUsr())
		
		While(i<=Len(aRegistros))
			
			cOp:=aRegistros[i][1]
			nQuant:=aRegistros[i][4]
			//cIdent:=aRegistros[i][5]

			//Local Fabrica
			/*1-Embalagem.
			2-Descarrego.
			3-Almoxarifado.*/
			aRegZ39:={}
			aRegZ39:=fRetRegOP(cOp,'1') //{QRYZ39REG->Z39_OP,QRYZ39REG->Z39_PRODUT,QRYZ39REG->Z39_QUANT,QRYZ39REG->Z39_IDENT}
		
			While(j<=len(aRegZ39))
				fUpdateZ39("1",aRegZ39[j][1])
				U_fCadaZ39(cOp,"1",aRegZ39[j][3],"S",cUsuario,"2",aRegZ39[j][3],aRegZ39[j][4])
				U_fCadaZ39(cOp,"2",aRegZ39[j][3],"E",cUsuario,"1",aRegZ39[j][3],aRegZ39[j][4])
				j+=1
			EndDo
			j:=1
			i+=1
		EndDo
		Aviso("Movimenta็ใo produ็ใo p/ almoxarifado","Movimenta็ใo realizada!",{"Ok"})
		fgetDadZ39(0,cFilLocFab)//ATUALIZA GRADE

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED412    บAutor  Willian Wamser    บ Data ณ  10/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obt้m os registros da Z39 e retorna os registros.    	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetRegOP(cOp,cLocFab)

	Local cquery:=""
	Local aRetorno:={}

	cquery+=" SELECT "
	cquery+=" 	Z39_OP, "
	cquery+=" 	Z39_PRODUT, "
	cquery+=" 	Z39_QUANT, "
	cquery+=" 	Z39_IDENT "
	cquery+=" FROM "
	cquery+=" 	Z39010 "
	cquery+=" WHERE "
	cquery+=" 	D_E_L_E_T_<>'*' "
	cquery+=" 	AND "
	cquery+=" 	Z39_FILIAL='"+xFilial("Z39")+"' "
	cquery+=" 	AND "
	cquery+=" 	Z39_OP='"+cOp+"' "
	cquery+=" 	AND "
	cquery+=" 	Z39_LOCFAB='"+cLocFab+"' "
	cquery+=" 	AND "
	cquery+=" 	Z39_PENDEN='1' "
	cquery+=" 	AND "
	cquery+=" 	Z39_MOVIME='E' "
	cquery+=" 	AND "
	cquery+=" 	Z39_ESTORN='N' "

	If Select("QRYZ39REG") <> 0
		QRYZ39REG->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ39REG"

	While QRYZ39REG->(!Eof())

		aadd(aRetorno,{QRYZ39REG->Z39_OP,QRYZ39REG->Z39_PRODUT,QRYZ39REG->Z39_QUANT,QRYZ39REG->Z39_IDENT})

		QRYZ39REG->(Dbskip())
	EndDo

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED412    บAutor  Willian Wamser    บ Data ณ  03/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que atualiza os dados da tabela Z39.			  	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fUpdateZ39(cLocFab,cOp)

	Local cUpdate:=""
	Local nStatusDel:=0

	cUpdate+=" UPDATE "
	cUpdate+="  Z39010 "
	cUpdate+=" SET "
	cUpdate+=" 	Z39_PENDEN='2' "
	cUpdate+=" WHERE "
	cUpdate+="  D_E_L_E_T_<>'*' "
	cUpdate+="  AND "
	cUpdate+="  Z39_FILIAL='"+xFilial("Z39")+"' "
	cUpdate+="  AND "
	cUpdate+="  Z39_PENDEN='1' "
	cUpdate+="  AND "
	cUpdate+="  Z39_LOCFAB='"+cLocFab+"' "
	cUpdate+="  AND "
	cUpdate+="  Z39_OP='"+cOp+"' "
	cUpdate+="  AND "
	cUpdate+="  Z39_MOVIME='E' "
	cUpdate+=" 	AND "
	cUpdate+=" 	Z39_ESTORN='N' "

	nStatusDel := TCSqlExec(cUpdate)

	if (nStatusDel < 0)
		conout("VED412: TCSQLError() " + TCSQLError())
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED412    บAutor  Willian Wamser    บ Data ณ  03/05/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evento do componente oBotAtuali.			  	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnAtuali()

	fgetDadZ39(0,cFilLocFab)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED412    บAutor  ณWillian Wamser    บ Data ณ  03/05/21     บฑฑ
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

	Local nPosPed :=gdFieldPos("Z39_OP" , oMark:aHeader)

	Local aOpc 		:= {"2 - OP"}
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
ฑฑบPrograma  ณVED412     บAutor  Willian Wamser    บ Data ณ  03/05/21  	  บฑฑ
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

	DbSelectArea("SX3")
	//SX3->(DbSetOrder(1))
	SX3->(DbSetOrder(2))

	Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","","","","",""})

	SX3->(dbSeek("Z39_OP"))
	Aadd(aHdr,{"OP" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	/*SX3->(dbSeek("Z39_QUANT"))
	Aadd(aHdr,{"Quantidade" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})*/

	Aadd(aHdr, {"Qtde. Recolhida","QTDEREC","@E 99,999,999.999999",15,6,"",.F.,"N","","","","","",""})
	
	SX3->(dbSeek("B1_COD"))
	Aadd(aHdr,{"Produto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	SX3->(dbSeek("B1_DESC"))
	Aadd(aHdr,{"Desc. Produto" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	/*SX3->(dbSeek("Z39_IDENT"))
	Aadd(aHdr,{"Identificador" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})*/
	
	//Aadd(aHdr,{"Registro","Z37_RECNO", "" , 10 , 0,"",.F.,"","","","" ,"","","",""})

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED412      บAutor  Willian Wamser    บ Data ณ  03/05/21     บฑฑ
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

	Local nPosQtdRec:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "QTDEREC"})
	Local nPosFLAG:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "OK"})

	If(Len(oMark:aCols)>0)

		If(oMark:oBrowse:nColPos=nPosQtdRec)
			oMark:EditCell(nPosQtdRec)
		Else

			If oMark:aCols[oMark:nAt][nPosFLAG] == "LBNO"
				oMark:aCols[oMark:nAt][nPosFLAG]:= "LBOK" // MARCADO
			Else
				oMark:aCols[oMark:nAt][nPosFLAG]:= "LBNO"
			EndIf

		EndIf

	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED412      บAutor  Willian Wamser    บ Data ณ  03/05/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alterar os dados na Z15010 para     บฑฑ
ฑฑบDesc.     ณ o componente oMark.									      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadZ39(nOpcao,cLocFab)

	Local cQuery:=""
	Local aItens:={}

	cQuery+=" SELECT "
	cQuery+=" 	Z39.Z39_OP, "
	cQuery+=" 	SUM(Z39.Z39_QUANT) Z39_QUANT, "
	cQuery+=" 	C2.C2_PRODUTO, "
	cQuery+=" 	B1.B1_DESC "
	//cQuery+=" 	Z39.Z39_IDENT "
	cQuery+=" FROM "
	cQuery+=" 	Z39010 Z39"
	cQuery+="		INNER JOIN SC2010 C2 ON "
	cQuery+="			C2.C2_NUM+C2.C2_ITEM+C2.C2_SEQUEN=Z39.Z39_OP AND C2.C2_FILIAL='"+xFilial("SC2")+"' AND C2.D_E_L_E_T_<>'*' "
	cQuery+="		INNER JOIN SB1010 B1 ON "
	cQuery+="			B1.B1_COD=C2.C2_PRODUTO AND B1.B1_FILIAL='"+xFilial("SB1")+"' AND B1.D_E_L_E_T_<>'*' "
	cQuery+=" WHERE "
	cQuery+=" 	Z39.Z39_FILIAL='"+xFilial("Z39")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z39.D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	Z39.Z39_LOCFAB='"+cLocFab+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z39.Z39_PENDEN='1' "
	cQuery+=" 	AND "
	cQuery+=" 	Z39.Z39_MOVIME='E' "
	cQuery+=" 	AND "
	cQuery+=" 	Z39.Z39_ESTORN='N' "
	cQuery+=" GROUP BY "
	cQuery+=" 	Z39.Z39_OP, "
	cQuery+=" 	C2.C2_PRODUTO, "
	cQuery+=" 	B1.B1_DESC "
	//cQuery+=" 	Z39_IDENT "

	If Select("QRYZ39") <> 0
		QRYZ39->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ39"

	While QRYZ39->(!Eof())

		aadd(aItens,{"LBNO",QRYZ39->Z39_OP,0,QRYZ39->C2_PRODUTO,QRYZ39->B1_DESC,/*QRYZ39->Z39_IDENT,*/.F.})

		QRYZ39->(Dbskip())
	End

	If nOpcao<>1   /// Refresh da tela

		oMark:aCols:=aItens
		oMark:oBrowse:Refresh()

	Endif

Return aItens

Static function fAjusSX1(cPerg)
	*******************************
	Local aArea := GetArea()

	/*1-Embalagem.
	2-Descarrego.
	3-Almoxarifado.*/

    U_xPutSx1(cPerg,"01","Local fabrica: ","","","mv_ch1","N",1,0,1,"C","","","","","mv_par01","Embalagem","","","","Descarrego","","",""/*"Almoxarifado"*/,"","","","","","","","",{"Sim"},{"Nao"})

    RestArea(aArea)

Return
