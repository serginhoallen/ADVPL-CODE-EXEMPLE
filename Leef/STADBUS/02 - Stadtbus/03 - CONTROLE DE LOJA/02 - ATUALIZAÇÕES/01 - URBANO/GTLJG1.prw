#Include "Protheus.ch"
#Include "TopConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GTLJG1     ºAutor  ³Dario Jr           º Data ³  16/10/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para Gravações Personalizadas em tabelas do Módulo  º±±
±±º          ³ SIGALOJA   												  º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºObs:      ³ Parâmetro 'cRotina', define o comportamento dessa função   º±±
±±º          ³           que deve ser específico para cada processo       º±±
±±º          ³           Incrementar o comando 'Do Case' com a gravação   º±±
±±º          ³           desejada, e na chamada dessa user function,      º±±
±±º          ³           informar o cRotina referente ao Caso             º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/





User Function GTLJG1(cRotina)

Do Case
	Case cRotina == "GTLJA1"
		//Alterado em 10/04/2012 por Dario Jr - Grava registro ou somente altera
		If Inclui	.OR. Altera
			Alert('Inclusao')
			dbSelectArea("SZ5")
			dbSetOrder(8)
			dbGoTop()
		
			If !dbSeek(cFilAnt + DtoS(M->Z5_DATA) + M->Z5_CARRO + cValToChar(M->Z5_ROLETAI))
				RECLOCK("SZ5",.T.)
				SZ5->Z5_FILIAL	:=	cFilAnt
				SZ5->Z5_COD		:=	M->Z5_COD
				SZ5->Z5_MAT		:=	M->Z5_MAT
				SZ5->Z5_DATA	:=	M->Z5_DATA
				SZ5->Z5_CARRO	:=	M->Z5_CARRO
				SZ5->Z5_LINHA	:=	M->Z5_LINHA
				SZ5->Z5_HORARIO	:=	M->Z5_HORARIO
				SZ5->Z5_DTCONF	:=	M->Z5_DTCONF
				SZ5->Z5_ROLETAI	:=	M->Z5_ROLETAI
				SZ5->Z5_ROLETAF	:=	M->Z5_ROLETAF
				SZ5->Z5_VTINFOR	:=	M->Z5_VTINFOR
				SZ5->Z5_VLRARR	:=	M->Z5_VLRARR
				SZ5->Z5_VT		:=	M->Z5_VT
				SZ5->Z5_PE		:=	M->Z5_PE
				SZ5->Z5_VTTC	:=	M->Z5_VTTC
				SZ5->Z5_PETC	:=	M->Z5_PETC
				SZ5->Z5_QTPSG	:=	M->Z5_QTPSG
				SZ5->Z5_VLPSG	:=	M->Z5_VLPSG
				SZ5->Z5_VLRCAIX	:=	M->Z5_VLRCAIX
				SZ5->Z5_DIFVALE	:=	M->Z5_DIFVALE
				SZ5->Z5_DIFVLR	:=	M->Z5_DIFVLR
				SZ5->Z5_TRANEST	:=	M->Z5_TRANEST
				SZ5->Z5_KMINI	:=	M->Z5_KMINI
				SZ5->Z5_KMFIM	:=	M->Z5_KMFIM
				SZ5->Z5_TPVT	:=	M->Z5_TPVT
				SZ5->Z5_ISENTOS	:=	M->Z5_ISENTOS
				SZ5->Z5_VLRUR0	:=	M->Z5_VLRUR0
				SZ5->Z5_VLRUR30	:=	M->Z5_VLRUR30
				SZ5->Z5_QTRUR0	:=	M->Z5_QTRUR0
				SZ5->Z5_QTRUR30	:=	M->Z5_QTRUR30
				SZ5->Z5_TLINHA	:=	M->Z5_TLINHA
				SZ5->Z5_INTEGR	:=	M->Z5_INTEGR
				SZ5->Z5_VTURC	:=	M->Z5_VTURC
				SZ5->Z5_PEURC	:=	M->Z5_PEURC
				SZ5->Z5_VLPEURC	:=	M->Z5_VLPEURC
				SZ5->Z5_VLVTURC	:=	M->Z5_VLVTURC
				SZ5->Z5_URCINT	:=	M->Z5_URCINT
				SZ5->Z5_URCMEIA	:=	M->Z5_URCMEIA
				SZ5->Z5_PETC2	:=	M->Z5_PETC2
				SZ5->Z5_BASEPIS	:=	M->Z5_BASEPIS
				SZ5->Z5_ALIQPIS	:=	M->Z5_ALIQPIS
				SZ5->Z5_VALPIS	:=	M->Z5_VALPIS
				SZ5->Z5_BASECOF	:=	M->Z5_BASECOF
				SZ5->Z5_ALIQCOF	:=	M->Z5_ALIQCOF
				SZ5->Z5_VALCOF	:=	M->Z5_VALCOF
				SZ5->Z5_TOTAL	:=	M->Z5_TOTAL
				MSUNLOCK()
			Else
				
				If xFilial("SZ5") == SZ5->Z5_FILIAL .And. M->Z5_DATA == SZ5->Z5_DATA .And. M->Z5_CARRO == SZ5->Z5_CARRO;
					.And. M->Z5_ROLETAI == SZ5->Z5_ROLETAI
					RECLOCK("SZ5",.F.)
					SZ5->Z5_BASEPIS	:=	M->Z5_BASEPIS
					SZ5->Z5_ALIQPIS	:=	M->Z5_ALIQPIS
					SZ5->Z5_VALPIS	:=	M->Z5_VALPIS
					SZ5->Z5_BASECOF	:=	M->Z5_BASECOF
					SZ5->Z5_ALIQCOF	:=	M->Z5_ALIQCOF
					SZ5->Z5_VALCOF	:=	M->Z5_VALCOF
					SZ5->Z5_TOTAL	:=	M->Z5_TOTAL
					MSUNLOCK()
				Endif
			Endif
		// Incluída gravação do número da Roleta, esse processo estava antes descrito na rotina de validação, o que ocasionava a gravação mesmo que
		// o processo fosse cancelado.
			dbselectarea("ST9")
			dbsetorder(1)
			If dbseek(xFilial("ST9") + M->Z5_CARRO)
				If	ST9->T9_ZROLETA < M->Z5_ROLETAF
					RECLOCK("ST9",.F.)
					ST9->T9_ZROLETA := M->Z5_ROLETAF
					MSUNLOCK()
				Endif
			Endif
		ElseIf !Inclui .And. !Altera	//Exclusão
		//Alert('Exclusao')
			RECLOCK("SZ5",.F.)
			dbDelete()
			MSUNLOCK()
			
			/*/
			dbselectarea("ST9")
			dbsetorder(1)
			if dbseek(xFilial("ST9") + m -> z5_carro )
				reclock("ST9" , .f. )
				If MsgYesNo("A roleta atual é: "+cValToChar(st9 -> t9_roleta)+chr(10)+chr(13)+" A nova roleta é "+cValToChar(m -> z5_roletaf)+" ."+chr(10)+chr(13)+" Voce deseja alterar ? ")
					st9 -> t9_Zroleta := m -> z5_roletaf
				EndIf
				msunlock()
			endif
			/*/
		Endif
End Case


Return