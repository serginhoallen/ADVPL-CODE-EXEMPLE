User Function FB113FAT()
Local lRet:= .T.

If !Alltrim(M->A1_COND) $ Alltrim(fBuscaCpo("DA0", 1, xFilial("DA0")+M->A1_TABELA, "DA0_DCOND")) .AND. ;
   !Empty(Alltrim(fBuscaCpo("DA0", 1, xFilial("DA0")+M->A1_TABELA, "DA0_DCOND")) )                      //2013
	lRet:= .F.
	MsgInfo("Utilizar somente condição "+Alltrim(fBuscaCpo("DA0", 1, xFilial("DA0")+M->A1_TABELA, "DA0_DCOND")))
EndIf

Return lRet