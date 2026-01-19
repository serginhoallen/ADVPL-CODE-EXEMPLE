User Function ASMEDCCUSTO_RH(cTipo)

Local cAsmedicusto := ""

If (M->RA_ASMEDIC) == "01".or. (M->RA_ASMEDIC) == "02" 

   	cAsmedicusto := (SRA->RA_XCMEDIA, "104.19") 
 
  
   Elseif (M->RA_ASMEDIC) == "03" 
   cAsmedicusto := (SRA->RA_XCMEDIA, "154.14")
     
   Elseif (M->RA_ASMEDIC) == "91" .or. (M->RA_ASMEDIC) == "92" .or. (M->RA_ASMEDIC) == "93"
   cAsmedicusto := (SRA->RA_XCMEDIA, "199.69")
   
      Elseif (M->RA_ASMEDIC) == "94"
   cAsmedicusto := (SRA->RA_XCMEDIA, "741.91")
   
   
   
EndIf  


Return(cAsmedicusto)  