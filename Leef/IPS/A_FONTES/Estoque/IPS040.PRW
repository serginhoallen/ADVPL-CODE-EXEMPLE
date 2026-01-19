#INCLUDE "PROTHEUS.CH"

User Function IPS040()
//Programa para ajustar os Tanques e depositos da IPS 
//Dta:03/08/07
//Tercnico:Ulisses
**/


Private cCadastro	:= OemToAnsi('Cadastro de Sub Grupo de Produtos IPS')
Private aRotina	:= {	{ OemToAnsi('Pesquisar'),'axPesqui'  ,0,1},;
								{ OemToAnsi("Visualizar"),'axVisual',0,2},;    
								{ OemToAnsi("Incluir")   ,'axInclui',0,3},;	
								{ OemToAnsi("Alterar")   ,'axAltera',0,4},; 
								{ OemToAnsi("Excluir")   ,'axDeleta',0,5} }
ZZ1->( DbSetOrder( 1 ) )
                            
mBrowse( 6,1,22,75,'ZZ8')

RetIndex('ZZ8')
Return NIL


  


