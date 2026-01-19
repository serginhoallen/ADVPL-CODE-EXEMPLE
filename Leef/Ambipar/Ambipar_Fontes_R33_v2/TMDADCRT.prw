#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMDADCRT  ºAutor  ³ Experfite          º Data ³  13/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna valores para os campos do CRT                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function TMDADCRT()

Local cCampo  := ParamIXB[1]
Local aRet    := ParamIXB[2]
Local cFilDoc := ParamIXB[3]
Local cDoc    := ParamIXB[4]
Local cSerie  := ParamIXB[5]
               
Local cQuery    := ""
Local lTemDIB   := .F.
Local cAliasDIB := GetNextAlias()
Local aAreas    := {	DT6->(GetArea()),;
							DTC->(GetArea()),;
							DIK->(GetArea()),;
							GetArea() }
							

If cCampo == '07' //-- Localidade Mercadoria
	If !Empty(cDoc)
	
		//-- Verifica se possui alterações do CTR - Tabela DIB
		cQuery := "SELECT DIB_CODINF FROM "
		cQuery += RetSqlName("DIB")+" DIB "
		cQuery += " WHERE DIB.DIB_FILIAL = '"+xFilial("DIB")+"'"
		cQuery += "   AND DIB.DIB_FILDOC = '"+cFilDoc+"'"
		cQuery += "   AND DIB.DIB_DOC    = '"+cDoc   +"'"
		cQuery += "   AND DIB.DIB_SERIE  = '"+cSerie +"'"
		cQuery += "   AND DIB.DIB_CPODOC = '"+cCampo +"'"	
		cQuery += "   AND DIB.D_E_L_E_T_ = ' '" 
		cQuery += " ORDER BY DIB_FILDOC,DIB_DOC,DIB_SERIE,DIB_CPODOC,DIB_SEQUEN DESC"	
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDIB)
		If (cAliasDIB)->(!Eof())
			lTemDIB := .T.
		Else
			lTemDIB := .F.
		EndIf	
		(cAliasDIB)->(DbCloseArea())
      
      //-- Somente prossegue se não houver alterações do CRT
		If !lTemDIB
			DT6->(dbSetOrder(1))
			DTC->(dbSetOrder(3))
			DIK->(DbSetOrder(1))
			If DT6->(dbSeek(xFilial('DT6')+cFilDoc+cDoc+cSerie))
				DIK->(dbSeek(xFilial('DIK')+DT6->DT6_FILORI+DT6->DT6_LOTNFC))
				If Empty(DT6->DT6_DOCDCO) //--Carregamento Total
					DTC->(MsSeek(xFilial('DTC')+cFilDoc+cDoc+cSerie))
				Else //--Carregamento Parcial
					DTC->(MsSeek(xFilial('DTC')+DT6->DT6_FILDCO+DT6->DT6_DOCDCO+DT6->DT6_SERDCO))
				EndIf
				If Empty(DTC->DTC_NUMSOL)
					cCodReg := Posicione('SA1',1,xFilial('SA1')+DT6->(DT6_CLIREM+DT6_LOJREM),'A1_CDRDES')
					cRet    := AllTrim(Posicione('DUY',1,xFilial('DUY')+cCodReg,'DUY_DESCRI'))+' - '
					If !Empty(DUY->DUY_EST)
						cRet += DUY->DUY_EST+' - '
					EndIf
					cRet += AllTrim(E_Field('DUY_PAIS','YA_DESCR'))+' - '
					cRet += Dtoc(DTC->DTC_DATENT)
					aRet[1] := cRet
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

//-- Restaura Ponteiros dos Aliases
aEval(aAreas, {|xArea| RestArea(xArea) } )

Return aRet
