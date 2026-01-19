#Include "Protheus.ch"

/*/{Protheus.doc} MTA103MNU
// Ponto de entrada utilizado pelo importador da ConexãoNF-e para criar botões no documento de entrada, para visualizar
a carta de correção vinculada ao documento e também consultar o documento direto no portal.
@author ConexãoNF-e
@since 02/03/2022
@version 1.0
@return Nil, Nulo
@see (https://atendimento.conexaonfe.com.br/kb/)
/*/
User Function MTA103MNU()

    //If
    //	Regra existente
    //	[...]
    //EndIf

    // Ponto de chamada ConexãoNF-e sempre como última instrução.
    U_GTPE010()

Return Nil
