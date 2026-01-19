 #include "PROTHEUS.CH"
 #include "RWMAKE.CH"
 #include "TOPCONN.CH"
 #Include "AP5Mail.ch"
 #INCLUDE "TBICONN.CH"
 #define ENTER Chr(13)+Chr(10)
 
User Function MA440COR()
// Local aCores := ParamIXB
// Local nopcao := 1
//For nopcao := 1 to Len(aCores)
//    Alert('Parametro ' + strzero(nopcao,2) + ' ' + aCores[nopcao,1] + ' -> Cor :' + aCores[nopcao,2] )
//Next

Local aCores:={{"C5_OK=='P ' .and. Empty(C5_NOTA) .And. Empty(C5_BLQ)",'BR_AZUL_CLARO'},;                   //Pedido Liberado parcial
               {"C5_OK=='F ' .and. Empty(C5_NOTA) .And. Empty(C5_BLQ)",'BR_PRETO'},;
               {"C5_OK=='N ' .And. Empty(C5_NOTA) .And. Empty(C5_BLQ)",'BR_VIOLETA' },;  //Pedido Faturado parcial
               {"Empty(C5_LIBEROK).And. Empty(C5_NOTA) .And. Empty(C5_BLQ)",'ENABLE' },;   //Pedido em Aberto
               {"!Empty(C5_NOTA).and. !Empty(C5_LIBEROK) .And. Empty(C5_BLQ)" ,'DISABLE'},;     //Pedido Encerrado
               {"!Empty(C5_LIBEROK).And.Empty(C5_NOTA).And. Empty(C5_BLQ)",'BR_AMARELO'},; //Pedido 100% LIBERADO E NAO FATURADO
               {"C5_BLQ == '1'",'BR_AZUL'},;     //Pedido Bloquedo por regra
               {"C5_BLQ == '2'",'BR_LARANJA'}}    //Pedido Bloquedo por verba

Return(aCores) 
