#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMBLQDOC  ºAutor  ³ Experfite          º Data ³  02/26/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Analisa o bloqueio do cliente                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function TMBLQDOC()

Local lBloq    := .T.
Local aBlqDoc  := ParamIXB
Local cCliente := aBlqDoc[2]
Local cLoja    := aBlqDoc[3]
Local cCusto   := ''
Local cItCta   := ''
Local cClVl    := '' 
Local cServic  := aBlqDoc[9]
Local cDocTMS  := Posicione('DC5',1,xFilial('DC5')+cServic,'DC5_DOCTMS')
Local cCodPro  := Posicione('DUI',1,xFilial('DUI')+cDocTMS,'DUI_CODPRO')

If SA7->(FieldPos('A7_XCC')) > 0
	SA7->(dbSetOrder(1))
	If SA7->(dbSeek(xFilial('SA7')+cCliente+cLoja+cCodPro))
		lTemSA7 := .T.
	Else
		cCliGen  := AllTrim(SuperGetMv('MV_CLIGEN',,''))
		cCliente := Substr(cCliGen,1,Len(SD2->D2_CLIENTE))
		cLoja    := Substr(cCliGen,Len(SD2->D2_CLIENTE)+1,Len(SD2->D2_LOJA))
		If !Empty(cCliGen) 
			lTemSA7 := SA7->(dbSeek(xFilial('SA7')+cCliente+cLoja+cCodPro))
		EndIf
	EndIf
	If lTemSA7
		If !Empty(SA7->A7_XCC) .And. !Empty(SA7->A7_XITCTA) .And. !Empty(SA7->A7_XCLVL)
			lBloq := .F. //-- Retira o Bloqueio
		EndIf
	EndIf
Else
	lBloq := .F. //-- Retira o Bloqueio	
EndIf		

Return lBloq
