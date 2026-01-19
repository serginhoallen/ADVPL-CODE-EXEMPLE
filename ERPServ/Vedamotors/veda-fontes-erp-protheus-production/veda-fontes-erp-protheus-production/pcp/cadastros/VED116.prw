#include "rwmake.ch" 

User Function VED116()
                                                                                
/**********************************************************************************************************************************************************
Data...........: 24.02.2006
Descricao…: PROGRAMA PARA MANUTENCAO DE EMPENHOS
***********************************************************************************************************************************************************/

	SetPrvt("AREGISTROS,CPERG,I,J,CCADASTRO,AROTINA")
	SetPrvt("CSAVSCR1,CSAVCUR1,CSAVROW1,CSAVCOL1,CSAVCOR1,")


	// +-------------------------------------------------------------+
	// ¦ Define opcoes/botoes para acessar outras consultas
	// +-------------------------------------------------------------+
	aRotina    := {{OemToAnsi("Pesquisar")  	,'AxPesqui'							   		,0			,1},;
    	           {OemToAnsi("Visual.")    			,'AxVisual'								   		,0			,2},;
            	   {OemToAnsi("Incluir")    			,'ExecBlock("VED116A",.f.,.f.)'		,0			,2},;
        	       {OemToAnsi("Alterar")      		,'ExecBlock("VED116B",.f.,.f.)'		,0			,2},;
               	{OemToAnsi("Excluir")    			,'ExecBlock("VED116C",.f.,.f.)'		,0			,5} }

	// +-------------------------------------------------------------+
	// ¦	 Mostra tela do cadastro de clientes ( SA1 )                 ¦
	// +-------------------------------------------------------------+
	DbSelectArea("SD4")
	DbSetOrder(2)
	mBrowse(06, 01, 22, 75, "SD4")

return