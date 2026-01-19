User Function TITICMST

    Local cTipoImp := PARAMIXB[2]
    Local lDifal   := PARAMIXB[3]

        //EXEMPLO 2 (cTipoImp)
        ALERT(cTipoImp)
        ALERT(CVALTOCHAR(SF6->F6_DTVENC))
    If AllTrim(cTipoImp)='1' // ICMS ST
        SE2->E2_VENCTO := DAYSUM(date(),5)
        SE2->E2_VENCREA := DAYSUM(date(),5)
    EndIf
  
    If lDifal // DIFAL
        SE2->E2_VENCTO  := date()
        SE2->E2_VENCREA := date()
        SE2->E2_NATUREZ := 'ICMCMP'
    EndIf
  
Return {SE2->E2_NUM,SE2->E2_VENCTO}
