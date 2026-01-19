User Function FB102DMS()
Local lRet:= .T.


If !Alltrim(M->A1_CANAL) $ Alltrim(fBuscaCpo("ZZC", 2, xFilial("ZZC")+M->A1_WTIPNEG, "ZZC_TIPNEG"))
	lRet:= .F.
  //	MsgInfo("Tipo Negócio Inválido, Informar  "+Alltrim(fBuscaCpo("ZZC", 2, xFilial("ZZC")+M->A1_WTIPNEG, "ZZC_TIPNEG")))  
	MsgInfo("Tipo Negocio Inválido para Segmento: "+Alltrim(fBuscaCpo("ZZC", 2, xFilial("ZZC")+M->A1_WTIPNEG, "A1_WTIPNEG"))+" Informar : "+Alltrim(fBuscaCpo("ZZC", 2, xFilial("ZZC")+M->A1_WTIPNEG, "ZZC_TIPNEG"))) 
	
Endif

Return lRet	