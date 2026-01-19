#INCLUDE "rwmake.ch"

User Function VED800

	/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED800º Autor ³                        º Data ³  19/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina que gravará um indice relacionado a unidade de med. º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Faturamento                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
    //Posicionando SD2
Processa({|| INDUM() },"Atualizando D2_INDUM...")

Return

Static Function INDUM()

ProcRegua(RecCount())

DbSelectArea("SD2")
DbGotop()
ncont := 1

While !EOF()	
	DbSelectArea("SB1")
	DbSetOrder(1)

	IncProc("Prod.: " + Alltrim(SD2->D2_COD) +  "Registro: " + str(ncont))

	if DbSeek(xFilial("SB1")+SD2->D2_COD)
		RecLock("SD2",.F.)	
		if (SD2->D2_UM == SB1->B1_UM)
			SD2->D2_INDUM := 1
		  else
			if (SD2->D2_UM <> SB1->B1_UM) .AND. (SD2->D2_UM == "ML")
				SD2->D2_INDUM := 1000			
			   else	
			      if (SD2->D2_UM <> SB1->B1_UM) .AND. (SB1->B1_UM == "ML")
					 SD2->D2_INDUM := 0.001
					else
					   SD2->D2_INDUM := 1					   
				  endif
			endif					        
		endif                 			
		MsUnLock("SD2")
	endif                     	
	DbSelectArea("SD2")
	DbSkip()
	ncont := ncont + 1
End
Alert("Rotina finalizada com Sucesso.")
Return