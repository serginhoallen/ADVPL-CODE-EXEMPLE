#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

user function TNH_FILTDIRF()

If __cUserId $ "000073*000072*000066"
	Dbselectarea("SRL")
	DbSetOrder(4)
	Set Filter To SRL->RL_TIPOFJ == "2" .or. SRL->RL_MAT $ "900233*900234*900235*900236"
	DbGoTop()
	GPEM560()
ELse
	Msgalert("Rotina Nao Liberada para este Usuario")
	
Endif

return
 
User Function _FILTTM0()


private aRadio := {"Ativo","Inativo","Candidato","Todos"}
private nRadio := 1

@ 0  ,0   TO    280, 400 DIALOG oDlg1 TITLE "           ***** FICHA MEDICA MODELO II *****"
@ 16 ,36  TO    110, 170 TITLE "Selecione"
@ 23 ,36  RADIO aRadio   VAR nRadio
@ 120,50  BMPBUTTON TYPE 1 ACTION Continua()
@ 120,090 BMPBUTTON TYPE 5 ACTION MSGALERT("Sem Parametros para esta Rotina")
@ 120,130 BMPBUTTON TYPE 2 ACTION Close(oDlg1)
ACTIVATE  DIALOG oDlg1 CENTERED

Return

Static Function Continua()

If nRadio == 1
	Dbselectarea("TM0")
	DbSetOrder(2)
	Set Filter To TM0->TM0_MAT > " " 
	DbGoTop()
	MDTA410()
ElseIf nRadio == 2
	Dbselectarea("TM0")
	DbSetOrder(2)
	Set Filter To TM0->TM0_MAT > " " 
	DbGoTop()
	MDTA410()
ElseIf nRadio == 3
	Dbselectarea("TM0")
	DbSetOrder(2)
	Set Filter To TM0->TM0_CANDID <> " " 
	DbGoTop()
	MDTA410()
ElseIf nRadio == 4
	Dbselectarea("TM0")
	DbSetOrder(2)
	DbGoTop()
	MDTA410()
Endif

return         


