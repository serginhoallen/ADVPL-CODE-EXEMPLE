/*/{Protheus.doc} xPutSx1
(Funcao cria perguntas na SX1)
(Funcao PUTSX1 da totva foi descontinuada)
@type function
@author Jan Ravier
@since 24/10/2018
@return ${return}, ${return_description}
/*/
User Function xPutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,;
		cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,;
		cF3, cGrpSxg,cPyme,;
		cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,;
		cDef02,cDefSpa2,cDefEng2,;
		cDef03,cDefSpa3,cDefEng3,;
		cDef04,cDefSpa4,cDefEng4,;
		cDef05,cDefSpa5,cDefEng5,;
		aHelpPor,aHelpEng,aHelpSpa,cHelp)

	Local aArea := getArea()
	Local cKey  := ''
	Local lPort := .f.
	Local lSpa  := .f.
	Local lIngl := .f.

	cKey  := 'P.' + alltrim(cGrupo) + alltrim(cOrdem) + '.'

	cPyme    := Iif(cPyme   == Nil,'',cPyme)
	cF3      := Iif(cF3     == NIl,'',cF3)
	cGrpSxg  := Iif(cGrpSxg == Nil,'',cGrpSxg)
	cCnt01   := Iif(cCnt01  == Nil,'',cCnt01)
	cHelp	:= Iif(cHelp   == Nil,'',cHelp)

	dbSelectArea('SX1')
	dbSetOrder(1)

	// Ajusta o tamanho do grupo. Ajuste emergencial para validação dos fontes.
	cGrupo := padR(cGrupo,Len(SX1->X1_GRUPO),'')

	If !(dbSeek(cGrupo + cOrdem))

		cPergunt := iIf(! '?' $ cPergunt .and. !(Empty(cPergunt)),alltrim(cPergunt) + ' ?',cPergunt)
		cPerSpa  := iIf(! '?' $ cPerSpa  .and. !(Empty(cPerSpa)) ,alltrim(cPerSpa)  + ' ?',cPerSpa)
		cPerEng  := iIf(! '?' $ cPerEng  .and. !(Empty(cPerEng)) ,alltrim(cPerEng)  + ' ?',cPerEng)

		reclock('SX1',.T.)

		Replace X1_GRUPO   With cGrupo
		Replace X1_ORDEM   With cOrdem
		Replace X1_PERGUNT With cPergunt
		Replace X1_PERSPA  With cPerSpa
		Replace X1_PERENG  With cPerEng
		Replace X1_VARIAVL With cVar
		Replace X1_TIPO    With cTipo
		Replace X1_TAMANHO With nTamanho
		Replace X1_DECIMAL With nDecimal
		Replace X1_PRESEL  With nPresel
		Replace X1_GSC     With cGSC
		Replace X1_VALID   With cValid
		Replace X1_VAR01   With cVar01
		Replace X1_F3      With cF3
		Replace X1_GRPSXG  With cGrpSxg

		If Fieldpos('X1_PYME') > 0
			If cPyme != Nil
				Replace X1_PYME With cPyme
			Endif
		Endif

		Replace X1_CNT01   With cCnt01

		If cGSC == 'C'			// Mult Escolha
			Replace X1_DEF01   With cDef01
			Replace X1_DEFSPA1 With cDefSpa1
			Replace X1_DEFENG1 With cDefEng1
			Replace X1_DEF02   With cDef02
			Replace X1_DEFSPA2 With cDefSpa2
			Replace X1_DEFENG2 With cDefEng2
			Replace X1_DEF03   With cDef03
			Replace X1_DEFSPA3 With cDefSpa3
			Replace X1_DEFENG3 With cDefEng3
			Replace X1_DEF04   With cDef04
			Replace X1_DEFSPA4 With cDefSpa4
			Replace X1_DEFENG4 With cDefEng4
			Replace X1_DEF05   With cDef05
			Replace X1_DEFSPA5 With cDefSpa5
			Replace X1_DEFENG5 With cDefEng5
		Endif

		Replace X1_HELP  With cHelp

		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)

		msUnlock()

	Else

		lPort := ! '?' $ X1_PERGUNT .and. !(Empty(SX1->X1_PERGUNT))
		lSpa  := ! '?' $ X1_PERSPA  .and. !(Empty(SX1->X1_PERSPA))
		lIngl := ! '?' $ X1_PERENG  .and. !(Empty(SX1->X1_PERENG))

		If lPort .Or. lSpa .Or. lIngl

			recLock('SX1',.F.)

			If lPort
				SX1->X1_PERGUNT:= alltrim(SX1->X1_PERGUNT) + ' ?'
			EndIf

			If lSpa
				SX1->X1_PERSPA := alltrim(SX1->X1_PERSPA) + ' ?'
			EndIf

			If lIngl
				SX1->X1_PERENG := alltrim(SX1->X1_PERENG) + ' ?'
			EndIf

			msUnLock()

		EndIf

	Endif

	restArea(aArea)

Return