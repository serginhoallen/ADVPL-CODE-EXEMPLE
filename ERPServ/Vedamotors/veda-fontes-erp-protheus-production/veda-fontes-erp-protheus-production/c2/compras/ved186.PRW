#Include 'Protheus.ch'
#Include 'Rwmake.ch'

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณVEDA001   ณRev.   ณ C2 CONSULTORIA        ณ Data ณ09.10.2013 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณRotina de atualizacao manual da data de previsao de entrada  ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณRecebe o registro posicionado                                ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ                                                             ณฑฑ
ฑฑณ          ณ                                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณEsta rotina permite a altera็ใo da data de previsao de       ณฑฑ
ฑฑณ          ณentrada de um material. A informa็ใo deverแ ser digitada no  ณฑฑ
ฑฑณ          ณcampo C7_XDTPREF, criado com este fim.                       ณฑฑ
ฑฑณ          ณIMPORTANTE: o campo padrao C7_DATPREF nใo sofrerแ impacto comณฑฑ
ฑฑณ          ณesta altera็ใo e nem o processo de cota็ใo serแ reiniciado.  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Cliente VEDAMOTORS - rotina MATA121 - Pedido de Compras     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/


user Function VED186(nRecNo)
	****************************
	Local aArea:=GetArea()
	Local aAreaSC7:=SC7->(GetArea())

	Local nOpcA    := 0
	Local cVarTemp := ""
	Local oDlg     := Nil
	Local oTPane1
	Local oTPane2
	Local cAlias := "SC7"

	Private cCodigo := SC7->C7_NUM
	Private cNome   := SC7->C7_PRODUTO
	Private dData   := SC7->C7_XDTPREF
	Private dDataPrf:= SC7->C7_DATPRF
	Private aHeader := {}
	Private aCOLS   := {}
	Private nUsado  := 0
	Private aAlter  := {}
	Private oGet     := Nil
	Private cIptDtEnt:= Date()
	Private cIptFluxo:= "S"

	Default nRecNo:=SC7->(Recno())

	dbSetOrder(1)
	dbSeek( xFilial("SC7") + cCodigo )

	dbSelectArea("SX3")
	dbsetorder(1)
	dbSeek(cAlias)

	Aadd(aHeader, {" ","STATUS","@BMP",2,0,".F.","","C","",""})

	While !EOF() .And. X3_ARQUIVO == cAlias
		IF X3USO(X3_USADO) .AND. cNivel >= X3_NIVEL
			nUsado++
			if alltrim(X3_CAMPO) $ ("C7_ITEM,C7_XDTPREF,C7_PRODUTO,C7_DATPRF,C7_QUANT,C7_QUJE,C7_RESIDUO,C7_FLUXO") //,C7_DINICOM,C7_DINITRA,C7_DINICQ
				AADD(aHeader,{TRIM(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_ARQUIVO,SX3->X3_CONTEXT } )
			Endif

			if ((alltrim(X3_CAMPO) == 'C7_XDTPREF').or.(alltrim(X3_CAMPO) == 'C7_DATPRF').or.(alltrim(X3_CAMPO) == 'C7_FLUXO'))
				aadd(aAlter, X3_CAMPO)
			endif

		Endif
		dbSkip()
	End

	dbSelectArea(cAlias)
	dbSeek( xFilial("SC7") + cCodigo )

	While !EOF() .And. SC7->C7_FILIAL + SC7->C7_NUM == xFilial("SC7") + cCodigo

		aAdd( aCOLS, Array(Len(aHeader)+1))

		nUsado:=0

		nUsado++

		If(((SC7->C7_QUANT<>C7_QUJE) .and. SC7->C7_RESIDUO=='R') .or. (SC7->C7_QUANT=SC7->C7_QUJE))
			aCOLS[Len(aCOLS)][1]:="BR_VERDE"
		Else
			aCOLS[Len(aCOLS)][1]:="BR_VERMELHO"
		EndIf

		dbSelectArea("SX3")
		dbsetorder(1)
		dbSeek(cAlias)

		While !EOF() .And. X3_ARQUIVO == cAlias
			if alltrim(X3_CAMPO) $ ("C7_ITEM,C7_PRODUTO,C7_DATPRF,C7_QUANT,C7_QUJE,C7_RESIDUO,C7_FLUXO") //,C7_DINICOM,C7_DINITRA,C7_DINICQ
				IF X3USO(X3_USADO) .AND. cNivel >= X3_NIVEL
					nUsado++
					cVarTemp := cAlias+"->"+(X3_CAMPO)
					If X3_CONTEXT # "V"
						aCOLS[Len(aCOLS),nUsado] := &cVarTemp
					ElseIF X3_CONTEXT == "V"
						aCOLS[Len(aCOLS),nUsado] := CriaVar(AllTrim(X3_CAMPO))
					Endif
				Endif
			endif
			if alltrim(X3_CAMPO) $ ("C7_XDTPREF")
				IF X3USO(X3_USADO) .AND. cNivel >= X3_NIVEL
					nUsado++
					cVarTemp := cAlias+"->"+(X3_CAMPO)
					If X3_CONTEXT # "V"
						if !empty(&cVarTemp)
							aCOLS[Len(aCOLS),nUsado] := &cVarTemp
						else
							cVarTemp := cAlias+"->"+("C7_DATPRF")
						endif
						aCOLS[Len(aCOLS),nUsado] := &cVarTemp
					ElseIF X3_CONTEXT == "V"
						//aCOLS[Len(aCOLS),nUsado] := CriaVar(AllTrim(X3_CAMPO))
					Endif
				Endif

			endif
			dbSkip()
		End

		aCOLS[Len(aCOLS),nUsado+1] := .F.
		dbSelectArea(cAlias)
		dbSkip()

	End

	DEFINE MSDIALOG oDlg TITLE cCadastro From 8,0 To 28,80 OF oMainWnd

	oTPane1 := TPanel():New(0,0,"",oDlg,NIL,.T.,.F.,NIL,NIL,0,16,.T.,.F.)
	oTPane1:Align := CONTROL_ALIGN_TOP
	oTPane1:NCLRPANE := 14803406

	@ 4, 006 SAY "Pedido:"  SIZE 70,7 PIXEL OF oTPane1
	@ 3, 026 MSGET cCodigo When .F. SIZE 30,7 PIXEL OF oTPane1

	oSayDtEnt := TSay():New(4,60,{|| "Dt. Entrega:"},oTPane1,,,,,,.T.,,,30,20,,,,,,.F.)
	oIptDtEnt:= TGet():New(3,90,bSetGet(cIptDtEnt),oTPane1,14,7,,,,,,,,.T.,,,{||.T.},,,/*{|| MsgRun("Aguarde, alterando a data de entrada dos itens...",,{||fcgnDtEnt()})}*/,.F.,,,,,,,.T.,,,'',2)
	oBotDtEnt:= TButton():New(3,127,"Alt. Data",oTPane1,{||fcgnDtEnt()},28,10,,,,.T.)

	oSayFluxo:= TSay():New(4,157,{|| "Fluxo:"},oTPane1,,,,,,.T.,,,30,20,,,,,,.F.)
	oCbxFluxo:= TComboBox():New(3,172,bSetGet(cIptFluxo), {"","S=Sim","N=Nao"} ,40,7,oTPane1,,/*{|| fCngGruTip(cCbxGruTip)}*/,,,,.T.,,,,,,,,,,'',2)
	oBotFluxo:= TButton():New(3,212,"Alt. Fluxo",oTPane1,{||fcgnFluxo()},28,10,,,,.T.)

	oTPane2 := TPanel():New(0,0,"",oDlg,NIL,.T.,.F.,NIL,NIL,0,16,.T.,.F.)
	oTPane2:Align := CONTROL_ALIGN_BOTTOM
	oTPane2:NCLRPANE := 14803406

	oGet := MSGetDados():New(0,0,0,0,4,"u_Mod2LinOk()","u_Mod2TudOk()","+C7_ITEM",.T., aAlter)
	oGet:oBrowse:blDblClick := {|| fDbClkOMrk()}
	oGet:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,Iif(u_Mod2TudOk(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})

	If nOpcA == 1
		Begin Transaction
			U_Mod2Grava(cAlias)
		End Transaction
	Endif

	RestArea(aAreaSC7)
	RestArea(aArea)

Return()

//----------------------------------------------------------------------------------------------------------------------

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED186      บAutor  Willian Wamser    บ Data ณ  11/11/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel p/ evento OnClick no botใo do componenteบฑฑ
ฑฑบDesc.     ณ oIptFluxo.											      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fcgnFluxo()

	Local i:=1
	Local cFluxo:=cIptFluxo
	Local nPosQuant:=gdFieldPos("C7_QUANT",aHeader)
	Local nPosQntEnt:=gdFieldPos("C7_QUJE",aHeader)
	Local nPosResidu:=gdFieldPos("C7_RESIDUO",aHeader)
	Local nPosFluxo:=gdFieldPos("C7_FLUXO",aHeader)

	If(Aviso("Pedido de compras - VEDAMOTORS","Deseja realmente alterar o campo fluxo dos itens nใo entregues do pedido para '"+IIF(cFluxo=='S','Sim','Nใo')+"'?",{"Sim","Nใo"})=1)
		While (i<=Len(aCols))

			If(aCols[i][nPosQuant]<>aCols[i][nPosQntEnt].and.aCols[i][nPosResidu]<>'R')
				aCols[i][nPosFluxo]:=cFluxo
			EndIf

			i+=1

		EndDo
		oGet:Refresh()
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED186      บAutor  Willian Wamser    บ Data ณ  04/11/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel p/ evento OnClick no botใo do componenteบฑฑ
ฑฑบDesc.     ณ oIptDtEnt.											      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fcgnDtEnt()

	Local i:=1
	Local dDtEnt:=cIptDtEnt
	Local nPosQuant:=gdFieldPos("C7_QUANT",aHeader)
	Local nPosQntEnt:=gdFieldPos("C7_QUJE",aHeader)
	Local nPosResidu:=gdFieldPos("C7_RESIDUO",aHeader)
	Local nPosDtEntr:=gdFieldPos("C7_DATPRF",aHeader)


	If(Aviso("Pedido de compras - VEDAMOTORS","Deseja realmente alterar a data de entrega dos itens nใo entregues do pedido para "+DtoC(dDtEnt)+"?",{"Sim","Nใo"})=1)
		While (i<=Len(aCols))

			If(aCols[i][nPosQuant]<>aCols[i][nPosQntEnt].and.aCols[i][nPosResidu]<>'R')
				aCols[i][nPosDtEntr]:=dDtEnt
			EndIf

			i+=1

		EndDo
		oGet:Refresh()
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED186      บAutor  Willian Wamser    บ Data ณ  04/11/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento Double Click na grade do    บฑฑ
ฑฑบDesc.     ณ o componente oGet.										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDbClkOMrk()

	If (oGet:oBrowse:nColPos = 1)
		VD186LG()
	ElseIf(oGet:oBrowse:nColPos=5)
		oGet:EditCell(5)
	ElseIf(oGet:oBrowse:nColPos=8)
		oGet:EditCell(8)
	ElseIf(oGet:oBrowse:nColPos=9)
		oGet:EditCell(9)
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED186    บAutor  Willian Wamser    บ Data ณ  04/11/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda dos dos projetos da grade primแria.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VD186LG()

	Local aSituacoes := {}

	aAdd(aSituacoes,{"BR_VERDE"		,OemToAnsi("Entregue.")})
	aAdd(aSituacoes,{"BR_VERMELHO" 	,OemToAnsi("Nใo entregue.")})

	BrwLegenda("Pedido de Compras - VEDAMOTORS","Legenda",aSituacoes)

Return

User Function Mod2LinOk()
	Local lRet := .T.
	Local cMsg := ""

//+----------------------------------------------------
//| Verifica se o codigo esta em branco, se ok bloqueia
//+----------------------------------------------------
	If !aCOLS[n,Len(aHeader)+1]
		//If Empty(aCOLS[n,GdFieldPos("C7_XDTPREF")])
		If ((Empty(aCOLS[n,GdFieldPos("C7_XDTPREF")])).or.(Empty(aCOLS[n,GdFieldPos("C7_DATPRF")])))
			cMsg := "Nao ้ permitido linha sem a data preenchida."
			alert(cMsg)
			lRet := .F.

		Endif
	Endif

Return(lRet)

//----------------------------------------------------------------------------------------------------------------------

User Function Mod2TudOk()
	Local lRet := .T.

	lRet := u_Mod2LinOk()

Return( lRet )

//----------------------------------------------------------------------------------------------------------------------

User Function Mod2Grava(cAlias)
	Local lRet := .T.
	Local nI := 0
	Local nY := 0
	Local cVar := ""
	Local lOk := .F.
	Local cMsg := ""

	dbSelectArea(cAlias)
	dbSetOrder(1)

	For nI := 1 To Len(aCols)
		dbSeek( xFilial(cAlias) + cCodigo + aCOLS[nI,GdFieldPos("C7_ITEM")] )

		If !aCOLS[nI,Len(aHeader)+1]
			If Found()
				RecLock(cAlias,.F.)
				SC7->C7_XDTPREF:= dData
				SC7->C7_DATPRF:=dDataPrf

				For nY = 1 to Len(aHeader)
					If aHeader[nY][10] # "V"
						cVar := Trim(aHeader[nY][2])
						Replace &cVar. With aCOLS[nI][nY]
					Endif
				Next nY
				MsUnLock(cAlias)
			else
				cMsg := "Nao foi possivel incluir o item "+aCols[nI,GdFieldPos("C7_ITEM")]+". Esta operacao nใo ้ permitida"
				alert(cMsg)

			Endif

		Else

			If !Found()
				Loop
			Endif
			//Fazer pesquisa para saber se o item poderar ser deletado e
			If lOk
				RecLock(cAlias,.F.)
				dbDelete()
				MsUnLock(cAlias)
			Else
				cMsg := "Nao foi possivel deletar o item "+aCols[nI,GdFieldPos("C7_ITEM")]+". Esta operacao nใo ้ permitida"
				alert(cMsg)
			Endif

		Endif
	Next nI

Return( lRet )
