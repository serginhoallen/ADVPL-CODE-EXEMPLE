 #include "PROTHEUS.CH"
 #include "RWMAKE.CH"
 #include "TOPCONN.CH"
 #Include "AP5Mail.ch"
 #INCLUDE "TBICONN.CH"
 #define ENTER Chr(13)+Chr(10)

User Function MA440LEG() 
Local nopcao := 1
Local aLegenda := ParamIXB
//Local aLegenda := {{'ENABLE','Pedido em aberto'},;
//              {'DISABLE','Pedido encerrado'},;
//              {'BR_AZUL','Pedido Lib.Parcial'},;
//              {'BR_AMARELO','Pedido Liberado'}}
//For nopcao := 1 to Len(aLegenda)
//    Alert('Parametro ' + strzero(nopcao,2) + ' ' + aLegenda[nopcao,1] + ' -> Cor :' + aLegenda[nopcao,2] )
//Next
AADD(ALegenda,{'BR_AZUL_CLARO','Pedido Liberado/NAO FATURADO '})
AADD(ALegenda,{'BR_VIOLETA','Pedido Faturado Parcial'})
AADD(ALegenda,{'BR_PRETO','Bloqueado Financeiro'})
Return(aLegenda)
