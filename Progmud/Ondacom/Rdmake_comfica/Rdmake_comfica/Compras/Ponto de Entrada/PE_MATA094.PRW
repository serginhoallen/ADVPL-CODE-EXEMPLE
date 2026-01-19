#Include "protheus.ch"
#include "rwmake.ch"
#Include 'FWMVCDef.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT094END  ºAutor  ³Elizabete O. Brito  º Data ³  10/01/20   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada para tratar o workflow quando realizar a   º±±
±±º			  aprovação por dentro do sistema e não por e-mail            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT094END
Local cNumDoc := PARAMIXB[1]
Local cTipDoc := PARAMIXB[2]
Local cOpcSel := ALLTRIM(STR(PARAMIXB[3]))
Local cFilSCR := PARAMIXB[4]
Local cGrupo  := SCR->CR_GRUPO
Local nItPed  := 0, nItLib := 0
Local aItensWF := {}
Local nRegSCR := SCR->(recno())
Local lSCRPend := .F.
Local cFilDBM := xFilial("DBM"), cFilSC1 := xFilial("SC1")

If cTipDoc == 'IP'
 	If cOpcSel $ '1/3/5/6'
		cItemPed := ""
		If DBM->( DbSeek( cFilDBM + SCR->(CR_TIPO + CR_NUM + CR_GRUPO) ) ) 
			While !DBM->(Eof()) .And. DBM->(DBM_FILIAL + DBM_TIPO + DBM_NUM + DBM_GRUPO) == cFilDBM + SCR->(CR_TIPO + CR_NUM + CR_GRUPO) 
				If DBM->DBM_USAPRO == SCR->CR_APROV .AND. SC7->( DbSeek( xFilial("SC7") + LEFT(DBM->DBM_NUM,LEN(SC7->C7_NUM)) + DBM->DBM_ITEM ) )
					nItPed++
					If SC7->C7_CONAPRO = "L"
						nItLib++
					EndIf
					lRateio  := !Empty(DBM->DBM_ITEMRA)
					If lRateio
						If cItemPed <> DBM->DBM_ITEM
							cItemPed  := DBM->DBM_ITEM
							AADD( aItensWF, SC7->(recno()) )
						Else
							DBM->(DbSkip())
							Loop
						EndIf
					Else
						AADD( aItensWF, SC7->(recno()) )
					EndIf
				EndIf
				DBM->(dbSkip())
			EndDo
			If cOpcSel $ '1/3'
				Conout('*** Aprovação realizada por dentro do Protheus. PC: ' + ALLTRIM(cNumDoc) + ', cGrupo: ' + cGrupo + ' ***')
				If nItPed == nItLib
					Conout("*** PC " + ALLTRIM(cNumDoc) + ", Grupo: " + cGrupo + " totalmente liberado. Envio de e-mail de retorno ao comprador.***")
					U_MRetWFPC("L", aItensWF)
				Else
					U_WFW120P()
				Endif
			Else
				Conout('*** Rejeição realizada por dentro do Protheus. PC: ' + ALLTRIM(cNumDoc) + ', cGrupo: ' + cGrupo + ' ***')
				If SCR->( DbSeek( cFilSCR + cTipDoc + cNumDoc ) )
					lSCRPend := .F.
					DO WHILE !SCR->(eof()) .AND. SCR->(CR_FILIAL + CR_TIPO + CR_NUM) == cFilSCR + cTipDoc + cNumDoc
						If SCR->CR_GRUPO == cGrupo .AND. EMPTY(SCR->CR_DATALIB)
							lSCRPend := .T.
							Exit
						EndIf
						SCR->(dbSkip())
					ENDDO
					SCR->(dbGoto(nRegSCR))
					If !lSCRPend
						Conout("*** PC " + ALLTRIM(cNumDoc) + ", Grupo: " + cGrupo + " bloqueado/rejeitado. Envio de e-mail de retorno ao comprador.***")
						U_MRetWFPC("B", aItensWF)
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

/*
ElseIf cTipDoc == 'SC'		// EOB - 10/03/2021 - Verifica se há mais níveis para enviar WF da SC
 	If cOpcSel $ '1/3/5/6'
		lSCRPend := .F.
		If SCR->( DbSeek( cFilSCR + cTipDoc + cNumDoc ) )
   			While !SCR->(eof()) .AND. SCR->(CR_FILIAL + CR_TIPO + CR_NUM) == cFilSCR + cTipDoc + cNumDoc
				If SCR->CR_GRUPO == cGrupo .AND. EMPTY(SCR->CR_DATALIB)
					lSCRPend := .T.
					Exit
				EndIf
				SCR->(dbSkip())
			EndDo
		EndIf
		SCR->(dbGoto(nRegSCR))

		IF SC1->( DbSeek( cFilSC1 + ALLTRIM(cNumDoc) ) )
			nRegSC1 := SC1->(recno())
			While !SC1->(Eof()) .And. SC1->(C1_FILIAL + C1_NUM) == cFilSC1 + LEFT(cNumDoc,LEN(SC1->C1_NUM))
				AADD( aItensWF, SC1->(recno()))
				SC1->(dbSkip())
			EndDo
			SC1->(dbGoto(nRegSC1))
		EndIf
		
		If cOpcSel $ '1/3'
 			Conout('*** Aprovação realizada por dentro do Protheus. SC: ' + ALLTRIM(cNumDoc) + ', cGrupo: ' + cGrupo + ' ***')
			If lSCRPend 
				//Chama a funcao para ver se tem mais algum nivel
				ExecBlock("M110STTS",.F.,.F.,{ALLTRIM(cNumDoc),9,.F.,.F.})
			EndIf
		Else
			Conout('*** Rejeição realizada por dentro do Protheus. SC: ' + ALLTRIM(cNumDoc) + ', cGrupo: ' + cGrupo + ' ***')
			If !lSCRPend	
				U_MRetWFSC("R", aItensWF)
			EndIf
		EndIf
	 EndIf
*/
EndIf	

Return
