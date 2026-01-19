#INCLUDE "PROTHEUS.CH"
#Include "Totvs.ch"

User function F811MAILTO
	Local cmail:= iif(len(alltrim(SA1->A1_EMAIL))>0,alltrim(SA1->A1_EMAIL) +  ';','') + alltrim(SA1->A1_MAILCOB)
	Local cFWPDESCRI := UPPER(alltrim(FWP->FWP_DESCRI))
	Local lReminder  := (( 'REMINDER' $ cFWPDESCRI ) .or.  ( "LEMBRETE" $ cFWPDESCRI ))
	Local lModeA 	 := ( 'MODELO 1' $ cFWPDESCRI )
	Local lModeB 	 := ( 'MODELO 2' $ cFWPDESCRI )
	local lE1OBC	 := (SE1->(FieldPos("E1_OBC")) > 0)
	local lE1OBS	 := (SE1->(FieldPos("E1_OBS")) > 0)
	local nNx
	Local nY
	cSubject:=FWP->FWP_TXTASS
	// Bloco para atualizar a Observação , Assis em 30/12/2022
	If lE1OBC .or. lE1OBS
		if !(aProcesso == Nil) .and. (lReminder .or. lModeA .or. lModeB )
			aAreM811:=getarea()
			For nNx := 1 To Len(aProcesso)
				// Caso não haja nenhum título selecionado para o cliente
				If Empty(aProcesso[nNx][2])
					Loop
				EndIf
				For nY := 1 To Len(aProcesso[nNx][2])
					FK7->(DbSetOrder(1))
					FK7->(DbSeek(xFilial('FK7',aProcesso[nNx][2][nY][3]) + aProcesso[nNx][2][nY][2]))
					SE1->(DbSetOrder(1))
					if SE1->(DbSeek(RTrim(FinFK7Key(FK7->FK7_CHAVE,''))))
						if (SE1->E1_CLIENTE == SA1->A1_COD)
							If RecLock("SE1",.F.)
								if lE1OBC
									cObsCob := alltrim(SE1->E1_OBC)
								else
									cObsCob := alltrim(SE1->E1_OBS)
								endif
								cData:= strzero(month(date()),2)+'/'+strzero(day(date()),2) + ": "
								//  iif(isblind()," Schedule.",", user: " +cvaltochar(RetCodUsr())+" "+ UsrRetName(RetCodUsr()) ) + CRLF
								if lReminder
									cAviMsg:=iif( (cEmpant$'01|05'), "Aviso vencimento enviado.","Due data reminder sent.") 
								elseif lModeA
									cAviMsg:=iif( (cEmpant$'01|05'), "Carta de cobrança #1 enviada.","Collection letter #1 sent.") 
								elseif lModeB
									cAviMsg:=iif( (cEmpant$'01|05'), "Carta de cobrança #2 enviada.","Collection letter #2 sent.") 
								endif
								cObsCob := cData + cAviMsg + iif(len(cObsCob)> 0 ,'; ','') + cObsCob
								if lE1OBC								
									SE1->E1_OBC :=cObsCob
								else
									SE1->E1_OBS :=cObsCob
								endif
								SE1->(MSUNLOCK())
							endif
						endif
					endif
				Next nY
			Next nNx
			restarea(aAreM811)
		endif
	endif
	// Fim Bloco update Obs.
return(cmail)

user function F811QRY
	Local aTrbFwp := getarea()
	Local lLayoutOk :=.F.
	Local cSubAss := ''
	local cCodCarta := ''
	local cFilFWP :=''
    Local dDataAtu    := date()
	(cTrabFWP)->(dbGoTop())
	While !(cTrabFWP)->(Eof())
		If l811Auto
			lLayoutOk := .T.
		Else
			lLayoutOk := (cTrabFWP)->FWP_OK == oMrkLayout:cMark
		Endif
		If lLayoutOk
			cFilFWP   := (cTrabFWP)->FWP_FILIAL
			cCodCarta := (cTrabFWP)->FWP_CODCRT
			FWP->(DbSetOrder(1))
			FWP->(dbseek(xFilial('FWP',cFilFWP)+cCodCarta))
			cSubAss:=  alltrim(FWP->FWP_TXTASS) + " "+DTOC(dDataAtu)
			Exit
		EndIf
		(cTrabFWP)->(dbSkip())
	EndDo
	if  !Empty(cSubAss)   //cEmpAnt == '02' .and.
		PutMV('MV_RELBODY',cSubAss)
	endif
	restarea(aTrbFwp)
return('')
