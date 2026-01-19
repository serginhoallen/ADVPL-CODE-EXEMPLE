User Function FB101DMS()
Local lRet:= .T.

If !Alltrim(M->A1_WTIPNEG) $ Alltrim(fBuscaCpo("ZZC", 1, xFilial("ZZC")+M->A1_CODCAN, "ZZC_SEGMEN"))
	lRet:= .F.
	MsgInfo("Segmento Inválido para o Canal: "+Alltrim(fBuscaCpo("ZZC", 1, xFilial("ZZC")+M->A1_CODCAN, "ZZC_CANAL"))+" Informar : "+Alltrim(fBuscaCpo("ZZC", 1, xFilial("ZZC")+M->A1_CODCAN, "ZZC_SEGMEN"))) 
	
 EndIf
 


Return lRet