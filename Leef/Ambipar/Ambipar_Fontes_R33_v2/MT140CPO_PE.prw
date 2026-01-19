#include 'protheus.ch'
#include 'parmtype.ch'

//O ponto de entrada é chamado logo no inicio do programa, e pode ser utilizado para incluir campos na GetDados quando 
//seu retorno for um Array Multidimencional contendo campos do D1. Se, por exemplo, 
//o retorno do RDMake for {'D1_SERVIC','D1_ENDER','D1_TPESTR'} estes campos irão aparecer na GetDados da Pré-Nota.

user function MT140CPO()
	Local	aRet		:=	{'D1_CODISS'}
	
return(aRet)