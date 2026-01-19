


User Function COM_001(cC7_NUM,cC7_FIL)

	Local aArea1   := GetArea()
	Local cFunBkp := FunName()
	Local oBrowse2 	:= Nil


	//Setando o nome da função, para a função customizada
	SetFunName("COM_001")

	//Instânciando FWMBrowse, setando a tabela, a descrição
	oBrowse2 := FWMBrowse():New()
	oBrowse2:SetAlias("SC7")
	oBrowse2:SetDescription("PEDIDOS DE COMPRA COM PRINCIPAL")
	//Adicionando legendas (alguns exemplos - PINK, WHITE, GRAY, YELLOW, ORANGE, BLACK, BLUE)
	//  oBrowse:AddLegend( "SC7->C7_QUANT > '0'", "GREEN",  "PEDIDO PRICICIPAL COM SALDO" )
	// oBrowse:AddLegend( "SC7->C7_QUANT <= '0'", "RED",    "PEDIDO PRICICIPAL SEM SALDO" )
	//Filtrando os dados
	oBrowse2:SetFilterDefault("SC7->C7_NUM = '"+cC7_NUM + "'.AND. C7_FILIAL='" + cC7_FIL + "'" )

	//Ativando a navegação
	oBrowse2:Activate()

	//Voltando o nome da função
	SetFunName(cFunBkp)

	RestArea(aArea1)
Return Nil



Static Function MenuDef()
	Local aArea		:= GetArea()
	Local aRotina 	:= {}
	Local aRotina1 := {}

	AADD(aRotina, {"Visualizar"			, " Eval(bVis)"			, 0, 1, 0, .T. })
    AADD(aRotina1, {"Legenda"			, "U_EXEM992L"		, 0,11, 0, Nil })
Return( aRotina )