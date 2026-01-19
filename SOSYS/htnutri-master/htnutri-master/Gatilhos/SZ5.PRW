//{HT} ================================================================================
//{HT} 000004 = user function prcclas
//{HT} ================================================================================
user function prcclas
   //=====================================================//
   //NOMEAR: SZ5.PRW
   //NOMEFU: PRCCLAS
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   // Esta função é chamado nos VALIDs dos campos de Codigo da Classe e Percentual da tabela SZ5.
   // Serve para faer os calculos.
   // Machado = 07/04/2010
   Local cCodTab    := GetMv("MV_TABPAD")
   C1:=Posicione("SB1",9,xFilial("SB1")+M->Z5_CLASS1,"B1_COD")
   M->Z5_VLRC1:=Posicione("DA1",1,xFilial("DA1")+cCodTab+C1,"DA1_PRCVEN")
   M->Z5_TOTC1:=(M->Z5_PERC1*M->Z5_VLRC1)/100
   C2:=Posicione("SB1",9,xFilial("SB1")+M->Z5_CLASS2,"B1_COD")
   M->Z5_VLRC2:=Posicione("DA1",1,xFilial("DA1")+cCodTab+C2,"DA1_PRCVEN")
   M->Z5_TOTC2:=(M->Z5_PERC2*M->Z5_VLRC2)/100
   C3:=Posicione("SB1",9,xFilial("SB1")+M->Z5_CLASS3,"B1_COD")
   M->Z5_VLRC3:=Posicione("DA1",1,xFilial("DA1")+cCodTab+C3,"DA1_PRCVEN")
   M->Z5_TOTC3:=(M->Z5_PERC3*M->Z5_VLRC3)/100
   M->Z5_TOTPERC :=M->Z5_PERC1+M->Z5_PERC2+M->Z5_PERC3
   M->Z5_CUSALV :=M->Z5_TOTC1+M->Z5_TOTC2+M->Z5_TOTC3
return .t.
//*************************************************************
