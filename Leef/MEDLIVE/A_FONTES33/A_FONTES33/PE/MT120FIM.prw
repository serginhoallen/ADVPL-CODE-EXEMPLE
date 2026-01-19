#Include 'Protheus.ch'
#Include 'TopConn.ch'

User Function MT120FIM()

    Local nOpcao := PARAMIXB[1]   // Opção Escolhida pelo usuario 
    Local cNumPC := PARAMIXB[2]   //Numero do pedido de compra
    Local nOpcA := PARAMIXB[3]   //Indica se a ação foi Cancelada = 0  ou Confirmada = 1
    Local cSql := ""
    Local cEnv := Alltrim(GetEnvServer())
    Local cDatabase := ""
    Local nIdPedido := 0

    If nOpcao == 3 .And. nOpcA = 1
        DbSelectArea("SC7")
        DbSetOrder(1)
        DbSeek(xFilial("SC7") + cNumPC)

        If Found() .And. Alltrim(SC7->C7_FORNECE) $ "00421/006156" .And. SC7->C7_INTEGOL == "S"
            DbSelectArea("SA2")
            DbSetOrder(1)
            DbSeek(xFilial("SA2") + SC7->C7_FORNECE)

            //cDatabase := Iif(cEnv $ "TOTVS_25/COMPILA", "KEEP_MEDLIVE_TESTES.dbo", "KEEP_MEDLIVE.dbo")
            cDatabase := "KEEP_MEDLIVE.dbo"   // machado 28/10/21

            cSql := "INSERT INTO " + cDatabase + ".interplayers_pedidos(fornecedor, cnpj_cliente, cnpj_distribuidor, [data], data_programada, pedido_erp, status, created_at, updated_at, tipo)"
            cSql += " VALUES('pfizer', '07752236000123', '" + SA2->A2_CGC + "', GETDATE(), '" + DToC(SC7->C7_DATPRF)+ "', '" + SC7->C7_NUM + "', 'Aguarda Pré-Pedido', GETDATE(), GETDATE(), 'C')"
            
            TCSQLExec(cSql)

            cSql := "SELECT MAX(id) as id FROM "+ cDatabase +".interplayers_pedidos"
            TCQUERY cSql NEW ALIAS 'XPFZ'

            nIdPedido := IiF(XPFZ->(EoF()), 1, XPFZ->id)

            While !SC7->(Eof()) .And. SC7->(SC7->C7_FILIAL + SC7->C7_NUM) == xFilial("SC7") + cNumPC
                DBSelectArea("SB1")
                DBSetOrder(1)
                DbSeek(xFilial("SB1") + SC7->C7_PRODUTO)

                cSql := "INSERT INTO " + cDatabase + ".interplayers_pedidos_itens(idpedido, ean, quantidade, preco, desconto, created_at, updated_at, recno_sb1, recno_sc7)
                cSql += " VALUES("+cValToChar(nIdPedido)+", '"+Alltrim(SB1->B1_CODGTIN)+"', "+cValToChar(SC7->C7_QUANT)+", "+cValToChar(SC7->C7_PRECO)+", "+cValToChar(SC7->C7_DESC)+", GETDATE(), GETDATE(), "+cValToChar(SB1->(Recno()))+", "+cValToChar(SC7->(Recno()))+")"

                TCSQLExec(cSql)

                SC7->(DbSkip()) 
            EndDo
        EndIf
    Endif
    
Return
