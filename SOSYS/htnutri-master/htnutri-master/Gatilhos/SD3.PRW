//{HT} ================================================================================
//{HT} 000004 = User Function SD3250LT()
//{HT} ================================================================================
User Function SD3250LT()
   //=====================================================//
   //NOMEAR: SD3.PRW
   //NOMEFU: SD3250LT()
   //INICIO: 15/03/09
   //APL001: verificar se o campo Lotectl não está em branco
   //CHM001: gatilho em D3_QUANT
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local lHT_LOTE := If(Alltrim(GetMV("HT_LOTE"))=='S', .T., .F.)
   u_ponto("SD3250LT")
   If lHT_LOTE
      If M->D3_LOTECTL == "          "
         MsgAlert("ATENÇÃO ---> Falta informar o numero do Lote.")
      Endif
   EndIf
Return(M->D3_QUANT)
