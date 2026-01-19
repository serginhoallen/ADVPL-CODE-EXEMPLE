
*+---------------------------------------------------------------------------+*
*|Fonte       | PE_F040GRCOM | Autor |   SOSYS  BUSINESS INSIGHT	         |*
*+------------+--------------------------------------------------------------+*
*|Data	      | 08/03/2022	                        		  				 |*
*+------------+--------------------------------------------------------------+*
*|Descricao   |                                                              |*
*|                Ponto de entrada depois da inclusao da FI2                 |*
*|                no contas a receber, rotina de tratamento para que         |*   
*|                o titulo nao seja alterado para uma data de vencimento     |* 
*|             maior que 90 dias                                             |*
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
*| Eduardo Vasconcelos    | 08/03/2021  |                                    |*
*|                                                                           |*
*+-------------------+-------------+-----------------------------------------+*

User function F040GRCOM


Local aItens := paramixb[1]
Local nDias := 0


    nDias := ABS(cTod(aItens[1][3]) - cTod(aItens[1][4]))

    If nDias > 90
        MsgStop("Boleto emitido a mais de 90 dias no banco. Favor realizar uma FAT para registrar um novo boleto.", "Erro")
        DBGoTo( FI2->(RECNO()) )
        DBDelete()
        DBCloseArea()

        DbSelectArea("SE1")
        DBGoTo( SE1->(RECNO()))
        RecLock("SE1", .F.)
            SE1->E1_VENCTO := cTod(aItens[1][3])
        MsUnlock()

    Endif

Return 
