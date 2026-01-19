*******************************************************************************
*+---------------------------------------------------------------------------+*
*|Fonte       | CTBNFS | Autor |    SOSYS  BUSINESS INSIGHT	                 |*
*+------------+--------------------------------------------------------------+*
*|Data	      | 21/09/2021	                        		  				 |*
*+------------+--------------------------------------------------------------+*
*|Descricao   |  Ponto de entrada alteracao da query de otimizacao           |* 
*|                    Contabilização offline doc. de saida                   |*   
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

User Function CTBNFS()



    If CT2->CT2_DOC <> "000001" //na primeira chamada do ponto de entrada ele posiciona no primeiro registro

        /*cQuery := " SELECT CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_LINHA, CT2_ORIGEM, " 
        cQuery += " CT2_CODCLI, R_E_C_N_O_, CT2_DOC, SUBSTRING(CT2_KEY, 19, 6) AS CLIENTE FROM " +RetSqlName("CT2")
        cQuery += " WHERE D_E_L_E_T_ <> '*'  "
        cQuery += " AND CT2_DATA = '"+DTOS(CT2->CT2_DATA)+ "'"
        cQuery += " AND CT2_FILIAL = '"+ CT2->CT2_FILIAL + "'"
        cQuery += " AND CT2_LOTE = '"+CT2->CT2_LOTE+ "'"
        cQuery += " AND CT2_SBLOTE = '"+ CT2->CT2_SBLOTE+ "'"
        cQuery += " AND CT2_ROTINA = 'CTBANFS' "


        If Select("TMP") > 0
            TMP->( dbCloseArea() )
        EndIf

        DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TMP", .F., .T.)

        DbSelectArea("TMP")
        if TMP->(!Eof()) 
            If "FAT 610" $ TMP->CT2_ORIGEM 

                While TMP->(!Eof())
                    CT2->(DBGOTO(TMP->R_E_C_N_O_))
                    RecLock("CT2", .F.)	
                    CT2->CT2_CODCLI := TMP->CLIENTE
                    MsUnLock()
                    TMP->(DBSKIP())
                                    
                End   

            Endif
           
        Endif

        TMP->( dbCloseArea() )
        */
        Begin Transaction
            cQry := "UPDATE CT2 SET CT2.CT2_CODCLI = SUBSTRING(CT2.CT2_KEY, 19, 6)"

            cQry += " FROM "+ RetSqlName("CT2") + " AS CT2 "
            cQry += " WHERE "
            cQry += " CT2.D_E_L_E_T_ = '' AND "
            cQry += " CT2.CT2_FILIAL = '"+ xFilial('CT2') + "' AND "
            cQry += " CT2.CT2_CODCLI = '' AND "
            cQry += " CT2.CT2_LP = '610' AND "
            cQry += " CT2.CT2_DATA >= '"+DTOS(CT2->CT2_DATA) +"' AND "
            cQry += " CT2.CT2_DC != '4' "

            nErro := TcSqlExec(cQry)

            //Se houve erro, mostra a mensagem e cancela a transação
            If nErro != 0
                conout("Erro na execução da query: "+TcSqlError())
                DisarmTransaction()
            EndIf
        End Transaction

    Endif 



Return(PARAMIXB)
