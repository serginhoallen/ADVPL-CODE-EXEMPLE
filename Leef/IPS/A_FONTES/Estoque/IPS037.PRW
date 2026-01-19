#INCLUDE "PROTHEUS.CH"

User Function IPS037()
//Programa para ajustar as unidades de medida que serao utilizadas nas etiquetas IPS 
//Dta:22/08/07
//Tercnico:Ulisses
**/


Private cCadastro	:= OemToAnsi('Cadastro de Unidades para Etiquetas - Embalagens')
Private aRotina	:= {	{ OemToAnsi('Pesquisar'),'axPesqui'  ,0,1},;
								{ OemToAnsi("Visualizar"),'axVisual',0,2},;    
								{ OemToAnsi("Incluir")   ,'axInclui',0,3},;	
								{ OemToAnsi("Alterar")   ,'axAltera',0,4},; 
								{ OemToAnsi("Excluir")   ,'axDeleta',0,5} }
ZZ1->( DbSetOrder( 1 ) )
                            
mBrowse( 6,1,22,75,'ZZA')

RetIndex('ZZA')
Return NIL


  


