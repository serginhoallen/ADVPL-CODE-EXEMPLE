User Function UFOR0017(cPdRot)
    Local M_001 := GetValType('M')
    Local M_002 := GetValType('M')
    
    cVerbaRot := cPdRot
    
    Begin Sequence
        If ( AbortProc() )
            Break
        EndIf
    
        IF ( SRA->RA_ADIFUNC="1" )
    
            M_001:=FBUSCAPD("161",'H',,,)
    
            M_002:=(SRA->RA_VALADI/30)
    
            FGERAVERBA("091",M_002*M_001,M_001,,,"V","G",,,,.T.,,,,,,,,)
    
        EndIF
    
    
    End Sequence
Return
