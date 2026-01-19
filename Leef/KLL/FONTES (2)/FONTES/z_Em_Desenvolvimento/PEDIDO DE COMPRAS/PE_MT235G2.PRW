#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} MT235G2

EM QUE PONTO : Antes de processar a eliminação de cada Pedido de Compra, por residuo.

PARAMETROS ROTINA MATA235
mv_par01 - Percentual maximo                        
mv_par02 - Data de Emissao de:                      
mv_par03 - Data de Emissao ate:                     
mv_par04 - Pedido de  :                             
mv_par05 - Pedido ate :                             
mv_par06 - Produto de :                             
mv_par07 - Produto ate:                             
mv_par08 - Elimina residuo por: 1-Pedido 2-Aut.Entr. 3-Pedido e Autor. 4-Solicitacao
mv_par09 - Fornecedor de   :                        
mv_par10 - Fornecedor ate  :                        
mv_par11 - Data Entrega de :                        
mv_par12 - Data Entrega ate:                        
mv_par13 - Elimina SC com OP? 1-Sim  2-Nao          

@author  Rafael Scheibler
@since   04/10/2021
@version P12.1.25

@return
/*/

User Function MT235G2()

Local lRet      := .f.

IF MV_PAR08 == 1 //Pedido de Compra

    IF SC7->C7_DINICQ >= MV_PAR11 .AND. SC7->C7_DINICQ <= MV_PAR12
        lRet := .t.
    ENDIF

ENDIF
	          
Return lRet
