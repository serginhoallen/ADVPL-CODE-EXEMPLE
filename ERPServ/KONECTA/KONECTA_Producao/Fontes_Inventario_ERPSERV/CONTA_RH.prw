User Function CONTA_RH(cTipo)

Local cConta := ""

If cTipo = "1"
   cConta := PosSrv(SRZ->RZ_PD,SRA->RA_FILIAL,"RV_CTDEB") 
ElseIf cTipo = "2"
   cConta := PosSrv(SRZ->RZ_PD,SRA->RA_FILIAL,"RV_CTCRE") 
EndIf

Return(cConta)

