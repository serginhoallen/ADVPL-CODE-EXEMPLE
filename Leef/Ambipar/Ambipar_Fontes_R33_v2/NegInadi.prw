#Include 'Protheus.ch'
#Include "FWMVCDEF.CH"
#INCLUDE 'TOPCONN.CH'
#DEFINE cEOL CHR(13)+CHR(10)
User Function NegInadi(cAlias)

	Local   cTitle    := "Registro de Negociação de Títulos a Receber"
	Private oModel    := Nil
	Private cAliasSE1 := cAlias
	
	dbSelectArea("SZX")    
	SZX-> (dbGoTo(0))
	
    FWExecView(cTitle, "NEGINADI", MODEL_OPERATION_UPDATE,,,{|| VldOK() })
	
Return
 
Static Function ModelDef()

	Local oStructCab  := FWFormStruct(1, "SZX" )
	Local cTitle      := "Dados da Negociação"
	
	oModel := MPFormModel():New("MODEL")	

	oModel:addFields("CABECALHO", Nil        , oStructCab)
	
	oModel:getModel("CABECALHO"):setDescription("CABEC")
	oModel:setDescription(cTitle)	
	oModel:setPrimaryKey( {} )
	
Return oModel

Static Function ViewDef()

	Local oView       := Nil
	Local oMdl        := FWLoadModel("NEGINADI")
	Local oStructCab  := FWFormStruct(2, "SZX" ) 
	Local cTitle      := "Dados da Negociação"
	
	oView := FWFormView():New()	
	oView:setModel(oMdl)
	
	oStructCab:setProperty("ZX_STATUS", MVC_VIEW_COMBOBOX, {"1=Inadimplente",;
															"2=Análise Financeira",;
															"3=Protesto/Serasa",;
															"4=Saldo de Pagamento",;
															"5=Notificação Extrajudicial",;
															"6=Jurídico",;
															"7=Ação de Cobrança",;
															"8=Seguros",;
															"9=Comercial/Operação",;
															"10=Intercompany",;
															"11=Aguardando baixa",;
															"12=PDD",;
															"13=Bloqueio da Prestação de Serviços",;
															"14=Pagamento Programado"})
	oStructCab:setProperty("ZX_HISTORI", MVC_VIEW_VIRTUAL, .T.)
	
	oView:addField("V_CABECALHO", oStructCab, "CABECALHO")
	
	oView:CreateHorizontalBox( 'MASTER', 100 )
	
	oView:SetOwnerView( 'V_CABECALHO', 'MASTER' )
	
	oView:setDescription(cTitle)
	
	oView:BAfterViewActivate := {|| Carrega() }
	
Return oView

Static Function Carrega()	

	Local oView
	Local oSructCab := oModel:getModel("CABECALHO")
	
	oSructCab:setValue("ZX_FILIAL"  , (cAliasSE1)->E1_FILIAL)
	oSructCab:setValue("ZX_PREFIXO" , (cAliasSE1)->E1_PREFIXO)
	oSructCab:setValue("ZX_NUM"   	, (cAliasSE1)->TITULO)
	oSructCab:setValue("ZX_PARCELA" , (cAliasSE1)->E1_PARCELA)
	oSructCab:setValue("ZX_TIPO"    , (cAliasSE1)->E1_TIPO)
	oSructCab:setValue("ZX_CLIENTE" , (cAliasSE1)->E1_CLIENTE)
	oSructCab:setValue("ZX_LOJA" 	, (cAliasSE1)->E1_LOJA)
	oSructCab:setValue("ZX_NOMECLI" , (cAliasSE1)->E1_NOMCLI)
	//oSructCab:setValue("ZX_NOMECLI" , (cAliasSE1)->A1_NREDUZ)
	oSructCab:setValue("ZX_EMISSAO" , (cAliasSE1)->E1_EMISSAO)
	oSructCab:setValue("ZX_VENCTO" 	, (cAliasSE1)->E1_VENCREA)
	oSructCab:setValue("ZX_STATUS" 	, "1")
	oSructCab:setValue("ZX_DTEMISS"	, dDatabase)
	oSructCab:setValue("ZX_HISTORI"	, buscaHistorico())
	oSructCab:setValue("ZX_USUARIO"	, RETCODUSR())
	
	oView := FWViewActive()
	oView:Refresh()

Return .T.

Static Function VldOK()
	
	Local lOK := .T.
	Local oStructCab := oModel:getModel("CABECALHO")
	
	If oStructCab:getValue("ZX_STATUS") == '2' .AND. empty(oStructCab:getValue("ZX_DTPAGTO"))
	//	MSGAlert("Data de pagamento deve ser informada, pois o status da negociação diz que há uma data prevista para pagamento! Verifique o campo 'Dt Pagamento' ")
	//	lOK := .F.
	EndIf
	
Return (lOK)

Static Function buscaHistorico()
	
	Local cCabec 	 := ""
	Local cCorpo 	 := ""
	Local cHistorico := ""
	Local cAlias	 := GetNextAlias()
	Local cQuery	 := ""
	Local nCnt		 := 0
	Local aArea		 := SZX->(GetArea())
	// HISTORICO DE TODAS AS PARCELAS DO TITULO POSICIONADO? OU APENAS A PARCELA POSICIONADA?
	cQuery := " SELECT R_E_C_N_O_ AS RECNO, ZX_DTEMISS, ZX_DTPAGTO, ZX_USUARIO "+cEOL
	cQuery += "  FROM "+RetSqlName("SZX")+" ZX "+cEOL
	cQuery += " WHERE ZX_FILIAL = '"+(cAliasSE1)->E1_FILIAL+"' "+cEOL
	
	cQuery += "   AND ZX_PREFIXO = '"+(cAliasSE1)->E1_PREFIXO+"' "+cEOL
	cQuery += "   AND ZX_NUM = '"+(cAliasSE1)->TITULO+"' "+cEOL
	cQuery += "   AND ZX_PARCELA = '"+(cAliasSE1)->E1_PARCELA+"' "+cEOL
	cQuery += "   AND ZX_TIPO = '"+(cAliasSE1)->E1_TIPO+"' "+cEOL
	
	cQuery += " AND ZX.D_E_L_E_T_ = ' ' "+cEOL
	
	TCQUERY cQuery NEW ALIAS &cAlias
	Count to nCnt
	TcSetField(cAlias,"ZX_DTEMISS","D")
	TcSetField(cAlias,"ZX_DTPAGTO","D")
	//TcSetField(cAlias,"ZX_NEGOCIA","C")
	If nCnt > 0
		(cAlias)->(dbGoTop())
		Do While (cAlias)->(!EOF())
				
				cCabec := "Data da Negociação: "+DTOC((cAlias)->ZX_DTEMISS)+cEOL
				cCabec += "Data Prevista de Pagto: "+DTOC((cAlias)->ZX_DTPAGTO)+cEOL+cEOL
				
				cHistorico += cCabec
				
				dbSelectArea("SZX")
				SZX->(dbGoTo((cAlias)->RECNO))
				cHistorico += SZX->ZX_NEGOCIA + cEOL + cEOL
				cHistorico += "Usuário: "+alltrim(USRRETNAME((cAlias)->ZX_USUARIO)) + cEOL
				cHistorico += replicate("=",78) + cEOL + cEOL
			(cAlias)->(dbSkip())
		EndDo
	EndIf
	
	(cAlias)->(dbCloseArea())
	
	RestArea(aArea)
	
Return (cHistorico)
