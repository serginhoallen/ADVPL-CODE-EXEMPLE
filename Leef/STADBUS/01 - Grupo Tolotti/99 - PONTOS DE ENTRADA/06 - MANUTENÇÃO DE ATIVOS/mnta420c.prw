
User Function MNTA420C()
   //SIGAMNT\Atualizaçõe\Controle de Oficina\Ordem de Servico\Corretiva\Outras Acoes\Imprime com Barra.
   //Define Array contendo as Rotinas a executar do programa     
   // ----------- Elementos contidos por dimensao ------------    
   // 1. Nome a aparecer no cabecalho                             
   // 2. Nome da Rotina associada                                 
   // 3. Usado pela rotina                                        
   // 4. Tipo de Transa‡„o a ser efetuada                         
   //    1 - Pesquisa e Posiciona em um Banco de Dados            
   //    2 - Simplesmente Mostra os Campos                        
   //    3 - Inclui registros no Bancos de Dados                  
   //    4 - Altera o registro corrente                           
   //    5 - Remove o registro corrente do Banco de Dados         
   //    6 - Altera determinados campos sem incluir novos Regs    
   aAdd( aRotina, { "Imprime Com Barra", "U_OSCORRET", 0, 2 } )
Return aRotina
