User Function SPDFIS08()
    Local cAlias := ParamixB[1]	
    Local cEntrada := ""                       
    cEntrada := (cAlias)->(FT_CSTPIS)
    If (cEntrada != '50')
        MSGALERT( cEntrada )
    EndIf
Return cEntrada