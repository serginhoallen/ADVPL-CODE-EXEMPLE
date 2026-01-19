// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : FB904FAT
// Função   : FB904FAT
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 13/07/2015
// Autor    | Everson da Costa Almeida
// Descrição| Processa e retorna status da validação do bloqueio de preço mínimo e margem de lucro
// ---------------------------------------------------------------------------------------------------------------------------------------------------
#Include "Protheus.ch"
User Function FB904FAT()
	Local cRet := ""
	Local cProduto := ""
	Local nLucro := 0
	Local nPreco := 0
	Local aAreaSC6 := GetArea()
	If ALTERA .OR. ( !ALTERA .AND. !INCLUI )
	
		cProduto := SC6->C6_PRODUTO
		nLucro := SC6->C6_MPLUCRO
		nPreco := SC6->C6_PRCVEN		
	
	ElseIf INCLUI
	
		cProduto := GDFIELDGET('C6_PRODUTO', N)
		nLucro := GDFIELDGET('C6_MPLUCRO', N)
		nPreco := GDFIELDGET('C6_PRCVEN', N)
	Endif
	
	dbSelectArea( "SB1" )
	SB1->( dbSetOrder( 1 ) )
	
	If !Empty( cProduto )
	
		If SB1->( MsSeek( xFilial( "SB1" ) + cProduto ) )
	
			If nLucro < 0
		
				cRet := "M"
			
			Else
		
				cRet := ""
		
			Endif
	
			If SB1->B1_MPRCMIN > 0
			
				If nPreco < SB1->B1_MPRCMIN
				
					If !Empty( cRet )
				
						cRet += "\P"
				
					Else
					
						cRet := "P"
				
					Endif
			
				Endif
		
			Endif
	
		Endif
	
	Endif
	
	// -- adicionado por alisson r. teles em 6 de set de 2016
	
	If ALTERA .OR. ( !ALTERA .AND. !INCLUI )
		//reclock('SC6',.F.)
		//SC6->C6_MFLAGMP := cRet
		//msunlock()
	
	ElseIf INCLUI
	
		//GDFieldPut( 'C6_MFLAGMP', cRet )	
	
	Endif
	
	
	RestArea( aAreaSC6 )
	
Return cRet

