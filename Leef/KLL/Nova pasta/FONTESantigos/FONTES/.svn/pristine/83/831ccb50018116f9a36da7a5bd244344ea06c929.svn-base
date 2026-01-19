#Include 'Protheus.ch' //Informa a biblioteca

User Function KLLV99() //U_exemplo1()

Local aArea    := GetArea()
Local cOP      := M->D1_OP
Local nSaldo   := 0
Local PosQuant := ascan(aheader,{|x| alltrim(x[2])=="D1_QUANT"})
Local PosCod   := ascan(aheader,{|x| alltrim(x[2])=="D1_COD"})

If !Empty(cOP)
    dbSelectArea("SC2")
    dbSetOrder(1)
    If SC2->(dbSeek(FWxFilial("SC2")+cOP,.F.))
        If aCols[n][PosCod] <> SC2->C2_PRODUTO
            MsgStop("OP não possui este produto para retorno, Verifique!")
            Return .F.
        EndIf
        nSaldo := SC2->C2_QUANT - SC2->C2_QUJE
        If nSaldo < aCols[n][PosQuant]
            MsgStop("OP possui menos quantidade do que está retornando na NF, Verifique!")
            Return .F.
        EndIf
    else
        MsgStop("OP não encontrada, Verifique!")
        Return .F.
    EndIf
EndIf
RestArea(aArea)
Return .T.
