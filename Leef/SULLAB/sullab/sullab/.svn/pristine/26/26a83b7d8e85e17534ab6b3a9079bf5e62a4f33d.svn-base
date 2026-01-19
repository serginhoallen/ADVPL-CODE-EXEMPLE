User Function UFOR0013(cPdRot)
    Local M_001 := GetValType('M')
    Local M_002 := GetValType('M')
    
    cVerbaRot := cPdRot
    
    Begin Sequence
        If ( AbortProc() )
            Break
        EndIf
    
        IF ( SRA->RA_COORDEN="1" )
    
            M_001:=FBUSCAPD("380",'H',,,)
    
            M_002:=(SRA->RA_SALARIO*0.10)/30
    
            FGERAVERBA("100",M_002*M_001,M_001,,,"V","G",,,,.T.,,,,,,,,)
    
        EndIF
    
    
    End Sequence
Return
