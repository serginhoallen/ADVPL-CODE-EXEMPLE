#INCLUDE "PROTHEUS.CH"

User Function IPS054()
//Programa para cadastrar UNIDADE de medidas dos clientes 
//Dta:17/10/07
//Tercnico:Paola
**/


Private cCadastro	:= OemToAnsi('Unidade de medida PRODUTO X CLIENTE')
Private aRotina	:= {	{ OemToAnsi('Pesquisar'),'axPesqui'  ,0,1},;
								{ OemToAnsi("Visualizar"),'axVisual',0,2},;    
								{ OemToAnsi("Incluir")   ,'axInclui',0,3},;	
								{ OemToAnsi("Alterar")   ,'axAltera',0,4},; 
								{ OemToAnsi("Excluir")   ,'axDeleta',0,5} }
ZZD->( DbSetOrder( 1 ) )
                            
mBrowse( 6,1,22,75,'ZZD')

RetIndex('ZZD')
Return NIL


  


