#Include 'Protheus.ch'
#Include 'Rwmake.ch'

User Function MNTA420P()
    // Parâmetro
    nOPCX := ParamIxb[1] // Inclusão, Alteração ou Exclusão

/*    If nOPCX == 3
        MsgInfo("Inclusão de O.S. Realizada.")
    ElseIf nOPCX == 4
        MsgInfo("Alteração de O.S. Realizada.")
    ElseIf nOPCX == 5
        MsgInfo("Cancelamento de O.S. Realizado.")
    EndIf*/
    
	If nOPCX == 3 .OR. nOPCX == 4 
		_cUser := UPPER(ALLTRIM(Substr(cUsername,1,15)))
		Reclock("ZZM",.T.)
		ZZM->ZZM_FILIAL := xFilial("ZZM")
		ZZM->ZZM_ORDEM  := STJ->TJ_ORDEM
		ZZM->ZZM_DATA   := DataStr(DToS(Date()))
		ZZM->ZZM_HORA   := SubStr(Time(),1,2) + ":" + Soma1(Soma1(SubStr(Time(),4,2)))
		ZZM->ZZM_STASSI := STJ->TJ_STASSIST
		ZZM->ZZM_QUEM   := _cUser
		MsUnlock()	
		
		Reclock("STJ",.F.)
		STJ->TJ_DATAALT	:= DataStr(DToS(Date()))
		MsUnlock()
		
	EndIf

Return .T.

Static Function DataStr(_cData)

Return STOD(strtran(_cData,"-",""))