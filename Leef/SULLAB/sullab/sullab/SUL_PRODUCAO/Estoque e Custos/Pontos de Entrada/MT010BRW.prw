#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#include "protheus.ch"

User Function MT010BRW()
Local aRotUser := {}   //Define Array contendo as Rotinas a executar do programa     
                       // ----------- Elementos contidos por dimensao ------------    
                       // 1. Nome a aparecer no cabecalho                             
                       // 2. Nome da Rotina associada                                 
                       // 3. Usado pela rotina                                        
                       // 4. Tipo de Transacao a ser efetuada                         
                       
                       //    1 - Pesquisa e Posiciona em um Banco de Dados            
                       //    2 - Simplesmente Mostra os Campos                        
                       //    3 - Inclui registros no Bancos de Dados                  
                       //    4 - Altera o registro corrente                           
                       //    5 - Remove o registro corrente do Banco de Dados         
                       //    6 - Altera determinados campos sem incluir novos Regs     
SetKey(VK_F10, {|| U_ENDEPRD('SB1->B1_COD')})
AAdd( aRotUser, { 'SALDOS', "U_ENDEPRD('SB1->B1_COD')", 0, 2 } )    // ROTINA NO PE MTA106MNU
//AAdd( aRotUser, { "PERFIL", "U_xperfil()" , 0, 2 } )// ROTINA NO FONTE ASRXLS    ***** VERIFICAR MESMO 050318
//AAdd( aRotUser, { "INATIVOS", "U_xinativo()" , 0, 2 } )// ROTINA NO FONTE ASRXLS  ***** VERIFICAR MESMO 050318
AAdd( aRotUser, { "CONSUMIVEIS", "U_XcadEqp()" , 0, 2 } )// ESTA NOS FONTES
AAdd( aRotUser, { "CONSUMO INDIRETO", "U_xConInd()" , 0, 2 } )// ESTA NOS FONTES
AAdd( aRotUser, { "CEST ", "U_BacaCest()" , 0, 2 } )
AAdd( aRotUser, { "CTE ", "U_LerCteXml()" , 0, 2 } )
AAdd( aRotUser, { "RASTRO XML", "U_RasXml()" , 0, 2 } )
Return (aRotUser)
