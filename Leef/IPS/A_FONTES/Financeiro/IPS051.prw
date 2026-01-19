#INCLUDE "PROTHEUS.CH"

User Function IPS051()
//Programa para GRAVAR tabela SIMP
//Dta:19/09/07
//Tercnico:Paola
**/


Private cCadastro	:= OemToAnsi('Tabela SIMP')
Private aRotina	:= {	{ OemToAnsi('Pesquisar'),'axPesqui'  ,0,1},;
								{ OemToAnsi("Visualizar"),'axVisual',0,2},;    
								{ OemToAnsi("Incluir")   ,'axInclui',0,3},;	
								{ OemToAnsi("Alterar")   ,'axAltera',0,4},; 
								{ OemToAnsi("Excluir")   ,'axDeleta',0,5} }
ZZC->( DbSetOrder( 1 ) )
                            
mBrowse( 6,1,22,75,'ZZC')

RetIndex('ZZC')
Return NIL


  


