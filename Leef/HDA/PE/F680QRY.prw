#include 'totvs.ch'

/*/{Protheus.doc} F680QRY
Ponto de entrada para filtro de usario na query do relatorio Pedidos nao Entregue (MATR680).
Filtra os pedios do clientes vinculados ao vendedor ou gestor, baseado no código do cliente, 
fazendo consulta na tabela de cadastro de vendedores SA3.
@type function
@author totvs.servico
@since 13/09/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function F680QRY()

	Local _aArea := GetArea()
	Local cFiltSA1 := Nil
	
	dbSelectArea("SA3")
	//SA3->(dbSetOrder(7)) // A3_FILIAL + A3_CODUSR
	SA3->(dbOrderNickName("HDA_SA3"))  // A3_FILIAL + A3_CODUSR
	If SA3->(dbSeek(xFilial("SA3") +  __CUSERID ))
		
		cFiltSA1 := " C6_CLI + C6_LOJA IN ( "
		cFiltSA1 += " SELECT A1_COD + A1_LOJA "
		cFiltSA1 += " FROM "+ RetSQLName("SA1")+" SA1 "
		cFiltSA1 += " WHERE SA1.D_E_L_E_T_ = '' "
		
		//20180428 -Fernando Pagno de Lima -Sol. 5065
		//Adicionada nova opção de Representante Novo no teste
		//If SA3->A3_XTPVEND == '1' // Representante
		If SA3->A3_XTPVEND $ '1-4-5-6' // Representante ou Representante Novo
			cFiltSA1 += " AND A1_VEND = '"+ SA3->A3_COD +"' " 			
		ElseIf SA3->A3_XTPVEND == '2' // Gestor
			cFiltSA1 += " AND A1_HVEND2 = '"+ SA3->A3_COD +"' "
		EndIf
		cFiltSA1 += ") "  
				
	EndIf					
				
	RestArea(_aArea)

Return cFiltSA1