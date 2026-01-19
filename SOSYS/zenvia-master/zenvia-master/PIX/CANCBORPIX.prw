


User function CANCBORPIX(cNumTit,cPreTit,cCliente,cLoja,cNumBor)

Local cSql    := ""
Local nErro   := 0

    DbSelectArea("AI0")
    DbSetOrder(1)
    If cNumBor <> ""
        If Dbseek( "      " + cCliente + cLoja)
            Begin Transaction
                cSQL := "Update "+ RetSqlName("SE1")
                cSQL +=	" set "
                cSQL +=	" E1_NUMBOR = '',
                cSQL +=	" E1_DATABOR = '',
                cSQL +=	" E1_IDCNAB = '',
                cSQL +=	" E1_SITUACA = '0' "
                cSQL +=	" Where E1_NUM = '"+cNumTit+"'"
                cSQL +=	" and E1_PREFIXO = '"+cPreTit+"'"

                nErro := TcSqlExec(cSQL)
            
                //Se houve erro, mostra a mensagem e cancela a transação
                If nErro != 0
                    MsgStop("Erro na execução da query1: "+TcSqlError(), "Atenção")
                    DisarmTransaction()
                    Return
                EndIf
                    
                cSQL :="Update " + RetSqlName("FK7010") 
                cSQL +=	" set "
                cSQL += "   D_E_L_E_T_ = '*',
                cSQL += "   R_E_C_D_E_L_ = R_E_C_N_O_ "
                cSQL += "   where FK7_NUM= '"+cNumTit+"'"
                cSQL += "   and FK7_PREFIX = '"+cPreTit+"'"

                nErro := TcSqlExec(cSQL)

                If nErro != 0
                    MsgStop("Erro na execução da query2: "+TcSqlError(), "Atenção")
                    DisarmTransaction()
                Else
                    FWAlertSuccess("Titulo retirado do bordero com sucesso", "Sucesso")
                Endif

            End Transaction
        else
            MsgAlert( "Rotina apenas para clientes pix","Titulo nao esta em pix")
        //Verifica primeiro se é Pix
            RETURN
        Endif
    else 
        MsgAlert("Titulo ja nao esta em bordero", "Cancelamento bordero pix")
        //Verifica primeiro se é Pix
        RETURN
    endif
Return 


