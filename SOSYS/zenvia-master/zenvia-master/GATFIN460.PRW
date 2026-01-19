*******************************************************************************
*+---------------------------------------------------------------------------+*
*|Fonte       | GATFIN460 | Autor |    SOSYS  BUSINESS INSIGHT	             |*
*+------------+--------------------------------------------------------------+*
*|Data	      | 19/10/2021	                        		  				 |*
*+------------+--------------------------------------------------------------+*
*|Descricao   |  Gatilho para preencher Juros e multa na SE1                 |*
*|                    durante liquidação                                     |*    
*+------------+--------------------------------------------------------------+*
*|Solicitante | ZENVIA                                                       |*
*+------------+--------------------------------------------------------------+*
*|Arquivos    |	                                                             |*
*+------------+--------------------------------------------------------------+*
*|	ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL   		                 |*
*+---------------------------------------------------------------------------+*
*| Programador	          |	Data	    |		Funcao e Descricao           |*
*+-------------------+-------------+-----------------------------------------+*
*| Eduardo Vasconcelos    | 19/10/2021  |      Criacao do gatilho onde é     |*
*|                                              chamado nos campos:FO0_VLJUR |*
*|                                                        FO0_VLMULT         |*
*+-------------------+-------------+-----------------------------------------+*


#Include "Totvs.ch"
#Include "rwmake.ch"


USER FUNCTION GATFIN460(nValJur,nValMult)

    Local aArea := GetArea()

    RecLock("SE1",.F.)
		SE1->E1_ZENJUR		:= nValJur
        SE1->E1_ZENMULT     := nValMult
    MsUnLock()

    RestArea(aArea)

Return
