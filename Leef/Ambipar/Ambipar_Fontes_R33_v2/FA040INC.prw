#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA040INC  ºAutor  ³ Experfite          º Data ³  25/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ P.E. para tratamento de inclusao de titulos a receber      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FA040INC()

Local lRet     := .T.
Local cMsgErr  := ''
Local cTipNoCC := SuperGetMv('ES_TIPNOCC',,'') //-- Tipos de titulo que nao exigem centro de custo na inclusao manual
Local lCheckCC := .T.

If lF040Auto
	lCheckCC := .F.
EndIf

If lCheckCC
	lCheckCC := Posicione('SED',1,xFilial('SED')+M->E1_NATUREZ,'ED_XCCOBR') == '1' //-- Verifica se o centro de custo é obrigatório de acordo com a natureza
	If lCheckCC
		If AllTrim(M->E1_TIPO) $ cTipNoCC //-- Verifica se o tipo de titulo nao exige Centro de Custo
			lCheckCC := .F.
		EndIf
	EndIf
	If lCheckCC
		If !Empty(M->E1_ORIGEM)
			lCheckCC := ("FINA040" $ M->E1_ORIGEM) //-- Verifica se o titulo foi incluido manualmente
		EndIf
	EndIf
	If alltrim(M->E1_TIPO) $ "AB-"
		lCheckCC := .T.
	Endif
EndIf

									 

If lCheckCC
	If Empty(M->E1_CCC)
		cMsgErr += RetTitle('E1_CCC')
	EndIf  
	If Empty(M->E1_ITEMC)
		If !Empty(cMsgErr)
			cMsgErr += ', '
		EndIf
		cMsgErr += RetTitle('E1_ITEMC')
	EndIf
	If Empty(M->E1_CLVLCR)
		If !Empty(cMsgErr)
			cMsgErr += ', '
		EndIf
		cMsgErr += RetTitle('E1_CLVLCR')
	EndIf
	If M->E1_TIPO$ "AB-".and.Empty(M->E1_CCC)
		lRet := .F.
		cMsgErr += RetTitle("E1_CCC")		
	EndIf
	If !Empty(cMsgErr)
		MsgAlert('É necessário preencher o(s) seguinte(s) campo(s):'+Chr(13)+Chr(10)+cMsgErr,'ATENÇÃO')
		lRet := .F.
	EndIf		
EndIf

Return lRet     


