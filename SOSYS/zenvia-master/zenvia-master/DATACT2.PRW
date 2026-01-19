*+---------------------------------------------------------------------------+*
*|Fonte       | LAYOUTNFTS | Autor |    SOSYS  BUSINESS INSIGHT	             |*
*+------------+--------------------------------------------------------------+*
*|Data	      | 08/08/2022	                        		  				 |*
*+------------+--------------------------------------------------------------+*
*|Descricao   |                                                              |*
*|            |   Atualizar datas vazias da CT2                              |* 
*+------------+--------------------------------------------------------------+*
*|Solicitante | ZENVIA                                                       |*
*+------------+--------------------------------------------------------------+*
*|Arquivos    |	                                                             |*
*+------------+--------------------------------------------------------------+*
*|	ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL   		                 |*
*+---------------------------------------------------------------------------+*
*| Programador	     |	Data	   |		Funcao e Descricao               |*
*+-------------------+-------------+-----------------------------------------+*
*| Eduardo Vasconcelos    |  08/08/2022 |  Correcao query                    |*
*|                                                                           |*
*+-------------------+-------------+-----------------------------------------+*



User Function DataCT2()


Local cSql    := ""
Local nErro   := 0


    If Select("T_CT2") > 0
      T_CT2->( dbCloseArea() )
    EndIf

    Conout("Executando Query para verificar data vazia CT2")

    cSQL := "SELECT CT2_KEY FROM "+ RetSqlName("CT2")
    cSQL +=	" WHERE CT2_DATA = '' "

    conout(cSQL)

    cSql := ChangeQuery( cSql )
    DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_CT2", .T., .T. )
            
    If T_CT2->( EOF() )
        conout("Nao existem datas vazias na CT2.")
        Return(.T.)
    else
        conout("Foram encontrados datas vazias, iniciando alteracoes")          
        Begin Transaction
            cSQL :=" Update " + RetSqlName("CT2010") 
            cSQL +=" SET CT2_DATA = E5_DATA "
            cSQL +=" from CT2010 CT2 "
            cSQL +=" INNER JOIN SE5010 SE5  ON  "
            cSQL +=" E5_FILIAL = SUBSTRING(CT2_KEY,1,2) AND "
            cSQL +=" E5_PREFIXO = SUBSTRING(CT2_KEY,7,3) AND " 
            cSQL +=" E5_NUMERO = SUBSTRING(CT2_KEY,10,9) AND "
            cSQL +=" E5_TIPO = SUBSTRING(CT2_KEY,21,3)  "
            cSQL +=" WHERE CT2_DATA = '' "

        nErro := TcSqlExec(cSQL)

        If nErro != 0
            conout("Erro na execução da query de atualizacao: "+ TCSQLError())
            DisarmTransaction()

            
        Else
            conout("Datas atualizadas com sucesso")
        Endif

        End Transaction
    ENDIF

Return 
