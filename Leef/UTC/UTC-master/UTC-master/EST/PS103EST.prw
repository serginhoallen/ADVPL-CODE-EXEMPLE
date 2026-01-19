#Include "Protheus.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#INCLUDE "RWMake.ch"
/*
Somente realiza a chamada das duas integrações ao mesmo tempo no schedule.
*/
User Function PS103EST ()
U_FB101EST()
U_FB102EST()
Return ()