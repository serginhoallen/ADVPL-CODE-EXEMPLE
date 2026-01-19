#Include "Protheus.ch"


User Function MT103FIM() 
    Local nOpcao := PARAMIXB[1]   // Opção Escolhida pelo usuario no aRotina 
    Local nConfirma := PARAMIXB[2]   // Se o usuario confirmou a operação de gravação da NFECODIGO DE APLICAÇÃO DO USUARIO
    
    //conout("-----MT103FIM - " + SF1->F1_CHVNFE + " / " + cValToChar(nOpcao),  cValToChar(nConfirma))

    If nOpcao == 4 .And. nConfirma == 1
        liberarEstoqueSpark(SF1->F1_CHVNFE)
    EndIf
Return (NIL)


/**
* Realiza o desbloqueio do estoque na SPARK
*/
Static Function liberarEstoqueSpark(cChaveNF)
    Local cSql := ""
    Local cEnvServer := alltrim(GetEnvServer())
    Local cDatabaseSpark := ""
    Local cSrv := "192.168.1.245"
    Local nPort
    Local cSqlIn := ""
    Local nCount := 1

    //conout("------Inicio Liberação Estoque SPARK:" + cChaveNF)

    If Upper(cEnvServer) $ "MEDILAR/TI/COMPILA/VALIDA"
        cDatabaseSpark := "POSTGRES/SPARK_PROD"
        nPort := 7890
    ElseIf Upper(cEnvServer) $ "TOTVS_25"
        cDatabaseSpark := "POSTGRES/SPARK_TESTES"
        nPort := 7800
    Else 
        Return 
    EndIf

    nHwnd := TCLink(cDatabaseSpark, cSrv, nPort)
    If (nHwnd < 0)
        MsgAlert("Erro (" + str(nHwnd, 4) + ") ao conectar com " + cDatabaseSpark + " em " + cSrv)
        MsgAlert("Necessário liberar os estoques  no SPARK manualmente")
    Else 
        
        //conout("------Montando Query")

        cSql := "update mywms_stockunit set entity_lock = 0 where id in ( "
        cSql += "    select ms.id from los_avisreq la2 "
        cSql += "    join los_grrposition lg on lg.relatedadvice_id = la2.id "
        cSql += "    join mywms_stockunit ms on ms.id = coalesce(lg.stockunit_id, cast(lg.stockunitstr as int)) "
        cSql += "    where la2.externalid = '"+ AllTrim(cChaveNF) +"' and ms.entity_lock = 1 )"

        //conout("-----SQL BUSCA BLOQUEADOS SPARK")
        //conout(cSql)
        
        If (TCSQLExec(cSql) < 0)
            //conout("---------ERRO LIBERACAO ESTOQUE SPARK" + TCSQLExec())
            MostraErro()
        EndIf
        
        TcUnLink(nHwnd)
    EndIf
Return
