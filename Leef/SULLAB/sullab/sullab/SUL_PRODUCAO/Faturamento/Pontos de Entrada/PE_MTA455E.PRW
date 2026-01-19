#include "PROTHEUS.CH"
#include "RWMAKE.CH"
 
User Function MTA455E()          
//Alert("Executando ponto de entrada MTA455E que veio do " + FunName() +chr(13)+chr(10) + " Ped:" + SC9->C9_PEDIDO)          

nOpca:= 1                 //  1= Libera    2=Mantêm o bloqueio 

Return(nOpca)
