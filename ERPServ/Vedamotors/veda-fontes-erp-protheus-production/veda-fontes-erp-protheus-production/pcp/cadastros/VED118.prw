#include "rwmake.ch" 

User Function VED118()
                                                                                
/**********************************************************************************************************************************************************
Data...........: 12.02.2006
Descricao…: PROGRAMA PARA MOVIMENTOS INTERNOS MODELO 2
***********************************************************************************************************************************************************/

	SetPrvt("AREGISTROS,CPERG,I,J,CCADASTRO,AROTINA")
	SetPrvt("CSAVSCR1,CSAVCUR1,CSAVROW1,CSAVCOL1,CSAVCOR1,")


	// +-------------------------------------------------------------+
	// ¦ Define opcoes/botoes para acessar outras consultas
	// +-------------------------------------------------------------+
		aRotina    := {{OemToAnsi("Pesquisar")  	,'AxPesqui'							   		,0			,1},;
            	   			{OemToAnsi("Incluir")    			,'ExecBlock("VED118A",.f.,.f.)'		,0			,2}}
	// +-------------------------------------------------------------+
	// +-------------------------------------------------------------+
	DbSelectArea("SD3")
	DbSetOrder(2)
	mBrowse(06, 01, 22, 75, "SD3")

Return