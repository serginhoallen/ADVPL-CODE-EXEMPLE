#include 'totvs.ch'

/*/{Protheus.doc} M020INC
Ponto de Entrada para complementar a inclusão no cadastro do Fornecedor.
Adiciona registro na tabela CTD, referente ao fornecedor.
@type function
@author TOTVS RS - Bruno Silva
@since 29/04/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function M020INC
	
	Local _aArea := GetArea()
		
	// Cria registro na tabela CTD
	U_CriaCTD(cEmpAnt ,SA2->A2_COD, SA2->A2_NOME ,"SA2")	
	
	RestArea(_aArea)
	
Return
