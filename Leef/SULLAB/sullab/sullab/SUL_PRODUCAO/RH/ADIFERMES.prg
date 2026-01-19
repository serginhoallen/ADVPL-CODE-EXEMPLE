User Function UFOR0016(cPdRot)
    Local M_001 := GetValType('M')
    Local M_002 := GetValType('M')
    
    cVerbaRot := cPdRot
    
    Begin Sequence
        If ( AbortProc() )
            Break
        EndIf
    
        IF ( SRA->RA_ADIFUNC="1" )
    
            M_001:=FBUSCAPD("160",'H',,,)
    
            M_002:=(SRA->RA_VALADI/30)
    
            FGERAVERBA("090",M_002*M_001,M_001,,,"V","G",,,,.T.,,,,,,,,)
    
        EndIF
    
    
    End Sequence
Return
