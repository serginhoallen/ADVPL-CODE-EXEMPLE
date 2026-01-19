#include "rwmake.ch"
#include "protheus.ch"
user function verfolha()
local dmesfol
dmesfol := getmv ("MV_FOLMES")
alert ("Mês Corrente da Folha: "+dmesfol)
return()