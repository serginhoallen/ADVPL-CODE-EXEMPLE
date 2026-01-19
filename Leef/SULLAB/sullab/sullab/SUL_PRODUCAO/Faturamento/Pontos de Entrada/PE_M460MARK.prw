#Include "TopConn.ch"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

/*/{Protheus.doc} PE_M460MARK
//Ponto de entrada - valida pedidos marcados no documento de saída
@author Douglas Bittencourt Reis
@since 15/09/2022
@version 1.0
@type function
/*/


User Function M460MARK


	Local lRet 

	Local aSize    
	Local aObjects 
	Local aInfo    
	Local nReg     
    Local cMarca     := PARAMIXB[1]

    local aArea460   := GetArea()
    local aAreaSC5   := SC5->(GetArea())
    local aAreaSC6   := SC6->(GetArea())
    local aAreaSC9   := SC9->(GetArea())

	Private aPedido  := {}
	Private oDlg   
	Private aColumns


	If cFilAnt $ SuperGetMV("LF_FILANV")

		aSize 			:= MsAdvSize(.T.)
		aObjects := {}
		aAdd( aObjects, { 100, 100, .T., .T.} )

		aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }

		nOpcA := 0

		cAlias1 := GetNextAlias()

		cSql := "SELECT C6_ITEM, C6_PRODUTO, B1_DESC, B1_GRUPO, B1_POSIPI, C9_LOTECTL, C6_CODANV, B1_RMS, SC6.R_E_C_N_O_ SC6REC "
		cSqL += " FROM " + RetSQLName("SC6") + " SC6"
		cSQL += " INNER JOIN " + RetSQLName("SB1") + " SB1 ON ( C6_FILIAL = B1_FILIAL AND C6_PRODUTO = B1_COD )"
		cSQL += " INNER JOIN " + RetSQLName("SC9") + " SC9 ON ( C9_FILIAL = C6_FILIAL AND C9_PEDIDO = C6_NUM AND C9_ITEM = C6_ITEM AND SC9.D_E_L_E_T_ = '' AND	C9_OK = '" + cMarca + "') "
		cSql += " WHERE C6_FILIAL = '" + xFilial("SC6")+ "' AND SC6.D_E_L_E_T_ <> '*' "
		cSQL += "   AND SB1.D_E_L_E_T_ = '' "
		cSQL += "   AND SUBSTRING(B1_POSIPI,1,4) IN " + FormatIn(Alltrim(SuperGetMV("LF_NCMANV")),",")
		cSQL += "   AND C6_NUM = '"+ SC5->C5_NUM + "' "
		cSQL += "   AND C6_CODANV = '' "
		cSQL += "   AND B1_RMS = '' "

		cSql := ChangeQuery(cSql)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),cAlias1,.F.,.T. )

		While !eof()
			aadd(aPedido,{(cAlias1)->C6_ITEM,(cAlias1)->C6_PRODUTO,(cAlias1)->B1_DESC,(cAlias1)->C9_LOTECTL,;
				iif(Empty((cAlias1)->C6_CODANV),(cAlias1)->B1_RMS,(cAlias1)->C6_CODANV),;
				(cAlias1)->B1_RMS,(cAlias1)->SC6REC})
			dbskip()
		End
		(cAlias1)->(DBCloseArea())
		if len(aPedido)>0
            
			DEFINE MSDIALOG oDlg  TITLE "Preenchimento Codigo ANVISA" From aSize[7], 000 To (aSize[6]*0.5), (aSize[5]*0.7) STYLE nOR( WS_VISIBLE, WS_POPUP ) Of oMainWnd Pixel

			aColumns := GetColumns("SC6",cAlias1,{"C6_ITEM","C6_PRODUTO","B1_DESC","C9_LOTECTL","C6_CODANV"},;
				" aDados[oBrowse1:nAt,",aPedido)


			oBrowse1 := FWBrowse():New()
			//oBrowse1:SetAlias(cAlias1)
			oBrowse1:SetDescription("Preencher Códigos ANVISA dos itens abaixo")
			oBrowse1:SetOwner(oDlg)
			oBrowse1:SetDataArray(.T.)
			oBrowse1:SetArray(aPedido)
			//oBrowse1:SetDataQuery(.T.)
			oBrowse1:SetEditCell(.T.) //,{||.T.}
			oBrowse1:SetChange({|| oBrowse1:GoColumn(5)})
			oBrowse1:bValidEdit := {|| fValEdit(aPedido)}
			//oBrowse1:SetQuery(cSql)
			oBrowse1:SetColumns(aColumns[1])
			//oBrowse1:DisableDetails()
			oBrowse1:Activate(.T.)

            ACTIVATE MSDIALOG oDlg on init  {EnchoiceBar(oDlg, {|| nOpcA := 1, oDlg:End()}, ;
				{|| nOpcA := 0, oDlg:End()},,/*aButtons*/) } VALID fValTudOK(aPedido) CENTERED
			
			if nOpca == 1
				lRet := .t.

				For nReg := 1 to Len(aPedido)
					dbSelectArea("SC6")
					DBGoto( aPedido[nReg,7])

					Reclock("SC6",.F.)
					SC6->C6_CODANV := aPedido[nReg,5]
					MSUnlock()
				Next

			elseif nOpca == 0 //Cancelar
				For nReg := 1 to Len(aPedido)
					dbSelectArea("SC6")
					DBGoto( aPedido[nReg,7])

					Reclock("SC6",.F.)
					SC6->C6_CODANV := aPedido[nReg,5]
					MSUnlock()
				Next

				lRet := .f.
			endif
		ELSE
			lRet:=.T.
		EndIf
	else
	   lRet:=.T.		
	Endif
 
    RESTAREA(aAreaSC5)
    RESTAREA(aAreaSC6)
    RESTAREA(aAreaSC9)

    RESTAREA(aArea460)

Return lRet 

//Define a validaÃ§Ã£oo do TDIALOG para garantir que o cÃ³digo anvisa foi atribuido para todos os itens.
Static Function fValTudOK(aDados)
	Local nReg as numeric
	Local lRet as logical

	For nReg := 1 to Len(aDados)

		if Empty(aDados[nReg,5])
			Aviso("Validação Código ANVISA","Código anvisa estão¡ vazio no item: "+ aDados[nReg,1],{"OK"})
			lRet := .f.
			exit
		endif
	Next

Return lRet


//Implementa o objeto do grid de acordo com as definiÃƒÂ§ÃƒÂµes do SX3.
Static Function GetColumns(cAliasT, cAlias, aCposSX3,bField,aDados)
	Local aArea	:= GetArea()
	Local cCampo	:= ""
	Local aColumns	:= {}
	Local nCont  		:= 0
	Local nLinha	  := 0
	Local aCpoQry	 := {}

	Default aCposSX3 := {}

	If !Empty(aCposSX3)
		If aCposSX3[1] == "*" //Todos campos SX3 -> BROWSE = S
			aCposSX3 := {}
			aFields := FWSX3Util():GetAllFields(cAliasT)
			For nCont := 1 To Len(aFields)
				AADD(aCposSX3, aFields[nCont])
			Next
		EndIf

		For nCont := 1 To Len(aCposSX3)
			cCampo     := aCposSX3[nCont]
			cX3_TITULO := GetSx3Cache(cCampo, "X3_TITULO")
			cX3_TIPO   := GetSx3Cache(cCampo, "X3_TIPO")
			cX3_TAM    := GetSx3Cache(cCampo, "X3_TAMANHO")
			cX3_DEC    := GetSx3Cache(cCampo, "X3_DECIMAL")
			cX3_CONTEX := GetSx3Cache(cCampo, "X3_CONTEXT")
			cX3_BROWSE := GetSx3Cache(cCampo, "X3_BROWSE")
			cX3_CBOX   := GetSx3Cache(cCampo, "X3_CBOX")
			cX3_INIBRW := GetSx3Cache(cCampo, "X3_INIBRW")
			If (cX3_USADO  := GetSx3Cache(cCampo, "X3_USADO")) == NiL
				Loop
			EndIF
			lUsado := X3Uso(cX3_USADO)

			If lUsado .And. cX3_TIPO <> "M"
				AAdd(aColumns,FWBrwColumn():New())
				nLinha	:= Len(aColumns)

				aColumns[nLinha]:SetType(cX3_TIPO)
				If cX3_CONTEX <> "V"
					aAdd(aCpoQry, cCampo)
					If cX3_TIPO = "D"
						aColumns[nLinha]:SetData( &("{|| sTod("  + bField+cValToChar(nCont)+"] ) }") )
					ElseIf !Empty(cX3_CBOX)
						aColumns[nLinha]:SetData( &("{|| X3Combo('" +  cCampo + "',('"+bField+cValToChar(nCont)+"] ))}") )
					Else
						aColumns[nLinha]:SetData( &("{|| " + "("+bField+cValToChar(nCont)+"] ) }") )
					EndIf
				Else
					aColumns[nLinha]:SetData( &("{|| &(" +cX3_INIBRW+") }") )
				EndIf
				aColumns[nLinha]:SetTitle(cX3_TITULO)
				aColumns[nLinha]:SetSize(cX3_TAM)
				aColumns[nLinha]:SetDecimal(cX3_DEC)

				if cCampo $ "C6_CODANV"
					aColumns[nLinha]:SetEdit(.t.)
					aColumns[nLinha]:SetReadVar('aPedido[oBrowse1:nAT,5]')
				endif
			EndIf
		Next nX
	EndIf

	RestArea(aArea)
Return({aColumns, aCpoQry})

//FunÃƒÂ§ÃƒÂ£o para validar conteÃƒÂºdo editado no campo 'CÃƒÂ³digo Anvisa'
Static Function fValEdit(aDados)
	Local lRet as Logical

	lRet := .f.

	if Upper(aDados[oBrowse1:nAT,5]) = "ISENTO"
		Aviso("Validaçãoo Código ANVISA","Não é permitido atribuições do código 'ISENTO' neste momento. ",{"OK"})

	elseif aDados[oBrowse1:nAT,5] <> aDados[oBrowse1:nAT,6] .and. !Empty(aDados[oBrowse1:nAT,6])
		Aviso("Validação Código ANVISA","Não Ã© permitido atribuir código anvisa que divirja do cadastro de produtos.",{"OK"})

	Else
		oBrowse1:SetArray(aDados)
		oBrowse1:Refresh()
		lRet := .t.

	endif
return lRet

