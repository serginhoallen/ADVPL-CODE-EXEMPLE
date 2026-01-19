#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA050INC  ºAutor  ³ Experfite          º Data ³  25/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ P.E. para tratamento de inclusao de titulos a pagar        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FA050INC()

Local lRet     := .T.  
Local cMsgErr  := ''
Local cTipNoCC := SuperGetMv('ES_TIPNOCC',,'') //-- Tipos de titulo que nao exigem centro de custo na inclusao manual
Local lCheckCC := .T.

If lF050Auto .or. M->E2_RATEIO == 'S' 
	lCheckCC := .F.
EndIf

If lCheckCC 
	lCheckCC := Posicione('SED',1,xFilial('SED')+M->E2_NATUREZ,'ED_XCCOBR') == '1' //-- Verifica se o centro de custo é obrigatório de acordo com a natureza
	If lCheckCC
		If AllTrim(M->E2_TIPO) $ cTipNoCC //-- Verifica se o tipo de titulo nao exige Centro de Custo
			lCheckCC := .F.
		EndIf
	EndIf
	If lCheckCC
		If !Empty(M->E2_ORIGEM)
			lCheckCC := ("FINA050" $ M->E2_ORIGEM) //-- Verifica se o titulo foi incluido manualmente
		EndIf			
	EndIf
EndIf									 

If lCheckCC
	If Empty(M->E2_CCD)
		cMsgErr += RetTitle('E2_CCD')
	EndIf  
	If Empty(M->E2_ITEMD)
		If !Empty(cMsgErr)
			cMsgErr += ', '
		EndIf
		cMsgErr += RetTitle('E2_ITEMD')
	EndIf
	If Empty(M->E2_CLVLDB)
		If !Empty(cMsgErr)
			cMsgErr += ', '
		EndIf
		cMsgErr += RetTitle('E2_CLVLDB')
	EndIf
	If !Empty(cMsgErr)
		MsgAlert('É necessário preencher o(s) seguinte(s) campo(s):'+Chr(13)+Chr(10)+cMsgErr,'ATENÇÃO')
		lRet := .F.
	EndIf		
EndIf

Return lRet
