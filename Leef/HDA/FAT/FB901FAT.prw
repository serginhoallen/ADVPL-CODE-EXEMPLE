#Include 'Protheus.ch'

/*/{Protheus.doc} FB901FAT
Rotina genérica para consulta de preço da tabela de preços.
@type function
@author Everson da Costa Almeida
@since 18/08/2016
@version 1.0
@param cCliente, character, Codigo do cliente
@param cLoja, character, Loja do cliente
@param cProduto, character, Codigo do produto
@param cTabela, character, Codigo da tabela de preços
@return nPrecoDA1, Preco da tabela de precos
@example
U_FB901FAT( M->CJ_CLIENTE, M->CJ_LOJA, cProduto, M->CJ_TABELA )
@see FB101FAT.PRW
@todo  
Verificar com analista sobre posicionamento no preço correto da tabela de preços(REGRAS) - Everson 20/08/2016.
	Foi definido que seria usado os campos referentes ao Preço de Lista.
/*/
User Function FB901FAT( cCliente, cLoja, cProduto, cTabela )
	Local aArea := GetArea()
	Local nPrecoDA1 := 0 
	
	dbSelectArea( "DA0" )
	DA0->( dbSetOrder( 1 ) )
	
	dbSelectArea( "DA1" )
	DA1->( dbSetOrder( 1 ) )

	dbSelectArea( "SA1" )	
	SA1->( dbSetOrder( 1 ) )
	
	SA1->( MsSeek( xFilial( "SA1" ) + cCliente + cLoja ) )
	  	
	If DA0->( MsSeek( xFilial( "DA0" ) + cTabela ) )	
		If DA1->( MsSeek( xFilial( "DA1" ) + cTabela + cProduto) )		
			While !DA1->( EoF() ) .AND. DA1->( DA1_FILIAL + DA1_CODTAB ) == xFilial( "DA1" ) + cTabela								
				//verificar com analista necessidade de novas regras <>
				If DA1->DA1_CODPRO == cProduto					
					If DA1->DA1_ESTADO == SA1->A1_EST					
						nPrecoDA1 := DA1->DA1_PRCVEN						
						EXIT					
					ElseIf Empty( DA1->DA1_ESTADO )//quando tiver um estado vazio, indica que qualquer estado não contido nessa tabela poderá usar esse preço					
						nPrecoDA1 := DA1->DA1_PRCVEN					
					Endif				
				Endif				
				DA1->( dbSkip() )				
			End				
		Endif	
	Endif	
	
	RestArea( aArea )
	
Return nPrecoDA1

