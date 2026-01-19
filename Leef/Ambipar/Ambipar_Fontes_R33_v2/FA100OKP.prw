#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA100OKP  ºAutor  ³ Experfite          º Data ³  23/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ P.E. para validação da inclusão de um movimento bancario   º±±
±±º          ³ a pagar                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FA100OKP()

Local lRet := .T. 

lRet := U_AMBChkMv('P')

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AMBChkMv ºAutor  ³ Experfite          º Data ³  23/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica movimento bancario lançado                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FA100OKP e FA100OKR                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBChkMv(cTipMov)

Local   lRet    := .T.
Local   cMsgErr := ''
Local   cCondNt := Posicione('SED',1,xFilial('SED')+M->E5_NATUREZ,'ED_COND')
Default cTipMov := 'P' //-- Movto a pagar

If Empty(M->E5_CREDITO) .And. Empty(M->E5_DEBITO)
	MsgAlert('É necessário preencher o campo '+RetTitle('E5_CREDITO')+' ou o campo '+RetTitle('E5_DEBITO'),'ATENÇÃO')
	lRet := .F.
EndIf
If lRet		
	If !Empty(M->E5_DEBITO) .And. Posicione('SED',1,xFilial('SED')+M->E5_NATUREZ,'ED_XCCOBR') == '1' //-- Centro de custo Obrigatório
		If Empty(M->E5_CCD)
			cMsgErr += RetTitle('E5_CCD')
		EndIf  
		If Empty(M->E5_ITEMD)
			If !Empty(cMsgErr)
				cMsgErr += ', '
			EndIf
			cMsgErr += RetTitle('E5_ITEMD')
		EndIf
		If Empty(M->E5_CLVLDB)
			If !Empty(cMsgErr)
				cMsgErr += ', '
			EndIf
			cMsgErr += RetTitle('E5_CLVLDB')
		EndIf 
	EndIf
	If !Empty(M->E5_CREDITO) .And. Posicione('SED',1,xFilial('SED')+M->E5_NATUREZ,'ED_XCCOBR') == '1' //-- Centro de custo Obrigatório
		If Empty(M->E5_CCC)
			cMsgErr += RetTitle('E5_CCC')
		EndIf  
		If Empty(M->E5_ITEMC)
			If !Empty(cMsgErr)
				cMsgErr += ', '
			EndIf
			cMsgErr += RetTitle('E5_ITEMC')
		EndIf
		If Empty(M->E5_CLVLCR)
			If !Empty(cMsgErr)
				cMsgErr += ', '
			EndIf
			cMsgErr += RetTitle('E5_CLVLCR')
		EndIf 
	EndIf
	If !Empty(cMsgErr)
		MsgAlert('É necessário preencher o(s) seguinte(s) campo(s):'+Chr(13)+Chr(10)+cMsgErr,'ATENÇÃO')
		lRet := .F.
	EndIf		
EndIf

Return lRet
