User Function UFOR0022(cPdRot)
    Local M_001 := GetValType('M')

    cVerbaRot := cPdRot
    
    Begin Sequence
        If ( AbortProc() )
            Break
        EndIf
    
        IF ( SRA->RA_ADIFUNC="1" )

	M_001:= FBUSCAPD("199",'H',,,)
	
	M_002:=(SRA->RA_VALADI/30)
    
            FGERAVERBA("269",M_002*M_001,,,,'V',"G",,,,.T.,,,,,,,,)
    
        EndIF
    
    
    End Sequence
Return
