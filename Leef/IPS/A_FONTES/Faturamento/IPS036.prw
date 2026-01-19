#INCLUDE "PROTHEUS.CH"

User Function IPS036()
//Programa para cadastrar regioes e cidades
//Dta:19/08/07
//Tercnico:Paola
**/


Private cCadastro	:= OemToAnsi('Cadastro de Regioes x Cidade')
Private aRotina	:= {	{ OemToAnsi('Pesquisar'),'axPesqui'  ,0,1},;
								{ OemToAnsi("Visualizar"),'axVisual',0,2},;    
								{ OemToAnsi("Incluir")   ,'axInclui',0,3},;	
								{ OemToAnsi("Alterar")   ,'axAltera',0,4},; 
								{ OemToAnsi("Excluir")   ,'axDeleta',0,5} }
ZZ9->( DbSetOrder( 1 ) )
                            
mBrowse( 6,1,22,75,'ZZ9')

RetIndex('ZZ9')
Return NIL


  


