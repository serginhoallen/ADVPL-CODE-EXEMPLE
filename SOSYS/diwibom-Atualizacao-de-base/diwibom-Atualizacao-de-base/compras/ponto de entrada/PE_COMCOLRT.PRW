#INCLUDE "TOTVS.CH"

/*/{Protheus.doc} COMCOLRT
description
@type function
@version  
@author LSSOUZA
@since 17/11/2022
@return variant, return_description
/*/
User Function COMCOLRT()
Local aRotina := PARAMIXB[1]

    // ----------- Elementos contidos por dimensao ------------
    // 1. Nome a aparecer no cabecalho                           
    // 2. Nome da Rotina associada                                
    // 3. Usado pela rotina                                       
    // 4. Tipo de Transacao a ser efetuada                        
    //    1 - Pesquisa e Posiciona em um Banco de Dados           
    //    2 - Simplesmente Mostra os Campos                       
    //    3 - Inclui registros no Bancos de Dados                 
    //    4 - Altera o registro corrente                          
    //    5 - Remove o registro corrente do Banco de Dados        
    //    6 - Altera determinados campos sem incluir novos Regs
    AAdd( aRotina, { "Amarracao Produto x Fornecedor", "U_DWMATA061( aRotina )", 0, 4, 0, NIL } )

Return aRotina


User Function DWMATA061( aRotina)
Local aBkpRot := aRotina

    aRotina := ""
    SetFunName( "MATA061" )
    MATA061()
    SetFunName( "COMCOLRT" )

Return aBkpRot

