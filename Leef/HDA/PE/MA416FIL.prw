#include 'totvs.ch'

/*/{Protheus.doc} MA416FIL
Ponto de entrada antes da abertura do Browse da Aprovacao de Venda (MATA416).
Filtra os clientes vinculados ao vendedor ou gestor, baseado no código do cliente, fazendo consulta 
na tabela de cadastro de vendedores SA3.
@type function
@author totvs.servico
@since 13/09/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/User Function MA416FIL()

	Local _aArea := GetArea()
	Local cFiltSCJ := ""	
	
	dbSelectArea("SA3")
	//SA3->(dbSetOrder(7)) // A3_FILIAL + A3_CODUSR
	SA3->(dbOrderNickName("HDA_SA3"))  // A3_FILIAL + A3_CODUSR
	If SA3->(dbSeek(xFilial("SA3") +  __CUSERID ))
		
		//20180428 -Fernando Pagno de Lima -Sol. 5065
		//Adicionada nova opção de Representante Novo no teste
		//If SA3->A3_XTPVEND == '1' // Representante
		If SA3->A3_XTPVEND $ '1-4-5-6' // Representante ou Representante Novo
			cFiltSCJ := ' SCJ->CJ_XVEND1 == "'+ SA3->A3_COD +'" '
		ElseIf SA3->A3_XTPVEND == '2' // Gestor			
			cFiltSCJ := ' SCJ->CJ_XVEND2 == "'+ SA3->A3_COD +'" '
		EndIf
	EndIf	
	
	//alert(cFiltSCJ)	
		
	RestArea(_aArea)

Return cFiltSCJ