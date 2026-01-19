user function MT140FIL()

    Local cFiltro := ""
	
	if IsInCallStack("U_FXREPDFE")
        cFiltro := U_FX140FIL()
    endif


return cFiltro
