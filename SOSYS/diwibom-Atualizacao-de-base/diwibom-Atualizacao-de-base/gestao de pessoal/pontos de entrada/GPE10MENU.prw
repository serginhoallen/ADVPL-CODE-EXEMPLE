#include 'protheus.ch'
#include 'parmtype.ch'

user function GPE10MENU()
	
	
	//aAdd(aRotina, { "Inclui Temporário", "U_GP010TEM", 0, 7, 0, Nil })
	
	
Return(Nil)


User function GP010TEM()


//Função chama o padrão e apenas 
nOpca := AxInclui("SRA",SRA->(Recno()), 3,,,, , .F., ,,,,,.T.,,,,,)



Return
