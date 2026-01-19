#INCLUDE "PROTHEUS.CH"

User Function IPS005()
//Programa para ajustar os Tanques e depositos da IPS 
//Dta:04/04/07
//Tercnico:Ulisses
**/


Private cCadastro	:= OemToAnsi('Cadastro de Tanques - Armazens')
Private aRotina	:= {	{ OemToAnsi('Pesquisar'),'axPesqui'  ,0,1},;
								{ OemToAnsi("Visualizar"),'axVisual',0,2},;    
								{ OemToAnsi("Incluir")   ,'axInclui',0,3},;	
								{ OemToAnsi("Alterar")   ,'axAltera',0,4},; 
								{ OemToAnsi("Excluir")   ,'axDeleta',0,5} }
ZZ1->( DbSetOrder( 1 ) )
                            
mBrowse( 6,1,22,75,'ZZ1')

RetIndex('ZZ1')
Return NIL


  


