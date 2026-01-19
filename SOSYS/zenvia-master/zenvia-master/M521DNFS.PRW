*******************************************************************************
*+---------------------------------------------------------------------------+*
*|Fonte       | M521DNFS | Autor |    SOSYS  BUSINESS INSIGHT	             |*
*+------------+--------------------------------------------------------------+*
*|Data	      | 21/09/2021	                        		  				 |*
*+------------+--------------------------------------------------------------+*
*|Descricao   |  O ponto de entrada M521DNFS existente na função MaDelNfs    |*
*|               será disparado após o fechamento dos lançamentos contábeis  |*  
*|            onde o retorno deverá ser uma variável lógica                  |*   
*|                                                                           |*
*+------------+--------------------------------------------------------------+*
*|Solicitante | ZENVIA                                                       |*
*+------------+--------------------------------------------------------------+*
*|Arquivos    |	                                                             |*
*+------------+--------------------------------------------------------------+*
*|	ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL   		                 |*
*+---------------------------------------------------------------------------+*
*| Programador	          |	Data	    |		Funcao e Descricao           |*
*+-------------------+-------------+-----------------------------------------+*
*| Eduardo Vasconcelos    | 21/09/2021  |  Preencher o campo CT2_CODCLI      |*
*|                                            na Contabilização              |*
*+-------------------+-------------+-----------------------------------------+*



#include "rwmake.ch"
#INCLUDE "Protheus.Ch"
#INCLUDE "topconn.ch"
#include "TOTVS.CH"

user function M521DNFS()

    Local cFilial    := CT2->CT2_FILIAL
    Local dData      := CT2->CT2_DATA
    Local cLote      := CT2->CT2_LOTE
    Local cSubLote   := CT2->CT2_SBLOTE
    Local cDoc       := CT2->CT2_DOC
    Local lRet       := .T.


    If "FAT 630" $ CT2->CT2_ORIGEM 
        dbselectarea("CT2")
        If CT2->(DbSeek(cFilial+DTOS(dData)+cLote+cSubLote+cDoc))
            While CT2->(!Eof()) .AND. cFilial = CT2->CT2_FILIAL .AND. dData = CT2->CT2_DATA .and.;
                cLote      = CT2->CT2_LOTE .AND. cSubLote   = CT2->CT2_SBLOTE .AND. cDoc       = CT2->CT2_DOC

                RecLock("CT2", .F.)	
                CT2->CT2_CODCLI = SF2->F2_CLIENTE
                MsUnLock()
                CT2->(DBSKIP())
                
            End
        endif
    endif

return lRet
