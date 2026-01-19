User Function A650SALDO()
Local nSaldo:= PARAMIXB

 If Alltrim(fBuscaCpo("SB1", 1, xFilial("SB1")+SB2->B2_COD, "B1_TIPO")) == 'PA'
  nSaldo:= 0
 EndIf


Return nSaldo