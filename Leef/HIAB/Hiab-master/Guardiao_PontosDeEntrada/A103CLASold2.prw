User function A103CLAS()   

Local cAliasSD1 := PARAMIXB[1]

    //Guardiao XML - Seta TES nota de retorno
   if IsInCallStack('U_FXREPDFE')
        U_FXSETTES()
    endif

    //nota de ST
    /*if IsInCallStack('U_FXREPDFE')
        U_GxmlST()
    endif*/

Return 
