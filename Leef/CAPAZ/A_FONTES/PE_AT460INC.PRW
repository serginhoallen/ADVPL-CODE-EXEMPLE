// Ponto de entrada na inclusao do atendimento da OS
User Function AT460INC()
Local cAreaAnt := alias()
Local aAreaSX3 := SX3->(Getarea())      

dbSelectArea("SX3")
dbSetOrder(2)		// X3_CAMPO
dbSeek("AB9_CODTEC",.F.)
If !( "U_AB9SEQ()" $ Upper(X3_VALID) )
	Reclock("SX3",.F.)
		SX3->X3_VALID := "U_AB9SEQ() .and. ( " + Alltrim(SX3->X3_VALID) + " )"
	MsUnlock()
Endif
Restarea(aAreaSX3)
dbSelectArea(cAreaAnt)
     
Return NIL