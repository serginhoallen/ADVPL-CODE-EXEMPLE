
*+---------------------------------------------------------------------------+*
*|Fonte       | MT103NFE | Autor |    SOSYS  BUSINESS INSIGHT	             |*
*+------------+--------------------------------------------------------------+*
*|Data	      | 19/08/2021	                        		  				 |*
*+------------+--------------------------------------------------------------+*
*|Descricao   | Ao acessar uma das opcoes da NFE                             |*
*|              (2=Visualiza/ 3=Incluir/ 4=Classificar/ 5=Excluir)           |*   
*|                                                                           |*
*+------------+--------------------------------------------------------------+*
*|Solicitante | ZENVIA                                                       |*
*+------------+--------------------------------------------------------------+*
*|Arquivos    |	                                                             |*
*+------------+--------------------------------------------------------------+*
*|	ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL   		                 |*
*+---------------------------------------------------------------------------+*
*| Programador	     |	Data	   |		Funcao e Descricao               |*
*+-------------------+-------------+-----------------------------------------+*
*| Eduardo Vasconcelos    | 27/08/2021  |  Antes de classificar a nota       |*
*|                                            Mudar os campos F1_DTDIGIT E   |*
*|                                             D1_DTDIGIT Para Database      |*
*+-------------------+-------------+-----------------------------------------+*



#include 'protheus.ch'
#include 'parmtype.ch'
#include "TOPCONN.CH"


User Function MT103NFE()


Local nOpcao := ParamIxB
Local lRet   := .T.
Local cSql   := ""


    if nOpcao == 4 //classifica sempre com DTDIGIT com a database
        If SF1->F1_DTDIGIT <> dDatabase
            If DbSeek(xFilial("SF1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_TIPO)
                RecLock("SF1", .F.)
                SF1->F1_DTDIGIT := dDatabase
                MsUnLock()
            EndIf

            cSql := "SELECT D1_FILIAL, D1_COD, D1_DOC,D1_SERIE, D1_FORNECE, D1_LOJA, D1_ITEM, D1_DTDIGIT FROM "+RETSQLNAME('SD1')+" "
            cSql += " WHERE  D1_DOC = '"+SF1->F1_DOC+"'"
            cSql += " AND  D1_SERIE = '"+SF1->F1_SERIE+"'"
            cSql += " AND  D1_FORNECE = '"+SF1->F1_FORNECE+"'"
            cSql += " AND  D1_LOJA = '"+SF1->F1_LOJA+"'"
            cSql += " AND  D1_TIPO ='"+SF1->F1_TIPO+"'"
            cSql += " AND  D1_FILIAL ='"+xFilial("SD1")+"'"
            cSql += " AND  D_E_L_E_T_ = ' ' "

            if select ('TMP') > 0
                TMP->(DbcloseArea())
            endif

            TCQUERY (cSql) ALIAS TMP NEW

            While !TMP->(eof())
                if TMP->D1_DTDIGIT <> DTOS(dDatabase) 
                    SD1->(DbSetOrder(1))
                        IF SD1->(DbSeek(xFilial("SD1")+TMP->D1_DOC+TMP->D1_SERIE+TMP->D1_FORNECE+TMP->D1_LOJA+TMP->D1_COD+TMP->D1_ITEM))
                        RecLock("SD1", .F.)
                        SD1->D1_DTDIGIT := dDatabase
                        MsUnLock()
                    EndIf
                endif
                TMP->(dbskip())
            End
        endif

    Endif







Return lRet
