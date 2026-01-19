#Include "Protheus.ch"

#Define DEPOSITO "D"

//-------------------------------------------------------------------
/*/{Protheus.doc} PEMONTOK 

@Type           Ponto de Entrada que valida tela da pré-nota.

@Description    Exibe tela para informar condição de pagamento,
                tipo do pagamento, banco, agência e conta.

@author	        Joaquim Novaes
@since 	        02/01/2025
@version        P12
/*/
//------------------------------------------------------------------- 

User Function PEMONTOK()

	Local aTipo_Chamado  := {"","CP.019","CP.023","FS.036","FS.038","FS.003"}
	Local aTipo_Pag		:= {"","Boleto","Depósito"}
	Local cF1_FORNECE := cFornece
	Local cF1_LOJA    := cLoja
	Local aAreaSA2 := SA2->(GetArea())
	Local lRet := .T.
	Local oFontn :=	tFont():New("Verdana",,16,.T.,.T.)
	Local nI := 0
	Local cPedido := ""
    Local cItemPC := ""
    Local cB1_CONTA := ""
	Local lIntegra_Thompson := SuperGetMv("AM_IFISTHO",.F.,.F.) //Parâmetro que indica se, para a filial, haverá integração das informações fiscais com o Thompson

    Local aAreaSC7 := SC7->(GetArea())
    Local aAreaSB1 := SB1->(GetArea())

	Private oDlg,oTipoChamado,oNum_Chamado,oTipo_Pag,oF1_COND,oA2_BANCO,oA2_AGENCIA,oA2_DVAGE,oA2_NUMCON,oA2_DVCTA
	Private cTipo_Chamado  := ""
	Private cTipo_Pag		:= ""
	Private cF1_COND      := ""
	Private cA2_BANCO     := ""
	Private cA2_AGENCIA   := ""
	Private cA2_DVAGE     := ""
	Private cA2_NUMCON    := ""
	Private cA2_DVCTA     := ""
	Private cNum_Chamado   := ""
	Private lAtualiza_Banco := .T.

	Public _cTipoPag := ""
	Public _cF1_COND := ""
	Public _cTipoChamado := ""
	Public _cNumChamado := ""

	SB1->(dbSetOrder(1))
	SC7->(dbSetOrder(1)) //Pedido+Item+Sequencia
	For nI := 1 To Len(aCols)
		
        If !Empty(aCols[nI,GdfieldPos("A5_PRODUTO")]) .AND. SB1->(dbSeek(xFilial("SB1")+aCols[nI,GdfieldPos("A5_PRODUTO")]))
            cB1_CONTA := SB1->B1_CONTA
        EndIf

		cPedido := aCols[nI,GdfieldPos("D1_PEDIDO")]
    	cItemPC := aCols[nI,GdfieldPos("D1_ITEMPC")]
		
        If !Empty(cPedido) .AND. !Empty(cItemPC) .AND. SC7->(dbSeek(xFilial("SC7")+ Padr(AllTrim(cPedido),TamSX3("C7_NUM")[1]) + Padr(AllTrim(cItemPC),TamSX3("D1_ITEMPC")[1]) ))
            aCols[nI,GdFieldPos("D1_CONTA")] := IIF(Empty(aCols[nI,GdFieldPos("D1_CONTA")]),IIF(Empty(SC7->C7_CONTA),cB1_CONTA,SC7->C7_CONTA),aCols[nI,GdFieldPos("D1_CONTA")])
            aCols[nI,GdFieldPos("D1_CC")] := IIF(Empty(aCols[nI,GdFieldPos("D1_CC")]),SC7->C7_CC,aCols[nI,GdFieldPos("D1_CC")])
            aCols[nI,GdFieldPos("D1_ITEMCTA")] := IIF(Empty(aCols[nI,GdFieldPos("D1_ITEMCTA")]),SC7->C7_ITEMCTA,aCols[nI,GdFieldPos("D1_ITEMCTA")])
            aCols[nI,GdFieldPos("D1_CLVL")] := IIF(Empty(aCols[nI,GdFieldPos("D1_CLVL")]),SC7->C7_CLVL,aCols[nI,GdFieldPos("D1_CLVL")])
        EndIf
	Next nI
	oGetDados:Refresh()

	RestArea(aAreaSC7)
    RestArea(aAreaSB1)

	For nI := 1 To Len(aCols)
		If Empty(aCols[nI,GdFieldPos("D1_CC")])
			Aviso("Atenção!!!","Obrigatório informar o campo Centro de Custo em todas as linhas do gride de produtos.",{"Ok"})
			lRet := .F.
			Exit
		ElseIf Empty(aCols[nI,GdFieldPos("D1_ITEMCTA")])
			Aviso("Atenção!!!","Obrigatório informar o campo Item Contábil em todas as linhas do gride de produtos.",{"Ok"})
			lRet := .F.
			Exit
		ElseIf Empty(aCols[nI,GdFieldPos("D1_CLVL")])
			Aviso("Atenção!!!","Obrigatório informar o campo Classe de Valor em todas as linhas do gride de produtos.",{"Ok"})
			lRet := .F.
			Exit
		EndIf
	Next nI

	If lRet .AND. lIntegra_Thompson
		//Pesquisa se Fornecedor/Loja possui banco, agência e conta informados
		SA2->(dbSetOrder(1))
		SA2->(dbSeek(xFilial("SA2")+cF1_FORNECE+cF1_LOJA))
		cA2_BANCO   := SA2->A2_BANCO
		cA2_AGENCIA := SA2->A2_AGENCIA
		cA2_DVAGE   := SA2->A2_DVAGE
		cA2_NUMCON  := SA2->A2_NUMCON
		cA2_DVCTA   := SA2->A2_DVCTA

		If !Empty(cA2_BANCO) .AND. !Empty(cA2_AGENCIA) .AND. !Empty(cA2_NUMCON)
			lAtualiza_Banco := .F.
		EndIf

		Define MsDialog oDlg Title "Parâmetros" From 000,000 To 370,500 Of oMainWnd Pixel
		oSay1		:= TSay():New(010, 010,{ || OemToAnsi("Tipo de Chamado: ")}, oDlg,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,90, 009)
		oSay1		:= TSay():New(025, 010,{ || OemToAnsi("Número Chamado: ")}, oDlg,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,90, 009)
		oSay1		:= TSay():New(040, 010,{ || OemToAnsi("Condição Pagamento: ")}, oDlg,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,90, 009)
		oSay1		:= TSay():New(055, 010,{ || OemToAnsi("Banco: ")}, oDlg,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,90, 009)
		oSay1		:= TSay():New(070, 010,{ || OemToAnsi("Cod Agência: ")}, oDlg,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,90, 009)
		oSay1		:= TSay():New(085, 010,{ || OemToAnsi("Cta Corrente: ")}, oDlg,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,90, 009)
		oSay1		:= TSay():New(100, 010,{ || OemToAnsi("Dígito da Agência: ")}, oDlg,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,90, 009)
		oSay1		:= TSay():New(115, 010,{ || OemToAnsi("Dígito da Conta: ")}, oDlg,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,90, 009)
		oSay1		:= TSay():New(130, 010,{ || OemToAnsi("Tipo de Pagamento: ")}, oDlg,,oFontn,,,,.T.,CLR_BLACK,CLR_WHITE,90, 009)

		oTipoChamado := TComboBox():New(009,090,{|u|If(PCount()>0, cTipo_Chamado:=u, cTipo_Chamado)}, aTipo_Chamado,50,10,oDlg,,{|| ATUAL_TPCHAMADO(cTipo_Chamado)},,,,.T.,,,,{|| .T.}/*WHEN*/,,,,,'cTipo_Chamado')
		oNum_Chamado := TGet():New(024, 090,{|u|If(PCount()>0, cNum_Chamado:=u, cNum_Chamado)},oDlg,90,10,,{|| .T.}/*validação*/,,,, .F.,, .T.,,,{|| REGRA_EDIT("Num_chamado")}/*WHEN*/,,,,,,,(cNum_Chamado))
		oF1_COND	 := TGet():New(039, 090,{|u|If(PCount()>0, cF1_COND:=u, cF1_COND)},oDlg,30,10,,{|| ExistCpo("SE4",cF1_COND)}/*validação*/,,,, .F.,, .T.,,,{|| REGRA_EDIT("F1_COND")}/*WHEN*/,,,,,,"SE4",(cF1_COND))
		oA2_BANCO	 := TGet():New(054, 090,{|u|If(PCount()>0, cA2_BANCO:=u, cA2_BANCO)},oDlg,30,10,,{|| .T.}/*validação*/,,,, .F.,, .T.,,,{|| REGRA_EDIT("A2_BANCO")}/*WHEN*/,,,,,,,(cA2_BANCO))
		oA2_AGENCIA	 := TGet():New(069, 090,{|u|If(PCount()>0, cA2_AGENCIA:=u, cA2_AGENCIA)},oDlg,50,10,,{|| .T.}/*validação*/,,,, .F.,, .T.,,,{|| REGRA_EDIT("A2_AGENCIA")}/*WHEN*/,,,,,,,(cA2_AGENCIA))
		oA2_NUMCON	 := TGet():New(084, 090,{|u|If(PCount()>0, cA2_NUMCON:=u, cA2_NUMCON)},oDlg,70,10,,{|| .T.}/*validação*/,,,, .F.,, .T.,,,{|| REGRA_EDIT("A2_NUMCON")}/*WHEN*/,,,,,,,(cA2_NUMCON))
		oA2_DVAGE	 := TGet():New(099, 090,{|u|If(PCount()>0, cA2_DVAGE:=u, cA2_DVAGE)},oDlg,20,10,,{|| .T.}/*validação*/,,,, .F.,, .T.,,,{|| REGRA_EDIT("A2_DVAGE")}/*WHEN*/,,,,,,,(cA2_DVAGE))
		oA2_DVCTA	 := TGet():New(114, 090,{|u|If(PCount()>0, cA2_DVCTA:=u, cA2_DVCTA)},oDlg,20,10,,{|| .T.}/*validação*/,,,, .F.,, .T.,,,{|| REGRA_EDIT("A2_DVCTA")}/*WHEN*/,,,,,,,(cA2_DVCTA))
		oTipo_Pag	 := TComboBox():New(129,090,{|u|If(PCount()>0, cTipo_Pag:=u, cTipo_Pag)}, aTipo_Pag,50,10,oDlg,,,,,,.T.,,,,{|| REGRA_EDIT("Tipo_Pag")}/*WHEN*/,,,,,'cTipo_Pag')

		oTButton	:= TButton():New(160, 050, "Confirmar", oDlg,{ || IIF(VALIDA_GET(),oDlg:End(),.F.) },50,15,,,.f.,.t.,.f.,,.f.,,,.f.)
		oTButton	:= TButton():New(160, 130, "Cancelar", oDlg,{ || lRet := .F., oDlg:End() },50,15,,,.f.,.t.,.f.,,.f.,,,.f.)

		Activate MsDialog oDlg Centered

		If lRet
			_cTipoPag := SubStr(cTipo_Pag,1,1)
			_cF1_COND := cF1_COND
			_cTipoChamado := cTipo_Chamado
			_cNumChamado := cNum_Chamado
		EndIf
	EndIf

	RestArea(aAreaSA2)

Return(lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} VALIDA_GET

Validação informações obrigatórias.

@author	Joaquim Novaes Junior
@since	30/01/2025
@version P12

/*/
//-------------------------------------------------------------------

Static Function VALIDA_GET()

	Local lRet := .T.

	If Empty(cTipo_Chamado)
		Aviso("Atenção!!!","Obrigatório selecionar um tipo de chamado para a pré-nota.",{"Ok"})
		lRet := .F.
	ElseIf cTipo_Chamado == "CP.019"
		If Empty(cF1_COND)
			Aviso("Atenção!!!","Para o tipo de chamado, obrigatório indicar a condição de pagamento.",{"Ok"})
			lRet := .F.
		ElseIf Empty(cTipo_Pag)
			Aviso("Atenção!!!","Para o tipo de chamado, obrigatório indicar o tipo do pagamento.",{"Ok"})
			lRet := .F.
		ElseIf SubStr(cTipo_Pag,1,1) == DEPOSITO
			If Empty(cA2_BANCO) .OR. Empty(cA2_AGENCIA) .OR. Empty(cA2_NUMCON)
				Aviso("Atenção!!!","Para o tipo de pagamento DEPÓSITO, obrigatório indicar os dados bancários.",{"Ok"})
			EndIf
		EndIf
	ElseIf cTipo_Chamado == "CP.023"
		If Empty(cNum_Chamado)
			Aviso("Atenção!!!","Para o tipo de chamado, obrigatório indicar o número do chamado.",{"Ok"})
			lRet := .F.
		EndIf
	EndIf

Return(lRet)

Static Function ATUAL_TPCHAMADO(cTipo_Chamado)

Return(.T.)



//-------------------------------------------------------------------
/*/{Protheus.doc} REGRA_EDIT

Regra para edição de campos.

@author	Joaquim Novaes Junior
@since	30/01/2025
@version P12

/*/
//-------------------------------------------------------------------

Static Function REGRA_EDIT(cCampo)

	Local lRet := .T.
	Local cObjeto := "o"+cCampo
	Local cGet    := "c"+cCampo

	If !Empty(cTipo_Chamado)
		If cTipo_Chamado == "CP.019"
			If cCampo == "Num_chamado"
				cNum_Chamado   := CriaVar("F1_ZZCHAMA",.F.)
				lRet := .F.
				oNum_Chamado:Refresh()
			ElseIf cCampo $ "A2_BANCO/A2_AGENCIA/A2_NUMCON/A2_DVAGE/A2_DVCTA"
				If !lAtualiza_Banco
					cA2_BANCO   := SA2->A2_BANCO
					cA2_AGENCIA := SA2->A2_AGENCIA
					cA2_DVAGE   := SA2->A2_DVAGE
					cA2_NUMCON  := SA2->A2_NUMCON
					cA2_DVCTA   := SA2->A2_DVCTA

					lRet := .F.
					&cObjeto:Refresh()
				EndIf
			EndIf
		ElseIf cTipo_Chamado == "CP.023"
			If cCampo <> "Num_chamado"
				If cCampo == "Num_chamado"
					&cGet   := CriaVar("F1_ZZCHAMA",.F.)
				ElseIf cCampo == "Tipo_Pag"
					&cGet   := ""
				Else
					&cGet   := CriaVar(cCampo,.F.)
				EndIf
				lRet := .F.
				&cObjeto:Refresh()
			EndIf
		Else
			If cCampo == "Num_chamado"
				&cGet   := CriaVar("F1_ZZCHAMA",.F.)
			ElseIf cCampo == "Tipo_Pag"
				&cGet   := ""
			Else
				&cGet   := CriaVar(cCampo,.F.)
			EndIf
			lRet := .F.
			&cObjeto:Refresh()
		EndIf
	Else
		If cCampo == "Num_chamado"
			&cGet   := CriaVar("F1_ZZCHAMA",.F.)
		ElseIf cCampo == "Tipo_Pag"
			&cGet   := ""
		Else
			&cGet   := CriaVar(cCampo,.F.)
		EndIf
		&cObjeto:Refresh()
	EndIf

Return(lRet)
