User Function FB103DMS()
Local lRet:= .T.


If !Alltrim(M->A1_WLOCALI) $ Alltrim(fBuscaCpo("ZZC", 3, xFilial("ZZC")+M->A1_CODCAN, "ZZC_LOCALI"))
	lRet:= .F.
	//MsgInfo("Localização Inválida, Informar  "+Alltrim(fBuscaCpo("ZZC", 3, xFilial("ZZC")+M->A1_CODCAN, "ZZC_LOCALI")))  
	MsgInfo("Localização Inválida para Canal: "+Alltrim(fBuscaCpo("ZZC", 3, xFilial("ZZC")+M->A1_CODCAN, "A1_CODCAN"))+" Informar : "+Alltrim(fBuscaCpo("ZZC", 3, xFilial("ZZC")+M->A1_CODCAN, "ZZC_LOCALI"))) 
	
Endif

Return lRet	