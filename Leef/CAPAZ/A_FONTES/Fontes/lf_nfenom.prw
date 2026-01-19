#include "protheus.ch"
user function RetNE()
Return(iif(F1_TIPO="N",Posicione("SA2",1,XFILIAL("SA2")+SF1->(F1_FORNECE+F1_LOJA),"A2_NOME"),Posicione("SA1",1,XFILIAL("SA1")+SF1->(F1_FORNECE+F1_LOJA),"A1_NOME")))
