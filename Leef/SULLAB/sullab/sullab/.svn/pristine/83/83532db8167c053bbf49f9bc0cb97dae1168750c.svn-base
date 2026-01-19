 #include "PROTHEUS.CH"
 #include "RWMAKE.CH"
 #include "TOPCONN.CH"
 #Include "AP5Mail.ch"
 #INCLUDE "TBICONN.CH"
 #define ENTER Chr(13)+Chr(10)

User Function MA410COR()
//Local aCores := ParamIXB
//Local nopcao := 1 
Local aCores:={{"C5_OK=='P ' .and. Empty(C5_NOTA) .And. Empty(C5_BLQ)",'BR_AZUL_CLARO','Pedido Lib.Parc. ALOCADO !!!'},;  //Pedido Liberado parcial
               {"C5_OK == 'N ' .And. Empty(C5_NOTA).And. Empty(C5_BLQ)",'BR_VIOLETA','Pedido Faturado Parcial'},;	//Pedido Faturado parcial
               {"C5_OK=='F ' .and. Empty(C5_NOTA) .And. Empty(C5_BLQ)",'BR_PRETO','Bloqueado no Financeiro!'},;
               {"(Empty(C5_LIBEROK) .And. Empty(C5_NOTA) .And. Empty(C5_BLQ)) .and.(Empty(C5_MDCONTR) .OR. Empty(C5_MDNUMED))" ,'GREEN','Pedido em Aberto'},;			//Pedido em Aberto
               {"!Empty(C5_NOTA) .Or. C5_LIBEROK=='E' .And. Empty(C5_BLQ)" ,'RED','Pedido Encerrado'},;	//Pedido Encerrado
               {"!Empty(C5_LIBEROK) .And. Empty(C5_NOTA) .And. Empty(C5_BLQ)" ,'YELLOW','Pedido Liberado'},;
               {"Empty(C5_LIBEROK) .And. !Empty(C5_OK)" ,'BLUE','Pedido Bloquedo por regra'},;			//Pedido Bloquedo por regra
               {"!Empty(C5_MDCONTR) .And. !Empty(C5_MDNUMED)" ,'BR_MARROM','Gerado pelo Contratos'},;		//Pedido que veio do Contrato
               {"C5_BLQ == '2'",'ORANGE','Pedido Bloquedo por verba'}}									//Pedido Bloquedo por verba

//For nopcao := 1 to Len(aCores) 
//    Alert('Parametro ' + strzero(nopcao,2) + ' ' + aCores[nopcao,1] + ' -> Cor :' + aCores[nopcao,2] + ' -> .3 :' + aCores[nopcao,3] )
//Next

Return(aCores) 

