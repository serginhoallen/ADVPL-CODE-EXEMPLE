#include 'protheus.ch'
#include 'parmtype.ch'


//DT PE MNTA7656 Gravação de Campos específicos (Registro de Multas)

user Function MNTA7656()   
 
    SZB->(dbSetOrder(1))
    If SZB->(dbSeek(xFilial("SZB") + SE2->(E2_FILIAL + E2_CCD + E2_ITEMD) ))
	    RecLock("SE2",.f.) 
	    	SE2->E2_CLVLDB := SZB->ZB_CLVL   
	    SE2->(MsUnlock())
	Else
		Alert("Classe de valor não encontrada, ocorrerá erro na contabilização, favor corrigir! [MNTA7656]")
	EndIf
 
return