// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Gestão de Contratos
// Fonte    : FB902GCT
// Função   : FB902GCT
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 14/12/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| 
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | 
//    2     | 
//    3     | 
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
#Include "Protheus.ch"
#Include "TopConn.ch"

User Function FB902GCT()     
   //Localizado na função cn120GrvPed, responsável pelo Encerramento da Medição do Contrato. 
   //Este ponto de entrada é executado após gerar a rotina automática do Pedido de Vendas ou Pedido de Compras.
	Local cQuery := ""
	Local nValor := 0
	Local nValorDesc := 0
	Local aAux := {}
	Local aArea := GetArea()
	Local cNumMed := CNE->CNE_NUMMED 
	
	dbSelectArea( "CNQ" )
	CNQ->( dbSetOrder( 1 ) )
	
	CNE->( dbSetOrder( 4 ) )
	
	SC6->( dbGoTop() )

	// -- posiciona no primeiro item do pedido de venda recem criado
	SC6->( MsSeek( xFilial( "SC5" ) + SC5->C5_NUM ) )
	

	While SC6->(!EOF()) .and. SC6->C6_FILIAL + SC6->C6_NUM == xFilial( "SC6" ) + SC5->C5_NUM
		
		CNE->( MsSeek( xFilial( "CNE" ) + cNumMed ) ) //para posicionar no mesmo produto e pegar o valor total
		While !CNE->( EOF() ) .AND. CNE->( CNE_FILIAL + CNE_NUMMED ) == xFilial( "CNE" ) + cNumMed
		
			If CNE->CNE_PRODUT == SC6->C6_PRODUTO
			
				Exit
			
			Endif
		
			CNE->( dbSkip() )
		
		End
		
		
		//If CNE->CNE_PRODUT == SC6->C6_PRODUTO
		
		//itens da medição
		cQuery := "SELECT * FROM CNE010 CNE WHERE CNE.D_E_L_E_T_ = '' AND CNE.CNE_FILIAL = '" + xFilial( "CNE" ) + "' AND CNE.CNE_NUMMED = '" + CNE->CNE_NUMMED + "' AND CNE.CNE_QUANT > 0"
		aAux := U_QRY2ARRAY( cQuery )
		
		//medição X descontos
		If CNQ->( MsSeek( xFilial( "CNQ" ) + CNE->CNE_NUMMED ) )
		
			nValor := 0
		
			While !CNQ->( EOF() ) .AND. CNQ->( CNQ_FILIAL + CNQ_NUMMED ) ==  xFilial( "CNQ" ) + CNE->CNE_NUMMED
		
				nValor += CNQ->CNQ_MVALOR

				CNQ->( dbSkip() )
		
			End
	
		Endif
	
		If nValor > 0
	
			nValorDesc := nValor / Len( aAux )
			
		Endif
	
		RecLock( "SC6", .F. )
		
		SC6->C6_VALDESC := nValorDesc
		SC6->C6_DESCONT := Iif( nValor == 0, SC6->C6_DESCONT, ( nValorDesc * 100 ) / CNE->CNE_VLTOT )
		SC6->C6_VALOR := SC6->C6_VALOR - nValorDesc
		SC6->C6_PRCVEN := SC6->C6_PRCVEN - Iif( nValorDesc == 0, 0, ( SC6->C6_PRCVEN * nValorDesc ) / 100 )
	
		SC6->( MsUnlock() )
		
		nLucro  := U_FB904TMK( "FB902GCT", "1", 1, SC6->C6_PRODUTO, SC6->C6_PRCVEN, SC6->C6_QTDVEN, SC6->C6_TES, MsDate(), CND->CND_CLIENT, CND->CND_LOJACL )
		nSocial := U_FB904TMK( "FB902GCT", "2", 1, SC6->C6_PRODUTO, SC6->C6_PRCVEN, SC6->C6_QTDVEN, SC6->C6_TES, MsDate(), CND->CND_CLIENT, CND->CND_LOJACL )
		nSocial2:= U_FB904TMK( "FB902GCT", "3", 1, SC6->C6_PRODUTO, SC6->C6_PRCVEN, SC6->C6_QTDVEN, SC6->C6_TES, MsDate(), CND->CND_CLIENT, CND->CND_LOJACL )
		//nJf     := U_FB904TMK( "FB902GCT", "4", 1, SC6->C6_PRODUTO, SC6->C6_PRCVEN, SC6->C6_QTDVEN, SC6->C6_TES, msdate(), cnd->CND_CLIENT, CND->CND_LOJACL ) // machado 26/12/19		
		
		//antes de chamar essa rotina é necessário posicionar no registro da SC6
		U_FB210FAT( nLucro, nSocial,nSocial2 )
				
		SC6->( dbSkip() )
	
	End
	
	RestArea( aArea )

Return

