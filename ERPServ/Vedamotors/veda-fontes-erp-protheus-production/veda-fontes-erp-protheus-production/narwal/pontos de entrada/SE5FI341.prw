#include 'protheus.ch'
#include 'parmtype.ch'

//Ponto de Entrada que permite realizar gravações complementares na tabela SE5, 
//após a gravação do movimento bancário do título de Adiantamento na compensação a pagar automática.
user function SE5FI341()
***********************

	Reclock("SE5",.F.)
	SE5->E5_ZCODOP = POSICIONE("SE2",1,XFILIAL("SE2")+SE5->E5_DOCUMEN,"E2_ZCODOP") 
	MsUnlock()
	
return
