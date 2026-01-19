 #include "PROTHEUS.CH"
 #include "RWMAKE.CH"
 #include "TOPCONN.CH"
 #Include "AP5Mail.ch"
 #INCLUDE "TBICONN.CH"

User Function MA410LEG() 
Local nopcao := 1
Local aLegenda := ParamIXB
Local nCor2    := RGB(152,251,152)

//Local aLegenda := {{'ENABLE','Pedido em aberto'},;
//              {'DISABLE','Pedido encerrado'},;
//              {'BR_AZUL','Pedido Lib.Parcial'},;
//              {'BR_AMARELO','Pedido Liberado'}}
AADD(aLegenda,{'BR_AZUL_CLARO','Pedido Lib.Parc. ALOCADO !!!'})
AADD(aLegenda,{'BR_VIOLETA','Pedido Faturado Parcial'})
AADD(ALegenda,{'BR_PRETO','Bloqueado no Financeiro!'})
AADD(ALegenda,{'BR_MARROM','Gerado pelo Contratos'})
//For nopcao := 1 to Len(aLegenda)
//    Alert('MA410LEG Parametro=' + strzero(nopcao,2) + ' ' + aLegenda[nopcao,1] + ' -> Cor :' + aLegenda[nopcao,2] )
//Next
Return(aLegenda)
