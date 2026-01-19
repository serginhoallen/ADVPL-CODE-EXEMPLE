#Include 'Protheus.ch'
#include "tryexception.ch"
#INCLUDE 'TOPCONN.CH'
#include "rwmake.ch" 


USER FUNCTION GAT_RH0001(dRA_NASC)
Local lVal := .T.

IF(Calc_Idade(dDataBase, dRA_NASC) < 18)

Alert("ATENÇÃO FUNCIONARIO COM IDADE INFERIOR A 18 ANOS")
EndIf


Return lVal