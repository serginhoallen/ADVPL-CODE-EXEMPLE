#Include 'Protheus.ch'

/*/{Protheus.doc} FB504FAT
Rotina para apresentar as views necessárias para monitorar as margens de lucro e contribuição.
Essa rotina terá 4 abas para apresentar as views para Faturamento por Vendedor, por Fabricante, por Produto e por Cliente
@type function
 
@author Everson da Costa Almeida
@since 22/05/2016
@version 1.0
@param nOpcao, numérico, Determina a view selecionada sendo: 1-Vendedor;2-Produto;3-Cliente;4-Fabricante
@param aParams, Array, Parametros para filtros de dados(tendo alteração no formato somente quando há loja na chave)
@param nTipo, numérico, flag para determinar se é gerencial ou analítico a busca dos dados
@return nil
/*/
User Function FB504FAT( nOpcao, aParams, nTipo )
	Local aFatSA3 := {}
	Local aFatSB1 := {}
	Local aFatSA1 := {}
	Local aFatSA2 := {}
	
	Default nOpcao := 1
		
	If nOpcao == 1
	
		Default aParams := { dDataBase, dDataBase, "", "ZZZZZZ" }
		
		FatVend( aFatSA3, aParams, nTipo )
		Return aFatSA3
	
	ElseIf nOpcao == 2
		
		Default aParams := { dDataBase, dDataBase, "", "ZZZZZZZZZZZZZZZ" }
		
		FatProd( aFatSB1, aParams, nTipo )
		Return aFatSB1
	
	ElseIf nOpcao == 3
		
		Default aParams := { dDataBase, dDataBase, "", "", "ZZZZZZ", "ZZ" }
		
		FatClie( aFatSA1, aParams, nTipo )
		Return aFatSA1
	
	ElseIf nOpcao == 4

		Default aParams := { dDataBase, dDataBase, "", "", "ZZZZZZ", "ZZ" }

		FatForn( aFatSA2, aParams, nTipo )
		Return aFatSA2	
	
	EndIf

Return

/*/{Protheus.doc} FatVend
Busca os itens faturados do VENDEDOR de acordo com os paramentos setados, como default será o dia database para todos os vendedores
@author Everson da Costa Almeida	
@since 23/05/2016
@version 1.0
@param aFatSA3, array, totais por vendedor
@param aParams, Array, Parametros para filtros de dados(tendo alteração no formato somente quando há loja na chave)
@param nTipo, numérico, flag para determinar se é gerencial ou analítico a busca dos dados
@return nil
/*/
Static Function FatVend( aFatSA3, aParams, nTipo )
	Private _dDataDe := aParams[1]
	Private _dDataAte := aParams[2]
	Private _cVendDe := aParams[3]
	Private _cVendAte := aParams[4]
		
	U_FB920FAT( aFatSA3, nTipo )
	
Return

/*/{Protheus.doc} FatProd
Busca os itens faturados do Produto de acordo com os paramentos setados, como default será o dia database para todos os Produtos
@author Everson da Costa Almeida	
@since 25/05/2016
@version 1.0
@param aFatSB1, array, totais por produto
@param aParams, Array, Parametros para filtros de dados(tendo alteração no formato somente quando há loja na chave)
@param nTipo, numérico, flag para determinar se é gerencial ou analítico a busca dos dados
@return nil
/*/
Static Function FatProd( aFatSB1, aParams, nTipo )
	Private _dDataDe := aParams[1]
	Private _dDataAte := aParams[2]
	Private _cProdDe := aParams[3]
	Private _cProdAte := aParams[4]
		
	U_FB921FAT( aFatSB1, nTipo )
	
Return

/*/{Protheus.doc} FatClie
Busca os itens faturados do VENDEDOR de acordo com os paramentos setados, como default será o dia database para todos os produtos
@author Everson da Costa Almeida	
@since 25/05/2016
@version 1.0
@param aFatSA1, array, totais por cliente
@param aParams, Array, Parametros para filtros de dados(tendo alteração no formato somente quando há loja na chave)
@param nTipo, numérico, flag para determinar se é gerencial ou analítico a busca dos dados
@return nil
/*/
Static Function FatClie( aFatSA1, aParams, nTipo )
	Private _dDataDe := aParams[1]
	Private _dDataAte := aParams[2]
	Private _cClieDe := aParams[3]
	Private _cLojaDe := aParams[4]
	Private _cClieAte := aParams[5]
	Private _cLojaAte := aParams[6]
		
	U_FB922FAT( aFatSA1, nTipo )
	
Return

/*/{Protheus.doc} FatForn
Busca os itens faturados do FORNECEDOR de acordo com os paramentos setados, como default será o dia database para todos os produtos
@author Everson da Costa Almeida	
@since 25/05/2016
@version 1.0
@param aFatSA1, array, totais por cliente
@param aParams, Array, Parametros para filtros de dados(tendo alteração no formato somente quando há loja na chave)
@param nTipo, numérico, flag para determinar se é gerencial ou analítico a busca dos dados
@return nil
/*/
Static Function FatForn( aFatSA2, aParams, nTipo )
	Private _dDataDe := aParams[1]
	Private _dDataAte := aParams[2]
	Private _cFornDe := aParams[3]
	Private _cLojaDe := aParams[4]
	Private _cFornAte := aParams[5]
	Private _cLojaAte := aParams[6]
		
	U_FB923FAT( aFatSA2, nTipo )
	
Return





