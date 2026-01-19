#INCLUDE "PROTHEUS.CH"
#Include "Totvs.ch"

User function F811MAILTO
	Local cmail:= iif(len(alltrim(SA1->A1_EMAIL))>0,alltrim(SA1->A1_EMAIL) +  ';','') + alltrim(SA1->A1_MAILCOB)
	Local cFWPDESCRI := UPPER(alltrim(FWP->FWP_DESCRI))
	Local lLembrete : = ( "LEMBRETE" $ cFWPDESCRI ) 
	Local lReminder :=  ("REMINDER" $ cFWPDESCRI ) 
	Local lModel1 	: = ( "MODELO 1" $ cFWPDESCRI )
	Local lModel2 	: = ( "MODELO 2" $ cFWPDESCRI )
	local nNx
	Local nY
	cSubject:=FWP->FWP_TXTASS
	// Bloco para atualizar a Observação , Assis em 30/12/2022
	if !(aProcesso == Nil) .and. (lLembrete .or. lModel1 .or. lModel2 )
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
							cObsCob := alltrim(SE1->E1_OBC)
							cData:= iif( (cEmpant$'01|05'), "Data ","Date ") + cvaltochar(month(date()))+'/'+cvaltochar(day(date())) + ": "
							  //  iif(isblind()," Schedule.",", user: " +cvaltochar(RetCodUsr())+" "+ UsrRetName(RetCodUsr()) ) + CHR(13) + CHR(10)
							if lLembrete
								cAviMsg:=iif( (cEmpant$'01|05'), "Aviso vencimento enviado.","Due data reminder Sent.") + CHR(13) + CHR(10)
							elseif lModel1
								cAviMsg:=iif( (cEmpant$'01|05'), "Carta de cobrança #1 enviada.","Collecton letter #1 Sent.") + CHR(13) + CHR(10)
							elseif lModel2
								cAviMsg:=iif( (cEmpant$'01|05'), "Carta de cobrança #2 enviada.","Collecton letter #2 Sent.") + CHR(13) + CHR(10)
							endif
							cObsCob += cData + " " +cAviMsg
							SE1->E1_OBC :=cObsCob
							SE1->(MSUNLOCK())
						endif
					endif
				endif
			Next nY
		Next nNx
		restarea(aAreM811)
	endif
	// Fim Bloco update Obs.
return(cmail)

user function F811QRY
	Local aTrbFwp := getarea()
	Local lLayoutOk :=.F.
	Local cSubAss := ''
	local cCodCarta := ''
	local cFilFWP :=''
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
			cSubAss:=  alltrim(FWP->FWP_TXTASS)
			Exit
		EndIf
		(cTrabFWP)->(dbSkip())
	EndDo
	if  !Empty(cSubAss)   //cEmpAnt == '02' .and.
		PutMV('MV_RELBODY',cSubAss)
	endif
	restarea(aTrbFwp)
return('')
