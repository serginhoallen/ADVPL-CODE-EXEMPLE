#Include 'Protheus.ch'

// Feito para adaptar a situação de levar campos da DTQ para o Comp. Viagem, para calculo do Frete a Pagar conforme tabela Personalizada


User Function TM141GRV()

Local nOpcx     := ParamIXB[1] 
Local nOpcVge   := 4
Local cFilOri   := DTQ->DTQ_FILORI
Local cViagem   := DTQ->DTQ_VIAGEM
Local	cObs      := MsMM(DTQ->DTQ_CODOBS,80)
Local lConfirma := .T.
Local aAreaDTR  := DTR->(GetArea())

DTR->(dbSetOrder(1))

If nOpcx == 3 .And. DTR->(!dbSeek(xFilial('DTR')+cFilOri+cViagem))
	If MsgYesNo('Deseja infomar veículos e motoristas agora?')
		TMSA240Mnt( 'DTR', DTR->( Recno() ), nOpcVge, cFilOri, cViagem,,,,,cObs,,,lConfirma)
	EndIf		
EndIf

RestArea(aAreaDTR)

Return NIL	
