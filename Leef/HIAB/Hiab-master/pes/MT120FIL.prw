user function MT120FIL()

    Local cRet :=""

    if IsInCallStack("U_FXREPDFE")
        cRet := U_FX120FIL()
    endif

return cRet
