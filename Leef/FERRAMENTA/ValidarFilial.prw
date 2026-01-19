User Function ctGetFil() //Utilizado para envio de cartas de cobrança a partir de uma filial centralizadora
    Local aFiliais 
 
    aFiliais := {}
 
    If FwIsInCallStack("ROTINA")
        aFiliais := FWAllFilial(NIL, NIL, cEmpAnt, .F.)
    EndIf
 
Return aFiliais
