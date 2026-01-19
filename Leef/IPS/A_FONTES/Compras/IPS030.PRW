#INCLUDE "PROTHEUS.CH"

User Function IPS030()
//Programa para ajustar os Numeros de Investimento que serão comprados para IPS 
//Dta:05/07/07
//Tercnico:Ulisses
**/


Private cCadastro	:= OemToAnsi('Cadastro de Investimentos')
Private aRotina	:= {	{ OemToAnsi('Pesquisar'),'axPesqui'  ,0,1},;
								{ OemToAnsi("Visualizar"),'axVisual',0,2},;    
								{ OemToAnsi("Incluir")   ,'axInclui',0,3},;	
								{ OemToAnsi("Alterar")   ,'axAltera',0,4},; 
								{ OemToAnsi("Excluir")   ,'axDeleta',0,5} }
ZZ1->( DbSetOrder( 1 ) )
                            
mBrowse( 6,1,22,75,'ZZ6')

RetIndex('ZZ6')
Return NIL


  


