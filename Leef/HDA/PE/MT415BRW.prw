#include 'totvs.ch'

/*/{Protheus.doc} MT415BRW
Ponto de entrada antes da abertura do Browse do Orcamento de Venda (MATA415).
Filtra os clientes vinculados ao vendedor ou gestor, baseado no código do cliente, fazendo consulta 
na tabela de cadastro de vendedores SA3.
@type function
@author Bruno Silva - TRS
@since 12/09/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function MT415BRW()

	Local _aArea := GetArea()
	Local cFiltOrc := ""	
	
	dbSelectArea("SA3")
	SA3->(dbSetOrder(7)) // A3_FILIAL + A3_CODUSR
	If SA3->(dbSeek(xFilial("SA3") +  __CUSERID ))
		
		//20180428 -Fernando Pagno de Lima -Sol. 5065
		//Adicionada nova opção de Representante Novo no teste
		//If SA3->A3_XTPVEND == '1' // Representante
		If SA3->A3_XTPVEND $ '1-4-5-6' // Representante ou Representante Novo
			cFiltOrc := ' SCJ->CJ_XVEND1 == "'+ SA3->A3_COD +'" '
		ElseIf SA3->A3_XTPVEND == '2' // Gestor			
			cFiltOrc := ' SCJ->CJ_XVEND2 == "'+ SA3->A3_COD +'" '
		EndIf
	EndIf	
	
	//alert(cFiltOrc)	
		
	RestArea(_aArea)

Return cFiltOrc


