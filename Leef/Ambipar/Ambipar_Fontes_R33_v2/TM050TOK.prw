/*/{Protheus.doc} protheus.ch
@author wanderson.torrezan
@since 17/07/2019
@version P12
@return return lRet, Validação de preenchimento de data/hora previsão entrega projeto Elementum BASF 
/*/

#include 'protheus.ch'
#include 'parmtype.ch'

user function TM050TOK()
	Local lRet    := .T. 
	Local _DtElem := dtoc(M->DTC_ZDTELE)
	Local _HrElem := M->DTC_ZHRELE
	Local _IdRas  := M->DTC_ZIDRAS
	Local _aParam := PARAMIXB //PARAMIXB[1]	Tipo de Operação 3=Inclusão;4=Alteração;5=Exclusão; Com tipagem numérica.

	If (AllTrim(_IdRas) != "") .And. (_aParam[1] == 3 .or. _aParam[1] == 4) 
		if AllTrim(_DtElem) == "/  /"
			lRet := .F.            
			MsgAlert('Dt Entr Elem não pode estar em branco. Aba Coleta/Entrega. - [TM050TOK]')
		elseif AllTrim(_HrElem) == ""
			lRet := .F.            
			MsgAlert('Hr Entr Elem não pode estar em branco. Aba Coleta/Entrega. - [TM050TOK]')
		endif
	endif
	
return(lRet)