#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} TK271NCPY
PE chamado na opção Copiar de um atendimento, e é usado para que não copie alguns campos tanto do cabeçalho como nos itens do atendimento.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 14/05/2021
@return array, Lista de campos que não pode ser copiados.
/*/
User Function TK271NCPY()

    Local aCampos := {}

    AADD( aCampos, "UA_APROV" )
    AADD( aCampos, "UA_DTAPROV" )
    AADD( aCampos, "UA_HRAPROV" )

Return( aCampos )
