User Function DPCTB102GR()
 
    Local nOpc      := PARAMIXB[1]
    Local dDataEst  := PARAMIXB[2]
    Local cLoteEst  := PARAMIXB[3]
    Local cSubLtEst := PARAMIXB[4] 
    Local cDocEst   := PARAMIXB[5]
 
    // Checa se a operação é de estorno
    If nOpc == 1
        // Define uma lógica para ajuste de campo após o estorno
        DbSelectArea("")
        DbSetOrder(1)
         
        If MsSeek(xFilial("CT2") + DTOS(dDataEst) + cLoteEst + cSubLtEst + cDocEst)
            //
        EndIf
    EndIf
 
Return
