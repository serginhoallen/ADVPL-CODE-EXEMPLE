#INCLUDE "Protheus.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "rwmake.ch"

/*/{Protheus.doc} MT120BRW
Define Array contendo as Rotinas a executar do programa 

1. Nome a aparecer no cabecalho                             
2. Nome da Rotina associada                                 
3. Usado pela rotina                                        
4. Tipo de Transa‡„o a ser efetuada                         
    1 - Pesquisa e Posiciona em um Banco de Dados            
    2 - Simplesmente Mostra os Campos                        
    3 - Inclui registros no Bancos de Dados                  
    4 - Altera o registro corrente                           
    5 - Remove o registro corrente do Banco de Dados         
    6 - Altera determinados campos sem incluir novos Regs     

@author  Rafael Scheibler
@since   04/10/2021
@version P12.1.25

@return
/*/

User Function MT120BRW()
    
    IF FindFunction("U_xMT120DT") .AND. RetCodUsr() $ GETMV("ES_USRAPCD")
        AADD(aRotina,{"Altera Datas (F10)" ,"U_xMT120DT()",0,4})
        SetKey( VK_F10, { || U_xMT120DT() } )
    ENDIF

Return 
