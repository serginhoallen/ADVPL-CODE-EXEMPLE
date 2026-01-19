
User Function M460FIM()

Private	cMsNfS27	:=	""

dbSelectArea("SF2")
	Alert(F2_DOC)
	Alert(F2_SERIE)
	Alert(F2_MENNOTA)
	If	cFilAnt	=	"010113"	.And.	SF2->F2_SERIE	==	"27"
		dbSelectArea("SM4")
		dbSetOrder(1)
		dbGotop()
		If dbSeek("01    "	+	"012")
			cMsNfS27	:=	SM4->M4_FORMULA
			Alert(cMsNfS27)
			If	!	UPPER(Alltrim(cMsNfS27))	$	UPPER(Alltrim(SF2->F2_MENNOTA))
				RecLock("SF2",.F.)
				SF2->F2_MENNOTA	+=	"	"	+	cMsNfS27
			EndIf
		EndIf
	EndIf
	If AllTrim(Posicione("SA1", 1, xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA, "A1_SLGERA")) = "S"
		Processa( {|| U_M460FIML() }, "Aguarde...", "Ativando Modulo Speed Leef ...",.F.)
	endif
Return()
