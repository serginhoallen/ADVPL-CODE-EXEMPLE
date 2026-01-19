/*/{Protheus.doc} MT116AGR
// Ponto de entrada utilizado pelo importador da ConexãoNF-e após a inclusão ou exclusão de CTE pelo MATA116
@author ConexãoNF-e
@since 09/05/2024
@version 1.0
@return Nil, Nulo
@see (https://atendimento.conexaonfe.com.br/kb/)
/*/

User Function MT116AGR()
    
    //If
	//	Regra existente
	//	[...]
	//EndIf

    // Ponto de chamada ConexãoNF-e sempre como última instrução.
    U_GTPE021()

Return
