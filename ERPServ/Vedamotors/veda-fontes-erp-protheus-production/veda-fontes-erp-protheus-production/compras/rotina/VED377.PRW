#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

Static Function fAjusteSx1(cPerg)
	**********************************

	U_XPutSx1(cPerg,"05","Invoice"	 	,"","","mv_ch5","C",10,0,1,"G","","Z29","","","mv_par05","","","","","","","","","","","","","","","","",{"Invoice"},{""},{""})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED377      บAutor  Willian Wamser    บ Data ณ  30/11/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para apontamento dos projetos                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED377()
	********************
	Local aCols:={}
	Local aColsItem:={}
	Local aHeader:= {}
	Local aHdrItem:={}
	Local cPerg	:= 'VED377'

	Private cIptTPsBru:=0
	Private cIptTPsLiq:=0
	Private cIptTPsPal:=0
	Private oDlg
	Private oMark
	Private oMarkCaixa
	Private cCodRecUsu:=""
	Private lEtpAberta:=.T. //variavel de controle para saber se o usuแrio usou a consulta de processos abertos ou a de projeto.
	Private lReadOnly:=.F.
	Private cCodProd:=""

	fAjusteSx1(cPerg)

	If(Pergunte(cPerg,.T.))

		oDlg := MsDialog():New(1,1,400,600,OemToAnsi("Transfer๊ncia entre Pallets"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
		oDlg:lMaximized := .T.
		oDlg:lEscClose  := .F.

		//Pain้is
		oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
		oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT

		oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1000,200,,)
		oPnlCab:Align := CONTROL_ALIGN_TOP

		oPnlCabBt := TPanel():New(nil,nil,,oPnlCab,,.T.,.F.,,,50,25,,)
		oPnlCabBt:Align:= CONTROL_ALIGN_BOTTOM

		oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1,1,,)
		oPnlRodape:Align := CONTROL_ALIGN_ALLCLIENT

		oPnlRdPeBt := TPanel():New(nil,nil,,oPnlRodape,,.T.,.F.,,,50,18,,)
		oPnlRdPeBt:Align:= CONTROL_ALIGN_BOTTOM

		//oPnlCab
		//Grade Projeto
		aHeader := fHeader(0)
		aCols:=fgetPallet(1)

		oMark :=MsNewGetDados():New(100,100,100,100,/*visualizacao*/,"AllwaysTrue","AllwaysTrue",,/*{'Z17_RECURS','Z17_ETAPA'}*/,,,,,,oPnlCab,aHeader,aCols)
		oMark:oBrowse:blDblClick := {|| fDbClkOMrk()}
		oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

		//oPnlCabBt

		oIptTPsBru:= TGet():New(001,002,bSetGet(cIptTPsBru),oPnlCabBt,70,14,"@E 9999999999.999999",,,,,,,.T.,,,{||.T.},,,/*OnChange*/,.T.,,,,,,,.T.,,,'Tot. Peso Bruto',1,,,,.T.)
		oIptTPsLiq:= TGet():New(001,074,bSetGet(cIptTPsLiq),oPnlCabBt,70,14,"@E 9999999999.999999",,,,,,,.T.,,,{||.T.},,,/*OnChange*/,.T.,,,,,,,.T.,,,'Tot. Peso Lํquido',1,,,,.T.)
		oIptTPsPal:= TGet():New(001,146,bSetGet(cIptTPsPal),oPnlCabBt,70,14,"@E 9999999999.999999",,,,,,,.T.,,,{||.T.},,,/*OnChange*/,.T.,,,,,,,.T.,,,'Tot. Peso Pallet',1,,,,.T.)
		fTotais()//ALIMENTA OS TOTAIS

		oBotPesPal:= TButton():New(008,218,"Peso/Alt. do Pallet",oPnlCabBt,{|| fbtnPesPal()},55,16,,,,.T.)
		oBotRelPac:= TButton():New(008,275,"Rel. Conf. packing list",oPnlCabBt,{|| fbtnRelPac()},55,16,,,,.T.)
		oBotRelPac:= TButton():New(008,332,"Et. Pallet",oPnlCabBt,{|| fbtnEtPall()},55,16,,,,.T.)

		//oPnlRodape
		//Grade Item
		aHdrItem := fHeader(1)

		oMarkCaixa :=MsNewGetDados():New(100,100,100,100,GD_UPDATE,"AllwaysTrue","AllwaysTrue",,{'Z06_PESOL'},,,,,,oPnlRodape,aHdrItem,aColsItem)
		oMarkCaixa:oBrowse:blDblClick := {|| fDbClkItem() }
		oMarkCaixa:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

		//oPnlRdPeBt
		oBotAtuali:= TButton():New(001,02,"Atualizar",oPnlRdPeBt,{|| MsgRun("Aguarde, atualizando registros da tela..",,{||fBtnAtuali()})},55,16,,,,.T.)
		oBotAltPal:= TButton():New(001,59,"Alt. Cx. p/ Pallet",oPnlRdPeBt,{|| MsgRun("Aguarde, obtendo os registros..",,{||fBtnAltPal()})},55,16,,,,.T.)
		oBotSalDad:= TButton():New(001,116,"Salvar Altera็ใo",oPnlRdPeBt,{|| MsgRun("Aguarde, Salvando os dados..",,{||fBtnSalDad()})},55,16,,,,.T.)

		Activate msDialog oDlg Centered //On Init fRefresh()

	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED377    บAutor  ณWillian Wamser    บ Data ณ  25/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณfun็ใo do evento onClick do componente fbtnEtPall.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnEtPall()
	
	Local nPosPalorg := aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z06_PALLET"})

	If(oMark:nAt>0)
		//Aviso("Aviso","Imprimir Etiqueta Pallet. Pallet: "+str(oMark:aCols[oMark:nAt][nPosPalorg]),{"Ok"})

		U_VED394(AllTrim(str(oMark:aCols[oMark:nAt][nPosPalorg])),MV_PAR01)

	Else
		Aviso("Transfer๊ncia entre Pallets","Por favor, selecione um Pallet para poder gerar a etiqueta.",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED377    บAutor  ณWillian Wamser    บ Data ณ  22/01/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณfun็ใo do evento onClick do componente oBotPesPal.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnSalDad()

	Local nPosPalorg := aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z06_PALLET"})
	//Local aCaixas:={}
	Local lSucesso:=.F.

	If(Len(oMark:aCols)>0)

		If(Aviso("Alt. Peso lํquido","Deseja realmente alterar o peso lํquido dos registros ?",{"Sim","Nao"})=1)
			lSucesso:=fAltPesLiq(oMark:aCols[oMark:nAt][nPosPalorg])
			If(lSucesso)
				Aviso("Alt. Peso lํquido","Opera็ใo realizada com sucesso!",{"Ok"})
			EndIf
			fBtnAtuali()
		Else
			Aviso("Alt. Peso lํquido","Opera็ใo abortada.",{"Ok"})
		EndIf

	Else
		Aviso("Alt. Peso lํquido","Por favor, selecione um Pallet para poder transferir. ",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED377    บAutor  ณWillian Wamser    บ Data ณ  25/01/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que altera o peso liquido dos registros na Z06.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAltPesLiq(nPallet,cPedido)

	Local cUpdate:=""
	Local nStatusDel:=0
	Local lRetorno:=.F.
	Local i:=1
	Local nPosPesLiq := aScan(oMarkCaixa:aHeader,{|x| AllTrim(x[2]) == "Z06_PESOL"})
	Local nPosCaixa := aScan(oMarkCaixa:aHeader,{|x| AllTrim(x[2]) == "Z06_CAIXA"})
	Local nPosPedido := aScan(oMarkCaixa:aHeader,{|x| AllTrim(x[2]) == "Z06_PEDIDO"})

	While(i<=Len(oMarkCaixa:aCols))

		if(oMarkCaixa:aCols[i][6]) //Editado
			cUpdate+="  UPDATE "
			cUpdate+="    "+RetSqlName("Z06")+" "
			cUpdate+="  SET "
			cUpdate+="   Z06_PESOL="+str(oMarkCaixa:aCols[i][nPosPesLiq])+" "
			cUpdate+="  WHERE "
			cUpdate+="   Z06_PALLET="+STR(nPallet)+" "
			cUpdate+="   AND "
			cUpdate+="   Z06_PEDIDO = "+oMarkCaixa:aCols[i][nPosPedido]+" "
			cUpdate+="   AND "
			cUpdate+="   Z06_CAIXA ="+(oMarkCaixa:aCols[i][nPosCaixa])+" "
			cUpdate+="   AND "
			cUpdate+="   Z06_FILIAL='"+xFilial("Z06")+"' "
			cUpdate+="   AND "
			cUpdate+="   D_E_L_E_T_<>'*' "

			nStatusDel := TCSqlExec(cUpdate)

			if (nStatusDel < 0)
				conout("TCSQLError() " + TCSQLError())
			Else
				lRetorno:=.T.
			endif
		EndIf
		i+=1
	EndDo

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED377    บAutor  ณWillian Wamser    บ Data ณ  10/12/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณfun็ใo do evento onClick do componente oBotPesPal.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnPesPal()

	Local nPosPalorg := aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z06_PALLET"})

	If(Len(oMark:aCols)>0)
		fTlAltPeso(oMark:aCols[oMark:nAt][nPosPalorg])
		fBtnAtuali()
	Else
		Aviso("Transf. entre Pallets","Por favor, selecione um Pallet para poder transferir. ",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED377    บAutor  ณWillian Wamser    บ Data ณ  19/02/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณfun็ใo do evento onClick do componente oBotPesPal.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnRelPac()

	//Local nPosPalorg := aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z06_PALLET"})

	/*If(Len(oMark:aCols)>0)
		mv_par01:=oMark:aCols[oMark:nAt][nPosPalorg]*/
		U_VED389()
	/*Else
		Aviso("Transf. entre Pallets","Por favor, selecione um Pallet para poder gerar o relat๓rio. ",{"Ok"})
	EndIf*/


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED377    บAutor  ณWillian Wamser    บ Data ณ  10/12/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณfun็ใo por criar a tela de ajuste de peso do pallet.  	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTlAltPeso(nPallet)

	Local aPeso:={}
	Local nPosPallet:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z06_PALLET"})

	Private oDlg
	Private nCombo:=0

	Private nPesoB:=0
	Private nPesoL:=0
	Private nPesoPal:=0

	Private nAltura:=0
	Private nLargura:=0
	Private nComprimen:=0

	aPeso:=fConsPeso(oMark:aCols[oMark:nAt][nPosPallet])

	oDlgPesPal := MsDialog():New(1,1,255/*altura */,600/*largura */,OemToAnsi("Ajuste do Pallet"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlgPesPal:lMaximized := .F.
	oDlgPesPal:lEscClose  := .F.

	//Pain้is
	oPnlTot := TPanel():New(nil,nil,,oDlgPesPal,,.T.,.F.,,,600/*Largura */,400/*Altura */,,)
	//oPnlTot:Align :=

	oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,380,,)
	oPnlCab:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,20,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	//Campos
	nPesoB:=aPeso[1]
	nPesoL:=aPeso[2]

	nAltura:=aPeso[3]
	nLargura:=aPeso[4]
	nComprimen:=aPeso[5]
	nPesoPal:=aPeso[6]

	oIptPesBru:= TGet():New(01,05,bSetGet(nPesoB),oPnlCab,70,14,"@E 9,999,999.99",,,,,,,.T.,,,{||.T.},,,/*OnChange*/,.T.,,,,,,,.T.,,,'Peso Bruto',1,,,,.T.)
	oIptPesLiq:= TGet():New(01,77,bSetGet(nPesoL),oPnlCab,70,14,"@E 9,999,999.99",,,,,,,.T.,,,{||.T.},,,/*OnChange*/,.T.,,,,,,,.T.,,,'Peso Lํquido',1,,,,.T.)
	oIptPesPal:= TGet():New(01,149,bSetGet(nPesoPal),oPnlCab,70,14,"@E 9,999,999.99",,,,,,,.T.,,,{||.T.},,,/*OnChange*/,.F.,,,,,,,.T.,,,'Peso Pallet',1,,,,.T.)

	oIptAltura:= TGet():New(30,05,bSetGet(nAltura),oPnlCab,70,14,"@E 9,999,999.99",,,,,,,.T.,,,{||.T.},,,/*OnChange*/,.F.,,,,,,,.T.,,,'Altura',1,,,,.T.)
	oIptLargur:= TGet():New(30,77,bSetGet(nLargura),oPnlCab,70,14,"@E 9,999,999.99",,,,,,,.T.,,,{||.T.},,,/*OnChange*/,.F.,,,,,,,.T.,,,'Largura',1,,,,.T.)
	oIptCompri:= TGet():New(30,149,bSetGet(nComprimen),oPnlCab,70,14,"@E 9,999,999.99",,,,,,,.T.,,,{||.T.},,,/*OnChange*/,.F.,,,,,,,.T.,,,'Comprimento',1,,,,.T.)

	//Bot๕es
	oBotGravar   := TButton():New(106,242,"&Gravar",oPnlCab,{|| fBtnGrvPes() },55,16,,,,.T.)

	Activate msDialog oDlgPesPal Centered

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED377    บAutor  ณWillian Wamser    บ Data ณ  10/12/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel por buscar peso lํquido/bruto do Pallet. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConsPeso(nPalletOrg,cPedido)

	Local cQuery:=""
	Local aRetorno:={}

	cQuery+="	SELECT Z06_PALLET, "
	cQuery+="		SUM(Z06_PESOB) Z06_PESOB, "
	cQuery+="		SUM(Z06_PESOL) Z06_PESOL, "
	cQuery+="		Z06_PESPAL, "
	cQuery+="		Z06_LARGUR, "
	cQuery+="		Z06_COMPRI, "
	cQuery+="		Z06_ALTURA "
	cQuery+="	FROM ( "
	cQuery+="			SELECT Z06_PALLET, "
	cQuery+="				Z06_CAIXA, "
	cQuery+="				Z06_PEDIDO, "
	cQuery+="				Z06_PESOB, "
	cQuery+="				Z06_PESOL, "
	cQuery+="				Z06_PESPAL, "
	cQuery+="				Z06_LARGUR, "
	cQuery+="				Z06_COMPRI, "
	cQuery+="				Z06_ALTURA "
	cQuery+="			FROM ( "
	cQuery+="					SELECT Z06_PEDIDO, "
	cQuery+="						Z06_PRODUT, "
	cQuery+="						Z06_PALLET, "
	cQuery+="						Z06_CAIXA, "
	cQuery+="						SUM(Z06_QTLIB) QTD_LIB, "
	cQuery+="						SC6.C6_UM, "
	cQuery+="						Z06_PESOB, "
	cQuery+="						Z06_PESOL, "
	cQuery+="						Z06_PESPAL, "
	cQuery+="						Z06_LARGUR, "
	cQuery+="						Z06_COMPRI, "
	cQuery+="						Z06_ALTURA "
	cQuery+="					FROM "+RetSqlName("Z06")+" Z06 "
	cQuery+="						INNER JOIN "+RetSqlName("SC6")+" SC6 ON SC6.C6_NUM = Z06.Z06_PEDIDO "
	cQuery+="						AND SC6.C6_PRODUTO = Z06.Z06_PRODUT "
	cQuery+="						AND SC6.C6_FILIAL = '"+xFilial("SC6")+"' "
	cQuery+="						INNER JOIN "+RetSqlName("SC5")+" SC5 ON SC5.C5_NUM = SC6.C6_NUM "
	cQuery+="						AND SC5.C5_FILIAL = '"+xFilial("SC5")+"' "
	cQuery+="					WHERE SC5.C5_INVOICE = '"+MV_PAR01+"' "
	cQuery+="						AND Z06_PALLET="+STR(nPalletOrg)+" "
	cQuery+="						AND Z06.Z06_FILIAL = '"+xFilial("Z06")+"' "
	cQuery+="						AND SC6.D_E_L_E_T_ <> '*' "
	cQuery+="						AND SC5.D_E_L_E_T_ <> '*' "
	cQuery+="						AND Z06.D_E_L_E_T_ <> '*' "
	cQuery+="						AND Z06.Z06_NF='' " 
	cQuery+="					GROUP BY Z06_PEDIDO, "
	cQuery+="						Z06_PRODUT, "
	cQuery+="						Z06_PALLET, "
	cQuery+="						Z06_CAIXA, "
	cQuery+="						SC6.C6_UM, "
	cQuery+="						Z06_PESOB, "
	cQuery+="						Z06_PESOL, "
	cQuery+="						Z06_PESPAL, "
	cQuery+="						Z06_LARGUR, "
	cQuery+="						Z06_COMPRI, "
	cQuery+="						Z06_ALTURA "
	cQuery+="				) AS TAB "
	cQuery+="			GROUP BY Z06_PALLET, "
	cQuery+="				Z06_CAIXA, "
	cQuery+="				Z06_PEDIDO, "
	cQuery+="				Z06_PESOB, "
	cQuery+="				Z06_PESOL, "
	cQuery+="				Z06_PESPAL, "
	cQuery+="				Z06_LARGUR, "
	cQuery+="				Z06_COMPRI, "
	cQuery+="				Z06_ALTURA "
	cQuery+="		) AS TAB2 "
	cQuery+="	GROUP BY Z06_PALLET, "
	cQuery+="		Z06_PESPAL, "
	cQuery+="		Z06_LARGUR, "
	cQuery+="		Z06_COMPRI, "
	cQuery+="		Z06_ALTURA "

	If Select("QRYPESO") <> 0
		QRYPESO->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QRYPESO",.T.,.F.)

	While QRYPESO->(!Eof())

		AAdd(aRetorno,QRYPESO->Z06_PESOB)
		AAdd(aRetorno,QRYPESO->Z06_PESOL)

		AAdd(aRetorno,QRYPESO->Z06_ALTURA)
		AAdd(aRetorno,QRYPESO->Z06_LARGUR)
		AAdd(aRetorno,QRYPESO->Z06_COMPRI)

		AAdd(aRetorno,QRYPESO->Z06_PESPAL)

		QRYPESO->(DBSkip())

	EndDo

Return aRetorno
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED377    บAutor  ณWillian Wamser    บ Data ณ  10/12/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo referente ao componente oBotGravar.			 	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnGrvPes()

	Local nPosPallet:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z06_PALLET"})

	If(nPesoPal<=0)
		Aviso("Ajuste do Pallet","Por favor, preencha o campo peso pallet com um valor acima de 0.",{"Ok"})
		oIptPesPal:SetFocus()
	ElseIf(nAltura<=0)
		Aviso("Ajuste do Pallet","Por favor, preencha o campo altura com um valor acima de 0.",{"Ok"})
		oIptAltura:SetFocus()
	ElseIf(nLargura<=0)
		Aviso("Ajuste do Pallet","Por favor, preencha o campo largura com um valor acima de 0.",{"Ok"})
		oIptLargur:SetFocus()
	ElseIf(nComprimen<=0)
		Aviso("Ajuste do Pallet","Por favor, preencha o campo comprimento com um valor acima de 0.",{"Ok"})
		oIptCompri:SetFocus()
	Else
		If(fSvPesoZ06(oMark:aCols[oMark:nAt][nPosPallet],nAltura,nLargura,nComprimen,nPesoPal))
			Aviso("Ajuste do Pallet","Altera็๕es realizadas.",{"Ok"})
			Close(oDlgPesPal)
		endIf
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED377    บAutor  ณWillian Wamser    บ Data ณ  10/12/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que obtem os pallets para alimentar o componente 	  บฑฑ
ฑฑบDesc.     ณoCbxPallet.											 	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fSvPesoZ06(nPalletOrg,nAltura,nLargura,nComprimen,nPesoPal)

	Local cUpdate:=""
	Local nStatusDel:=0
	Local lRetorno:=.F.
	Local cQuerySC5:=""
	Local cPedidos:=""

	cQuerySC5+=" SELECT "
	cQuerySC5+="  C5_NUM "
	cQuerySC5+=" FROM "
	cQuerySC5+="  "+RetSqlName("SC5")+" "
	cQuerySC5+=" WHERE "
	cQuerySC5+="  C5_INVOICE='"+MV_PAR01+"' "
	cQuerySC5+="  AND "
	cQuerySC5+="  D_E_L_E_T_<>'*' "
	cQuerySC5+="  AND "
	cQuerySC5+="  C5_FILIAL='"+xFilial("SC5")+"' "

	If Select("QRYSC5") <> 0
		QRYSC5->(dbCloseArea())
	End

	cQuerySC5 := ChangeQuery(cQuerySC5)
	TCQUERY cQuerySC5 NEW ALIAS "QRYSC5"
	While QRYSC5->(!Eof())

		cPedidos+="'"+QRYSC5->C5_NUM+"',"

		QRYSC5->(Dbskip())
	EndDo

	cPedidos:=SUBSTR(cPedidos,1,Len(cPedidos)-1)

	cUpdate+="  UPDATE "
	cUpdate+="    "+RetSqlName("Z06")+" "
	cUpdate+="  SET "
	cUpdate+="   Z06_PESPAL="+STR(nPesoPal)+", "
	cUpdate+="   Z06_ALTURA="+STR(nAltura)+", "
	cUpdate+="   Z06_LARGUR="+STR(nLargura)+", "
	cUpdate+="   Z06_COMPRI="+STR(nComprimen)+" "
	cUpdate+="  WHERE "
	cUpdate+="   Z06_PALLET="+STR(nPalletOrg)+" "
	cUpdate+="   AND "
	cUpdate+="   Z06_PEDIDO IN ("+cPedidos+") "
	cUpdate+="   AND "
	cUpdate+="   Z06_FILIAL='"+xFilial("Z06")+"' "
	cUpdate+="   AND "
	cUpdate+="   D_E_L_E_T_<>'*' "

	nStatusDel := TCSqlExec(cUpdate)

	if (nStatusDel < 0)
		conout("TCSQLError() " + TCSQLError())
	Else
		lRetorno:=.T.
	endif

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED377    บAutor  ณWillian Wamser    บ Data ณ  01/12/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณfun็ใo do evento onClick do componente oBotAltPal.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnAltPal()

	Local nPosPalorg := aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z06_PALLET"})
	Local aCaixas:={}

	If(Len(oMark:aCols)>0)
		If(fExistMark())

			aCaixas:=fCaixaMarc()
			fTlAltPall(oMark:aCols[oMark:nAt][nPosPalorg],aCaixas)
			fBtnAtuali()

		Else
			Aviso("Transf. entre Pallets","Por favor, selecione pelo menos uma caixa para poder transferir para outro Pallet. ",{"Ok"})
		EndIf
	Else
		Aviso("Transf. entre Pallets","Por favor, selecione um Pallet para poder transferir. ",{"Ok"})
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED377    บAutor  Willian Wamser    บ Data ณ  01/12/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se tem algum registro marcado 	                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fExistMark()

	Local nPosFLAG	:= aScan(oMarkCaixa:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local i:=1
	Local lAchou:=.F.

	While(i<=Len(oMarkCaixa:aCols) .and. lAchou=.F.)

		If((oMarkCaixa:aCols[i][nPosFLAG] == "LBOK"))
			lAchou:=.T.
		EndIf
		i+=1

	EndDo

Return lAchou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED377    บAutor  ณWillian Wamser    บ Data ณ  01/12/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณfun็ใo por criar a tela de Transf. entre Pallets.		  	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTlAltPall(nPallet,aCaixas)

	Local aItPallet:={}
	Private oDlg
	Private cMemObs:=""
	Private lCkxCoord:=.F.
	Private nCombo:=0

	oDlgAltPal := MsDialog():New(1,1,255/*altura */,600/*largura */,OemToAnsi("Escolha de Pallet"),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	oDlgAltPal:lMaximized := .F.
	oDlgAltPal:lEscClose  := .F.

	//Pain้is
	oPnlTot := TPanel():New(nil,nil,,oDlgAltPal,,.T.,.F.,,,600/*Largura */,400/*Altura */,,)
	//oPnlTot:Align :=

	oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,380,,)
	oPnlCab:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,20,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

	//Campos
	aItPallet:=fobtPallet(nPallet)
	oCbxPallet := TComboBox():New(01,05,bSetGet(nCombo), aItPallet,293,20,oPnlCab,,/*OnChange*/,,,,.T.,,,,,,,,,,"Pallet de destino",1)
	oCbxPallet:lEditable:=.F. //Combobox como nใo editavel
	oCbxPallet:Refresh()

	//Bot๕es
	oBotGravar   := TButton():New(106,242,"&Gravar",oPnlCab,{|| fBtnGravar() },55,16,,,,.T.)

	Activate msDialog oDlgAltPal Centered

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED334    บAutor  ณWillian Wamser    บ Data ณ  01/12/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que obtem os pallets para alimentar o componente 	  บฑฑ
ฑฑบDesc.     ณoCbxPallet.											 	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnGravar()

	Local nPosPallet:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z06_PALLET"})

	If (oCbxPallet:Nat>0)
		If(Aviso("Escolha de Pallet","Deseja realmente movimentar os registros selecionados para outro pallet?",{"Sim","Nao"})=1)
			fMovCaixa(oMark:aCols[oMark:nAt][nPosPallet],fCaixaMarc(),oCbxPallet:aItems[oCbxPallet:Nat])
		Else
			Aviso("Escolha de Pallet","Opera็ใo abortada.",{"Ok"})
		EndIf
	Else
		Aviso("Escolha de Pallet","Por favor, preencha o campo Pallet de destino.",{"Ok"})
		oCbxPallet:SetFocus()
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED377    บAutor  ณWillian Wamser    บ Data ณ  01/12/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que obtem os pallets para alimentar o componente 	  บฑฑ
ฑฑบDesc.     ณoCbxPallet.											 	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMovCaixa(nPalletOrg,aCaixas,cPalletDst)

	Local cUpdate:=""
	Local nStatusDel:=0
	Local i:=1
	Local aDadPalDes:={}

	aDadPalDes:=fgetDadPal(cPalletDst)

	While(i<=Len(aCaixas))

		cUpdate+=" UPDATE "
		cUpdate+=" 	"+RetSqlName("Z06")+" "
		cUpdate+=" SET "
		cUpdate+=" 	Z06_PALLET = "+cPalletDst+", "
		cUpdate+="  Z06_PESPAL = "+str(aDadPalDes[1][2])+", "
		cUpdate+="  Z06_ALTURA = "+str(aDadPalDes[1][3])+", "
		cUpdate+="  Z06_LARGUR = "+str(aDadPalDes[1][4])+", "
		cUpdate+="  Z06_COMPRI = "+str(aDadPalDes[1][5])+" "
		cUpdate+=" WHERE "
		cUpdate+="  Z06_PALLET = "+cValToChar(nPalletOrg)+" "
		cUpdate+="  AND "
		cUpdate+="  Z06_FILIAL='"+xFilial("Z06")+"' "
		cUpdate+="  AND "
		cUpdate+="  D_E_L_E_T_<>'*' "
		cUpdate+="  AND "
		cUpdate+="  Z06_CAIXA = "+Alltrim(aCaixas[i][1])+" "
		cUpdate+="  AND "
		cUpdate+="  Z06_PEDIDO = '"+aCaixas[i][2]+"' "

		nStatusDel := TCSqlExec(cUpdate)

		if (nStatusDel < 0)
			conout("TCSQLError() " + TCSQLError())
		Else
			fPalletSZL(nPalletOrg,aCaixas[i][1],cPalletDst,aCaixas[i][2])
		endif

		i+=1
		cUpdate:=""

	EndDo

	Aviso("Escolha de Pallet","Caixas movimentadas para o Pallet selecionado.",{"Ok"})
	Close(oDlgAltPal)
	fBtnAtuali()

Return

Static Function fgetDadPal(cPalletDst)

	Local cQuery:=""
	Local aItens:={}

	cQuery+=" SELECT "
	cQuery+="     Z06.Z06_PALLET, "
	cQuery+="     Z06.Z06_PESPAL, "
	cQuery+="     Z06.Z06_ALTURA, "
	cQuery+="     Z06.Z06_LARGUR, "
	cQuery+="     Z06.Z06_COMPRI "
	cQuery+=" FROM "
	cQuery+="     "+RetSqlName("Z06")+" Z06 "
	cQuery+="         INNER JOIN "+RetSqlName("SC5")+" C5 ON  "
	cQuery+="             C5.C5_NUM = Z06.Z06_PEDIDO AND C5_FILIAL = '"+xFilial("SC5")+"' AND Z06.D_E_L_E_T_<>'*' "
	cQuery+=" WHERE "
	cQuery+="     C5.D_E_L_E_T_<>'*' "
	cQuery+="     AND "
	cQuery+="     C5.C5_INVOICE = '"+mv_par01+"' "
	cQuery+="     AND "
	cQuery+="     Z06.Z06_PALLET="+cPalletDst+" "
	cQuery+="	  AND Z06.Z06_NF='' " 
	cQuery+=" GROUP BY  "
	cQuery+="     Z06.Z06_PALLET, "
	cQuery+="     Z06.Z06_PESPAL, "
	cQuery+="     Z06.Z06_ALTURA, "
	cQuery+="     Z06.Z06_LARGUR, "
	cQuery+="     Z06.Z06_COMPRI "

	If Select("QRYZ063") <> 0
		QRYZ063->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ063"

	While QRYZ063->(!Eof())

		aadd(aItens,{QRYZ063->Z06_PALLET,QRYZ063->Z06_PESPAL,QRYZ063->Z06_ALTURA,QRYZ063->Z06_LARGUR,QRYZ063->Z06_COMPRI,.F.})

		QRYZ063->(Dbskip())

	EndDo

Return aItens


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEDX121   บAutor  Willian Wamser	     บ Data ณ  02/12/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSalva pallet na szl.                                  	  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fPalletSZL(nPalletOrg,cCaixa,cPalletDst,cPedido)

	Local cQuery:=""
	Local nStatusDel:=0

	cQuery+=" UPDATE "
	cQuery+=" 	SZL010 "
	cQuery+=" SET "
	cQuery+=" 	ZL_PALLET="+cPalletDst+" "
	cQuery+=" WHERE "
	cQuery+=" 	ZL_FILIAL='"+xFilial("SZL")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	ZL_PALLET="+cValToChar(nPalletOrg)+" "
	cQuery+=" 	AND "
	cQuery+=" 	ZL_CAIXA = "+AllTrim(cCaixa)+" "
	cQuery+=" 	AND "
	cQuery+=" 	ZL_PEDIDO = '"+cPedido+"' "
	/*cQuery+=" 	AND "
	cQuery+=" 	D_E_L_E_T_<>'*' "*/

	nStatusDel := TCSqlExec(cQuery)

	if (nStatusDel < 0)
		conout("TCSQLError(): " + TCSQLError())
	endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED334    บAutor  ณWillian Wamser    บ Data ณ  01/12/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que obtem os pallets para alimentar o componente 	  บฑฑ
ฑฑบDesc.     ณoCbxPallet.											 	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fobtPallet(nPallet)

	Local cQuery:=""
	Local aRetorno:={}

	cQuery+=" SELECT "
	cQuery+="   Z06.Z06_PALLET "
	cQuery+=" FROM "+RetSqlName("Z06")+" Z06 "
	cQuery+="   INNER JOIN "+RetSqlName("SC5")+" C5 ON C5.C5_NUM = Z06.Z06_PEDIDO "
	cQuery+="   	AND C5_FILIAL = '"+xFilial("SC5")+"' "
	cQuery+="   	AND Z06.D_E_L_E_T_ <> '*' "
	cQuery+=" WHERE C5.D_E_L_E_T_ <> '*' "
	cQuery+="   AND C5.C5_INVOICE = '"+mv_par01+"' "
	cQuery+="   AND Z06.Z06_PALLET <> "+STR(nPallet)+" "
	cQuery+="   AND Z06.Z06_FILIAL = '"+xFilial("Z06")+"' "
	cQuery+="	AND Z06.Z06_NF='' " 
	cQuery+=" GROUP BY  "
	cQuery+="   Z06.Z06_PALLET "

	If Select("QRYPALLET") <> 0
		QRYPALLET->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QRYPALLET",.T.,.F.)

	While QRYPALLET->(!Eof())

		AAdd(aRetorno,cValToChar(QRYPALLET->Z06_PALLET))
		QRYPALLET->(DBSkip())

	EndDo

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED377    บAutor  Willian Wamser    บ Data ณ  02/06/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do evento do componente oBotAtuali.			  	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnAtuali()

	Local aItens:={}
	Local nPosPallet:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z06_PALLET"})

	fgetPallet(0)//atualiza grade de PALLET

	fTotais()

	If(oMark:nAt>0)

		fgetCaixa(oMark:aCols[oMark:nAt][nPosPallet],0)

	Else

		AAdd(aItens,{"LBNO",,,,,.F.,.F.})

		oMarkCaixa:aCols:=aItens
		oMarkCaixa:oBrowse:Refresh()

	EndIf


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED377   บAutor  Willian Wamser	     บ Data ณ  25/01/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel por carregar os totais nos componentes.  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fTotais()

	Local cQuery:=""

	cQuery+="	SELECT "
	cQuery+="		SUM(Z06_PESOB) Z06_PESOB, "
	cQuery+="		SUM(Z06_PESOL) Z06_PESOL, "
	cQuery+="		SUM(Z06_PESPAL) Z06_PESPAL "
	cQuery+="	FROM( "
	cQuery+="		SELECT Z06_PALLET, "
	cQuery+="			SUM(Z06_PESOB) Z06_PESOB, "
	cQuery+="			SUM(Z06_PESOL) Z06_PESOL, "
	cQuery+="			Z06_PESPAL "
	cQuery+="		FROM ( "
	cQuery+="				SELECT Z06_PALLET, "
	cQuery+="					Z06_CAIXA, "
	cQuery+="					Z06_PEDIDO, "
	cQuery+="					Z06_PESOB, "
	cQuery+="					Z06_PESOL, "
	cQuery+="					Z06_PESPAL "
	cQuery+="				FROM ( "
	cQuery+="						SELECT Z06_PEDIDO, "
	cQuery+="							Z06_PRODUT, "
	cQuery+="							Z06_PALLET, "
	cQuery+="							Z06_CAIXA, "
	cQuery+="							SUM(Z06_QTLIB) QTD_LIB, "
	cQuery+="							SC6.C6_UM, "
	cQuery+="							Z06_PESOB, "
	cQuery+="							Z06_PESOL, "
	cQuery+="							Z06_PESPAL "
	cQuery+="						FROM "+RetSqlName("Z06")+" Z06 "
	cQuery+="							INNER JOIN "+RetSqlName("SC6")+" SC6 ON SC6.C6_NUM = Z06.Z06_PEDIDO "
	cQuery+="							AND SC6.C6_PRODUTO = Z06.Z06_PRODUT "
	cQuery+="							AND SC6.C6_FILIAL = '"+xFilial("SC6")+"' "
	cQuery+="							INNER JOIN "+RetSqlName("SC5")+" SC5 ON SC5.C5_NUM = SC6.C6_NUM "
	cQuery+="							AND SC5.C5_FILIAL = '"+xFilial("SC5")+"' "
	cQuery+="						WHERE SC5.C5_INVOICE = '"+MV_PAR01+"' "
	cQuery+="							AND Z06.Z06_FILIAL = '"+xFilial("Z06")+"' "
	cQuery+="							AND SC6.D_E_L_E_T_ <> '*' "
	cQuery+="							AND SC5.D_E_L_E_T_ <> '*' "
	cQuery+="							AND Z06.D_E_L_E_T_ <> '*' "
	cQuery+="							AND Z06.Z06_NF='' " 
	cQuery+="						GROUP BY Z06_PEDIDO, "
	cQuery+="							Z06_PRODUT, "
	cQuery+="							Z06_PALLET, "
	cQuery+="							Z06_CAIXA, "
	cQuery+="							SC6.C6_UM, "
	cQuery+="							Z06_PESOB, "
	cQuery+="							Z06_PESOL, "
	cQuery+="							Z06_PESPAL "
	cQuery+="					) AS TAB "
	cQuery+="				GROUP BY Z06_PALLET, "
	cQuery+="					Z06_CAIXA, "
	cQuery+="					Z06_PEDIDO, "
	cQuery+="					Z06_PESOB, "
	cQuery+="					Z06_PESOL, "
	cQuery+="					Z06_PESPAL "
	cQuery+="			) AS TAB2 "
	cQuery+="		GROUP BY Z06_PALLET, "
	cQuery+="			Z06_PESPAL "
	cQuery+=" ) AS TAB3 "

	If Select("QRYTOT") <> 0
		QRYTOT->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QRYTOT",.T.,.F.)

	If QRYTOT->(!Eof())

		cIptTPsBru:=QRYTOT->Z06_PESOB
		cIptTPsLiq:=QRYTOT->Z06_PESOL
		cIptTPsPal:=QRYTOT->Z06_PESPAL

	EndIf


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED377    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna Etapas selecionadas na grade oMarkCaixa			  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCaixaMarc()

	Local i:=1
	Local aRetorno:={}
	Local nPosFLAG	:= aScan(oMarkCaixa:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosCaixa:= aScan(oMarkCaixa:aHeader,{|x| AllTrim(x[2]) == "Z06_CAIXA"})
	Local nPosPedido:= aScan(oMarkCaixa:aHeader,{|x| AllTrim(x[2]) == "Z06_PEDIDO"})

	While(i<=len(oMarkCaixa:Acols))

		If oMarkCaixa:aCols[i][nPosFLAG] == "LBOK"
			AAdd(aRetorno,{oMarkCaixa:Acols[i][nPosCaixa],oMarkCaixa:Acols[i][nPosPedido]})
		EndIf
		i+=1

	EndDo

	/*
	Retorno: 1 - Codigo Projeto, 2 - Identificador Etapa, 3 - Recno Z19, 4 - Sequ๊ncia, 5 - Recurso, 6 - Etapa
	*/

Return	aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED377    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que faz o evento Double Click do componente		  บฑฑ
ฑฑบDesc.     ณ oMarkCaixa.                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkItem()

	fMrkItem()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED377    บAutor  Willian Wamser    บ Data ณ  29/05/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que faz a marca็ใo dos itens do componente oMarkCaixa.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fMrkItem()

	Local nPosFLAG	:= aScan(oMarkCaixa:aHeader,{|x| AllTrim(x[2]) == "OK"})
	Local nPosPesoL:= aScan(oMarkCaixa:aHeader,{|x| AllTrim(x[2]) == "Z06_PESOL"})

	If(oMarkCaixa:oBrowse:nColPos<>nPosPesoL)

		If oMarkCaixa:aCols[oMarkCaixa:nAt][nPosFLAG] == "LBNO"
			oMarkCaixa:aCols[oMarkCaixa:nAt][nPosFLAG]:= "LBOK" // MARCADO
		Else
			oMarkCaixa:aCols[oMarkCaixa:nAt][nPosFLAG]:= "LBNO"
		EndIf

	ElseIf(oMarkCaixa:oBrowse:nColPos=nPosPesoL)

		oMarkCaixa:EditCell(nPosPesoL)

	EndIf

	oMarkCaixa:oBrowse:Refresh()
	oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED377     บAutor  Willian Wamser    บ Data ณ  27/05/20  	  บฑฑ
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

		SX3->(dbSeek("Z06_PALLET"))
		Aadd(aHdr,{"Pallet" , SX3->X3_CAMPO , SX3->X3_PICTURE , 15  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z06_PESPAL"))
		Aadd(aHdr,{"Peso Pallet" , SX3->X3_CAMPO , SX3->X3_PICTURE , 15  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z06_ALTURA"))
		Aadd(aHdr,{"Altura" , SX3->X3_CAMPO , SX3->X3_PICTURE , 15  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z06_LARGUR"))
		Aadd(aHdr,{"Largura" , SX3->X3_CAMPO , SX3->X3_PICTURE , 15  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z06_COMPRI"))
		Aadd(aHdr,{"Comprimento" , SX3->X3_CAMPO , SX3->X3_PICTURE , 15  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		Aadd(aHdr, {"Qtde. Caixas","QTDE_CAIXA","",3,0,".F.","","C","","","","","",""})

	ElseIf(nOpcao=1)

		Aadd(aHdr, {" ","OK","@BMP",2,0,".F.","","C","","","","","",""})

		SX3->(dbSeek("Z06_PALLET"))
		Aadd(aHdr,{"Pallet" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z06_CAIXA"))
		Aadd(aHdr,{"Caixa" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z06_PEDIDO"))
		Aadd(aHdr,{"Pedido" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("Z06_PESOL"))
		Aadd(aHdr,{"Peso Lํquido" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"U_VD377ALT()",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

	EndIf

Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED377      บAutor  Willian Wamser    บ Data ณ  25/01/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento onChange no campo Z06_PESOL บฑฑ
ฑฑบDesc.     ณ na grade de caixas.										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD377ALT()

	oMarkCaixa:aCols[oMarkCaixa:nAt][6]:=.T. //Marca registro como alterado

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED377      บAutor  Willian Wamser    บ Data ณ  30/11/20     บฑฑ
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

	Local nPosPallet:= aScan(oMark:aHeader,{|x| AllTrim(x[2]) == "Z06_PALLET"})

	If(Len(oMark:aCols)>0)
		fgetCaixa(oMark:aCols[oMark:nAt][nPosPallet],0)
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED377      บAutor  Willian Wamser    บ Data ณ  27/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alterar os dados na Z06010 para     บฑฑ
ฑฑบDesc.     ณ o componente oMark.								          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetPallet(nOpcao)

	Local cQuery:=""
	Local aItens:={}

	cQuery+=" SELECT "
	cQuery+="     Z06_PALLET, "
	cQuery+="     Z06_PESPAL, "
	cQuery+="     Z06_ALTURA, "
	cQuery+="     Z06_LARGUR, "
	cQuery+="     Z06_COMPRI, "
	//cQuery+=" 	SUM( DISTINCT(CAIXA)) QTDE_CAIXA "
	cQuery+=" 	SUM(CAIXA) QTDE_CAIXA "
	cQuery+=" FROM ( "
	cQuery+=" SELECT  "
	cQuery+="      Z06_PEDIDO, "
	cQuery+="     Z06_PALLET, "
	cQuery+="     Z06_PESPAL, "
	cQuery+="     Z06_ALTURA, "
	cQuery+="     Z06_LARGUR, "
	cQuery+="     Z06_COMPRI, "
	cQuery+=" 	COUNT( DISTINCT(Z06_CAIXA)) CAIXA "
	cQuery+=" FROM "+RetSqlName("Z06")+" Z06 "
	cQuery+="     INNER JOIN "+RetSqlName("SC5")+" C5 ON C5.C5_NUM = Z06.Z06_PEDIDO "
	cQuery+="     AND C5_FILIAL = '"+xFilial("SC5")+"' "
	cQuery+="     AND Z06.D_E_L_E_T_ <> '*' "
	cQuery+=" WHERE C5.D_E_L_E_T_ <> '*' "
	cQuery+="     AND C5.C5_INVOICE = '"+mv_par01+"' "
	cQuery+="     AND Z06.Z06_NF = '' "
	cQuery+="     AND Z06.D_E_L_E_T_ <> '*' "
	cQuery+="     AND Z06.Z06_FILIAL = '"+xFilial("Z06")+"' "
	cQuery+=" GROUP BY Z06.Z06_PALLET, "
	cQuery+="     Z06.Z06_PESPAL, "
	cQuery+="     Z06.Z06_ALTURA, "
	cQuery+="     Z06.Z06_LARGUR, "
	cQuery+="     Z06.Z06_COMPRI, "
	cQuery+=" 	 Z06.Z06_PEDIDO "
	cQuery+=" )AS TAB2 "
	cQuery+=" GROUP BY Z06_PALLET, "
	cQuery+="     Z06_PESPAL, "
	cQuery+="     Z06_ALTURA, "
	cQuery+="     Z06_LARGUR, "
	cQuery+="     Z06_COMPRI "
	cQuery+=" ORDER BY CAST(Z06_PALLET AS INTEGER) "

	If Select("QRYZ06") <> 0
		QRYZ06->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ06"

	While QRYZ06->(!Eof())

		aadd(aItens,{QRYZ06->Z06_PALLET,QRYZ06->Z06_PESPAL,QRYZ06->Z06_ALTURA,QRYZ06->Z06_LARGUR,QRYZ06->Z06_COMPRI,QRYZ06->QTDE_CAIXA,.F.})

		QRYZ06->(Dbskip())

	EndDo

	If nOpcao<>1   /// Refresh da tela

		oMark:aCols:=aItens
		oMark:oBrowse:Refresh()

	Endif

Return aItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED377      บAutor  Willian Wamser    บ Data ณ  30/11/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por alterar os dados na Z06010 para     บฑฑ
ฑฑบDesc.     ณ o componente oMarkCaixa.									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetCaixa(nPallet,nOpcao)

	Local cQuery:=""
	Local aItens:={}

	cQuery+=" SELECT "
	cQuery+="     Z06.Z06_PALLET, "
	cQuery+="     Z06.Z06_CAIXA, "
	cQuery+="     Z06.Z06_PEDIDO, "
	cQuery+="     Z06.Z06_PESOL "
	cQuery+=" FROM "
	cQuery+="     "+RetSqlName("Z06")+" Z06 "
	cQuery+="         INNER JOIN "+RetSqlName("SC5")+" C5 ON "
	cQuery+="             C5.C5_NUM = Z06.Z06_PEDIDO AND C5_FILIAL = '"+xFilial("SC5")+"' AND Z06.D_E_L_E_T_<>'*' "
	cQuery+=" WHERE "
	cQuery+="     C5.D_E_L_E_T_<>'*' "
	cQuery+="     AND "
	cQuery+="     C5.C5_INVOICE = '"+mv_par01+"' "
	cQuery+="     AND "
	cQuery+="     Z06.Z06_PALLET = "+STR(nPallet)+" "
	cQuery+="	  AND Z06.Z06_NF='' " 
	cQuery+="	  AND Z06.D_E_L_E_T_<>'*' " 
	cQuery+=" GROUP BY "
	cQuery+="     Z06.Z06_CAIXA, "
	cQuery+="     Z06.Z06_PALLET,"
	cQuery+="     Z06.Z06_PEDIDO, "
	cQuery+="     Z06_PESOL "
	cQuery+=" ORDER BY "
	cQuery+="     CAST (Z06.Z06_CAIXA AS INTEGER), "
	cQuery+="     CAST (Z06.Z06_PEDIDO AS INTEGER) "

	If Select("QRYZ062") <> 0
		QRYZ062->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ062"

	While QRYZ062->(!Eof())

		aadd(aItens,{"LBNO",QRYZ062->Z06_PALLET,QRYZ062->Z06_CAIXA,QRYZ062->Z06_PEDIDO,QRYZ062->Z06_PESOL,.F.,.F.})

		QRYZ062->(Dbskip())

	EndDo

	If nOpcao<>1   /// Refresh da tela

		oMarkCaixa:aCols:=aItens
		oMarkCaixa:oBrowse:Refresh()

	Endif

Return aItens
