*+---------------------------------------------------------------------------+*
*|Fonte       | MT103BROW | Autor |    SOSYS  BUSINESS INSIGHT	             |*
*+------------+--------------------------------------------------------------+*
*|Data	      | 19/08/2021	                        		  				 |*
*+------------+--------------------------------------------------------------+*
*|Descricao   | Executado antes da execução do browse                        |*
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
*| Eduardo Vasconcelos    | 27/08/2021  |      Tratamento para nao bloquear  |*
*|                                          no  calendario contabil antes de |*
*|                                                      classificar          |*
*+-------------------+-------------+-----------------------------------------+*



#include 'protheus.ch'
#include 'parmtype.ch'
#include "TOPCONN.CH"


User Function M103BROW()

Local cMes      := IIF(Month(dDatabase)<10,"0"+cvaltochar(Month(dDatabase)),cvaltochar(Month(dDatabase)))
Local cAno      := cvaltochar(Year(dDatabase))
Local cSql      := "" 

    cSql := "SELECT F1_DOC,F1_SERIE, F1_FORNECE, F1_LOJA, F1_TIPO, F1_DTDIGIT FROM "+RETSQLNAME('SF1')+" "
    cSql += " WHERE  F1_STATUS = '' "
    cSql += " AND (F1_STATCON in ('1','4') OR F1_STATCON = '') "
    cSql += " AND D_E_L_E_T_ = ' ' "
    cSql += " AND F1_FILIAL ='"+xFilial("SF1")+"'"

    if select ('TMP1') > 0
        TMP1->(DbcloseArea())
    endif

    TCQUERY (cSql) ALIAS TMP1 NEW

    While !TMP1->(eof())

        DbSelectArea("SF1")
        DbSetOrder(1)
        If DbSeek(xFilial("SF1")+TMP1->F1_DOC+TMP1->F1_SERIE+TMP1->F1_FORNECE+TMP1->F1_LOJA+TMP1->F1_TIPO)
            RecLock("SF1", .F.)
            SF1->F1_DTDIGIT := dDatabase
            MsUnLock()
        EndIf

       
        //verificar todos os itens
        cSql := "SELECT D1_FILIAL, D1_COD, D1_DOC,D1_SERIE, D1_FORNECE, D1_LOJA, D1_ITEM FROM "+RETSQLNAME('SD1')+" "
        cSql += " WHERE  D1_DOC = '"+TMP1->F1_DOC+"'"
        cSql += " AND  D1_SERIE = '"+TMP1->F1_SERIE+"'"
        cSql += " AND  D1_FORNECE = '"+TMP1->F1_FORNECE+"'"
        cSql += " AND  D1_LOJA = '"+TMP1->F1_LOJA+"'"
        cSql += " AND  D1_TIPO ='"+TMP1->F1_TIPO+"'"
        cSql += " AND  D1_FILIAL ='"+xFilial("SD1")+"'"
        cSql += " AND  D_E_L_E_T_ = ' ' "

        if select ('TMP2') > 0
            TMP2->(DbcloseArea())
        endif

        TCQUERY (cSql) ALIAS TMP2 NEW

        While !TMP2->(eof())
            SD1->(DbSetOrder(1))
            IF SD1->(DbSeek(xFilial("SD1")+TMP2->D1_DOC+TMP2->D1_SERIE+TMP2->D1_FORNECE+TMP2->D1_LOJA+TMP2->D1_COD+TMP2->D1_ITEM))
                if !SD1->(eof())
                    RecLock("SD1", .F.)
                    SD1->D1_DTDIGIT := dDatabase
                    MsUnLock()
                Endif
            endif
            TMP2->(dbskip())
        end

        TMP1->(dbskip())
    End




Return
