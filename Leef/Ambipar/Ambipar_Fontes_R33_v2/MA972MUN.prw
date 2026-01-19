#Include 'Protheus.ch' 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MA972MUN  ºAutor  ³ Experfite          º Data ³  17/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada para permitir retornar o codigo do        º±±
±±º          ³ municipio                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MA972MUN()

Local cAliasSF3    := ParamIXB[1]
Local aAreaDT6     := {}
Local cFilDoc      := (cAliasSF3)->F3_FILIAL
Local cDoc         := (cAliasSF3)->F3_NFISCAL
Local cSerie       := (cAliasSF3)->F3_SERIE
Local cCliente     := (cAliasSF3)->F3_CLIEFOR
Local cLoja        := (cAliasSF3)->F3_LOJA
Local lSolicitante := .F.
Local cCod_Mun     := '' 
Local cFieldMun    := ''
Local nPosField    := 0
Local cFieldSA1    := ''
Local cFieldDUE    := ''
Local cFieldDUL    := ''

cFieldMun := AllTrim(SuperGetMv("MV_CODMUN",,""))
nPosField := At("_",cFieldMun)
cFieldSA1 := Iif(Empty(cFieldMun) .Or. nPosField == 0,"A1_x",cFieldMun) 

cFieldMun := AllTrim(SuperGetMv("ES_CODMUN",,""))
nPosField := At("_",cFieldMun)
cFieldDUE := Iif(nPosField > 0,"DUE_"+Substr(cFieldMun,nPosField+1),"DUE_x")
cFieldDUL := Iif(nPosField > 0,"DUL_"+Substr(cFieldMun,nPosField+1),"DUL_x")

DT6->(dbSetOrder(1)) //DT6_FILIAL+DTC_FILDOC+DTC_DOC+DTC_SERIE
If DT6->(dbSeek(xFilial("DT6")+cFilDoc+cDoc+cSerie))
	If !Empty(DT6->(DT6_FILDCO+DT6_DOCDCO+DT6_SERDCO))
		aAreaDT6 := DT6->(GetArea())
		If DT6->(dbSeek(xFilial('DT6')+DT6->(DT6_FILDCO+DT6_DOCDCO+DT6_SERDCO))) //-- Busca o Conhecimento Original
			DTC->(dbSetOrder(1))
			If DTC->(MsSeek(xFilial('DTC')+DT6->(DT6_FILORI + DT6_LOTNFC))) .And. !Empty(DTC->DTC_NUMSOL) .And. DTC->DTC_SELORI == "3"
				lSolicitante := .T.
			EndIf
		EndIf
		RestArea(aAreaDT6)
	Else
		DTC->(dbSetOrder(3))
		If DTC->(MsSeek(xFilial("DTC")+cFilDoc+cDoc+cSerie)) .And. !Empty(DTC->DTC_NUMSOL) .And. DTC->DTC_SELORI == "3"
			lSolicitante := .T.
		EndIf
	EndIf

	If lSolicitante
		//-- Posiciona na Ordem de Coleta
		DT5->(dbSetOrder(1))
		If DT5->(MsSeek(xFilial("DT5")+DTC->DTC_FILORI+DTC->DTC_NUMSOL))
			If Empty(DT5->DT5_SEQEND)
				DUE->(dbSetOrder(1))
				If DUE->(dbSeek(xFilial("DUE")+DT5->(DT5_DDD+DT5_TEL)))
					If DUE->(FieldPos(cFieldDUE)) > 0                     
						cCod_Mun := DUE->(FieldGet(FieldPos(cFieldDUE)))
					Else
						cCod_Mun := DUE->DUE_CODMUN
					EndIf												
				EndIf
			Else
				DUL->(dbSetOrder(1))
				If DUL->(dbSeek(xFilial("DUL")+DT5->(DT5_DDD+DT5_TEL+DT5_SEQEND)))
					If DUL->(FieldPos(cFieldDUE)) > 0                     
						cCod_Mun := DUL->(FieldGet(FieldPos(cFieldDUL)))
					Else
						cCod_Mun := DUL->DUL_CODMUN
					EndIf												
				EndIf
			EndIf
		EndIf
	EndIf
EndIf
If Empty(cCod_Mun)			
	SA1->(dbSetOrder(1))
	If SA1->(dbSeek(xFilial("SA1")+cCliente+cLoja))
		If SA1->(FieldPos(cFieldSA1)) > 0                     
			cCod_Mun := SA1->(FieldGet(FieldPos(cFieldSA1)))
		Else
			cCod_Mun := SA1->A1_COD_MUN
		EndIf
	EndIf
EndIf

Return cCod_Mun
