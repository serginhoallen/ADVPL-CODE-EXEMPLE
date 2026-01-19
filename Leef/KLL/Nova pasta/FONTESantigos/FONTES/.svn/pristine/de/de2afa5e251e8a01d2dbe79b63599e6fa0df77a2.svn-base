#include 'protheus.ch'
#include 'parmtype.ch'

user function MT103NAT()

Local lRet := .f.
Public _SolNat := paramixb

IF empty(paramixb)
	Alert("O Campo de Natureza não pode ficar em branco. Favor preencha corretamente! ")
ELSE
	DBSelectArea("SED")
	DBSetOrder(1)
	DBSeek(xFilial("SED")+paramixb) //ED_FILIAL+ED_CODIGO
	
	if found()
		lRet := .t.
	else
		Alert("A Natureza digitada não é válida. Verifique!")
	endif
ENDIF
	
return lREt