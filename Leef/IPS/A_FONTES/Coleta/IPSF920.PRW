#INCLUDE "PROTHEUS.CH"

User Function IPSF920()
//Programa para ajustar as unidades de medida que serao utilizadas nas etiquetas IPS 
//Dta:31/10/08
//Tercnico:Ulisses
**/


Private cCadastro	:= OemToAnsi('Cadastro de Fornecedor Motorista X Fornecedor (Gerador de oleo')
Private aRotina	:= {	{ OemToAnsi('Pesquisar'),'axPesqui'  ,0,1},;
								{ OemToAnsi("Visualizar"),'axVisual',0,2},;    
								{ OemToAnsi("Incluir")   ,'axInclui',0,3},;	
								{ OemToAnsi("Alterar")   ,'axAltera',0,4},; 
								{ OemToAnsi("Excluir")   ,'axDeleta',0,5} }
ZFF->( DbSetOrder( 1 ) )
                            
mBrowse( 6,1,22,75,'ZFF')

RetIndex('ZFF')
Return NIL


  


