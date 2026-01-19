#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMALTBAS  ºAutor  ³ Experfite          º Data ³  16/11/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Permitir alterar a base de calculo de um determinado       º±±
±±º          ³ componente                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//Não utiliza mais pois está sendo calculado pela tabela personalizada
User Function TMALTBAS()

Local nBasCal  := 0
Local cFilOri  := ''
Local cViagem  := ''
Local cCodPro  := '' 
Local aTmAltBs := {}
Local cBasCmp  := SuperGetMv('ES_BASCMP',,'') //-- Componentes que terão a base de calculo do frete a pagar alterada
Local cDedCmp  := SuperGetMv('ES_DEDCMP',,'') //-- Componentes que serão deduzidos da base de cálculo do frete a pagar

If ValType(Var_IXB) == 'A'
	cFilOri := Var_IXB[1]
	cViagem := Var_IXB[2] 
EndIf

If !Empty(cBasCmp) .And. !Empty(cViagem)  
	aTmAltBs := Array(11)
	Afill(aTmAltBs,0)
	aTmAltBs[11] := cBasCmp
	DUD->(dbSetOrder(2))
	DF1->(dbSetOrder(3))
	DT8->(dbSetOrder(1))
	DUD->(dbSeek(cSeekDUD := xFilial('DUD')+cFilOri+cViagem))
	While DUD->(!Eof()) .And. DUD->(DUD_FILIAL+DUD_FILORI+DUD_VIAGEM) == cSeekDUD
		If DF1->(dbSeek(xFilial('DF1')+DUD->(DUD_FILDOC+DUD_DOC+DUD_SERIE))) .And. !Empty(DF1->DF1_NUMCOT)
			cCodPro := Posicione('DF2',1,xFilial('DF2')+DF1->(DF1_NUMAGE+DF1_ITEAGE),'DF2_CODPRO')
		   If Empty(cDedCmp)
			   If DT8->(dbSeek(xFilial('DT8')+DF1->(DF1_FILORI+DF1_NUMCOT)+cCodPro+'TF'))
	   			aTmAltBs[01] := DT8->DT8_VALPAS
				EndIf
			Else
			   DT8->(dbSeek(cSeekDT8 := xFilial('DT8')+DF1->(DF1_FILORI+DF1_NUMCOT)+cCodPro))
			   While DT8->(!Eof()) .And. DT8->(DT8_FILIAL+DT8_FILORI+DT8_NUMCOT+DT8_CODPRO) == cSeekDT8
			   	If DT8->DT8_CODPAS <> 'TF' .And. !(DT8->DT8_CODPAS $ cDedCmp)
			   		nBasCal += DT8->DT8_VALPAS
					EndIf
					DT8->(dbSkip())
				EndDo
   			aTmAltBs[01] := nBasCal
			EndIf	   			
			Exit
		EndIf
		DUD->(dbSkip())
	EndDo
EndIf

Return aTmAltBs
