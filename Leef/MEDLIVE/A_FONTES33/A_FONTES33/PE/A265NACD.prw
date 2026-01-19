#Include 'Protheus.ch'

User Function A265NACD()
	Local lRet := .F.

// Validações do usuário



	IF SDA->DA_LOCAL $ ALLTRIM(GETMV("MV_MPARACD"))
// O controle de codigo interno esta habilitado , nesse caso o endereçamento devera ser feito pelas rotinas acd
	lRet := .T.

	else
		FWAlertInfo("Verifique a configuração do parametro MV_MPARACD ", "Atenção A265NACD")

	endif
Return lRet

