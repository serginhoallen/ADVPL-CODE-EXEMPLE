User Function ASMEDIC_RH(cTipo)

Local cAsmedi := ""

If (M->RA_ASMEDIC) == "01"
   	cAsmedi := (SRA->RA_XMEPLAN, "104.19")
   
   	Elseif (M->RA_ASMEDIC) == "02" 
   		cAsmedi := (SRA->RA_XMEPLAN, "135.14")
   
   Elseif (M->RA_ASMEDIC) == "03" 
   cAsmedi := (SRA->RA_XMEPLAN, "199.69")
     
   Elseif (M->RA_ASMEDIC) == "91"
   cAsmedi := (SRA->RA_XMEPLAN, "199.69")
   
      Elseif (M->RA_ASMEDIC) == "92"
   cAsmedi := (SRA->RA_XMEPLAN, "236.07")
   
      Elseif (M->RA_ASMEDIC) == "93"
   cAsmedi := (SRA->RA_XMEPLAN, "299.97")
        
      Elseif (M->RA_ASMEDIC) == "94"
   cAsmedi := (SRA->RA_XMEPLAN, "758.96")
   
   
   
EndIf  


Return(cAsmedi)  
