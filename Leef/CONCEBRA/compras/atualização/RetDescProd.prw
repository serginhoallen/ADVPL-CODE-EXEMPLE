#include "protheus.ch"

//RAFAEL BARBOSA 03/08/2016
//Ederson - incluído MATA140 - pre-nota - 17/03/2017

User Function RetDescProd()


if !( FunName() $ "MATA103/MATA120/MATA140") // se a mata103 for a função executada no menu, executa.
	Return(" ")
endif
        
Return(POSICIONE("SB1",1,XFILIAL("SB1")+ACOLS[LEN(ACOLS),2],"B1_DESC")) 