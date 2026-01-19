#include "rwmake.ch"
#include "Topconn.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"
#include "fileio.ch"
#include "protheus.ch"

/*/{Protheus.doc} nomeFunction
    (FtNRunFlCx- Permite executar ou não o processamento de Fluxo de caixa, ao incluir um pedido de venda.)
    erro - FTJOBPVCF(291   ): Cash flow for sales order
    
    @type  Function
    @author user
    @since 09/12/2022
    @version version
    @param param_name, param_type, param_descr
    @return return_var, return_type, return_description
    @example
    (examples)
    @see (links_or_references)
    /*/
User Function FtNRunFlCx()
    return_var := .F.
Return return_var
