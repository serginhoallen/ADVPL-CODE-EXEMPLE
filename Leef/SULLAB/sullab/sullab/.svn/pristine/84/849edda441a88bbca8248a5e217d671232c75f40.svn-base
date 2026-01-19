 #include "TOTVS.CH"
 #include "RWMAKE.CH"
 #include "TOPCONN.CH"
 #Include "AP5Mail.ch"
 #INCLUDE "TBICONN.CH"

User Function MA410MNU()
// MENU NO BROWSER DO PEDIDO MATA410
// aadd(aRotina,{'Legenda Linha','U_LEGPV' , 0 , 3,0,NIL})     

SetKey(VK_F10, {|| U_ENDEPRD('SB1->B1_COD')})
SetKey(VK_F7, {|| U_MATR777N()})
aadd(aRotina,{'Importa Xcl-SLB','U_UPLD_PV' , 0 , 3,0,NIL})     
aAdd( aRotina , { OemToAnsi("Altera PV GCT") , "U_A240AltPv" , 0, 4, 0, NIL } )
 
/* 
ONDE:Parametros do array aRotina:
1. Nome a aparecer no cabecalho
2. Nome da Rotina associada    
3. Reservado                        
4. Tipo de Transação a ser efetuada:     
   1 - Pesquisa e Posiciona em um Banco de Dados      
   2 - Simplesmente Mostra os Campos                  
   3 - Inclui registros no Bancos de Dados            
   4 - Altera o registro corrente                     
   5 - Remove o registro corrente do Banco de Dados 
5. Nivel de acesso                                   
6. Habilita Menu Funcional
*/
return

