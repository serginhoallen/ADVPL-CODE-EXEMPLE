#INCLUDE "PROTHEUS.CH"

User Function IPS045()
//Programa para GRAVAR tabela de ceps
//Dta:28/08/07
//Tercnico:Paola
**/


Private cCadastro	:= OemToAnsi('Tabela de Cep')
Private aRotina	:= {	{ OemToAnsi('Pesquisar'),'axPesqui'  ,0,1},;
								{ OemToAnsi("Visualizar"),'axVisual',0,2},;    
								{ OemToAnsi("Incluir")   ,'axInclui',0,3},;	
								{ OemToAnsi("Alterar")   ,'axAltera',0,4},; 
								{ OemToAnsi("Excluir")   ,'axDeleta',0,5} }
ZZ1->( DbSetOrder( 1 ) )
                            
mBrowse( 6,1,22,75,'ZZB')

RetIndex('ZZB')
Return NIL


  


