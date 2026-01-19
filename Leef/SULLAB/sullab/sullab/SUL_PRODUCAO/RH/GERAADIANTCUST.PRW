USER Function GERAADTCUST(cPdRot)
    cVerbaRot := cPdRot
    
    Begin Sequence
        If ( AbortProc() )
            Break
        EndIf
    
        IF ( VAL_ADTO # 0 .AND. !LINFORMADO )
    
            FGERAVERBA(ACODFOL[6,1],VAL_ADTO+(SRA->RA_VALADI*0.40),0.00,CSEMANA, ,"V","A")
    
        EndIF
    
    
    End Sequence
Return
