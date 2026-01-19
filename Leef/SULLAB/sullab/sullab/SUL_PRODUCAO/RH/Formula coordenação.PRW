User Function COORDFOL(cPdRot)
    cVerbaRot := cPdRot

    Begin Sequence
        If ( AbortProc() )
            Break
        EndIf

        IF ( SRA->RA_COORDEN="1" )

		Valb:=SRA->RA_SALARIO*0.10
    
            	Vald:=Valb/30

		Diab:=DIASTRAB
    

            FGERAVERBA("345",Vald*Diab,,,,'V',"G",,,,.T.,,,,,,,,)

        EndIF


    End Sequence
Return