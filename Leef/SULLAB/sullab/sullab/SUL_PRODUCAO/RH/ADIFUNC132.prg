User Function UFOR0019(cPdRot)
    cVerbaRot := cPdRot
    
    Begin Sequence
        If ( AbortProc() )
            Break
        EndIf
    
        IF ( SRA->RA_ADIFUNC="1" )
    
            FGERAVERBA("096",SRA->RA_VALADI,,,,'V',"G",,,,.T.,,,,,,,,)
    
        EndIF
    
    
    End Sequence
Return
