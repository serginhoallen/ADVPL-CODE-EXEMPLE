User Function BHFOL(cPdRot)
    cVerbaRot := If(ValType('cPdRot')<>'U',cPdRot,'')
    
    Begin Sequence
        If ( AbortProc() )
            Break
        EndIf
    
        IF ( FBUSCAPD("653","H") > FBUSCAPD("654","H") )
		
			M_001:= FBUSCAPD("653","H",,)-FBUSCAPD("654","H",,)
    
            FGERAVERBA("319",(M_001*(SALARIO/220*1.5)),FBUSCAPD("653","H")-FBUSCAPD("654","H"),,,"H",,,,,,)
    
        EndIF
    
    
        IF ( FBUSCAPD("653","H") < FBUSCAPD("654","H") )
		
			M_002:= FBUSCAPD("654","H",,)-FBUSCAPD("653","H",,)
    
            FGERAVERBA("479",M_002*(SALARIO/220*1.0),FBUSCAPD("654","H")-FBUSCAPD("653","H"),,,"H",,,,,,)
    
        EndIF
    
    
    End Sequence
Return
