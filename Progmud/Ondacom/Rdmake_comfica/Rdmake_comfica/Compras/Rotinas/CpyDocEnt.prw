#include "protheus.ch"

/*/{Protheus.doc} CpyDocEnt
Copia o Doc de Entrada
@type function
@version 1.-
@author Elias
@since 11/25/2024
/*/
User Function CpyDocEnt(cNumDoc, cNumSerie, cFornece, cLoja)

	Local aCabec    := {}
	Local aLinha    := {}
	Local aItens    := {}
	Local aArea     := GetArea()
	Local cItem     := ''
	Local nX        := 1

	Default cNumDoc     := SF1->F1_DOC
	Default cNumSerie   := SF1->F1_SERIE
	Default cFornece    := SF1->F1_FORNECE
	Default cLoja       := SF1->F1_LOJA
	Private cSerie      := Space(3)
	Private cNumero     := Space(9)
	Private lMsErroAuto := .f.
	Private __LMT103CAN := .f.
	Private aHeadDHR    := {}
	Private l103Auto := .F.
	Private l116Auto := .F.
	Private _lTesRes := .F.
	Private aHeadAux := {}
	If FwisInCallStack("MATA140")
		Return
	Endif

	SF1->(DbSetOrder(1))
	SF1->(DbSeek(SF1->F1_FILIAL+cNumDoc+cNumSerie+cFornece+cLoja))

	SD1->(DbSetOrder(1))
	SD1->(DbSeek(SF1->F1_FILIAL+cNumDoc+cNumSerie+cFornece+cLoja))

	SX3->(DbSetOrder(1))
	SX3->(DbSeek("SF1"))

	mAuxPAR01   := MV_PAR01
	mAuxPAR02   := MV_PAR02

	If MsgYesno("Formulario proprio?", "Totvs")
		Sx5NumNota(@cSerie,SuperGetMV("MV_TPNRNFS"))
        cNumero := STRZERO(Val(cNumero),9)
	Else
		If Empty(cNumero)
			If !PergX()
				Return
			Endif
			cNumero := MV_PAR01
			cSerie  := MV_PAR02	
		Endif
	Endif

	MV_PAR01 := NIL
	MV_PAR02 := NIL

	MV_PAR01 := mAuxPAR01
	MV_PAR02 := mAuxPAR02

	aadd(aCabec,{"F1_TIPO" ,      SF1->F1_TIPO ,NIL})
	aadd(aCabec,{"F1_FORMUL" ,    SF1->F1_FORMUL ,NIL})
	aadd(aCabec,{"F1_DOC" ,       cNumero,NIL})
	aadd(aCabec,{"F1_SERIE" ,     cSerie ,NIL})
	aadd(aCabec,{"F1_EMISSAO" ,   dDataBase,NIL})
	aadd(aCabec,{"F1_DTDIGIT" ,   dDataBase,NIL})
	aadd(aCabec,{"F1_FORNECE" ,   SF1->F1_FORNECE ,NIL})
	aadd(aCabec,{"F1_LOJA" ,      SF1->F1_LOJA ,NIL})
	aadd(aCabec,{"F1_ESPECIE" ,   SF1->F1_ESPECIE ,NIL})
	aadd(aCabec,{"F1_COND" ,    SF1->F1_COND ,NIL})

	While !SD1->(Eof()) .and. SD1->D1_DOC == cNumDoc .and. SD1->D1_SERIE == cSerie .and. SD1->D1_FORNECE == SF1->F1_FORNECE .and. SD1->D1_LOJA == SF1->F1_LOJA .and. SD1->D1_FILIAL == SF1->F1_FILIAL
		aItens := {}
		SX3->(DbSeek("SD1"))
		While !SX3->(Eof()) .and. SX3->X3_ARQUIVO == "SD1"
			If !SX3->X3_CONTEXT == 'V' //.and. X3USO(SX3->X3_USADO)
				xValor := If(AllTrim(SX3->X3_CAMPO)$"D1_PEDIDO/D1_ITEMPC/D1_ITEMORI/D1_NFORI/D1_SERIORI/D1_USERLGA/D1_USERLGI/D1_OPER",'',&("SD1->" + SX3->X3_CAMPO))
				If !Empty(xValor)
					Aadd(aItens, {AllTrim(SX3->X3_CAMPO), &("SD1->" + SX3->X3_CAMPO), Nil})
				Endif
			Endif
			SX3->(DbSkip())
		End
		AAdd(aLinha, aItens)
		SD1->(DbSkip())
	End

	Begin Transaction
		// Pré-Nota
		MSExecAuto({|x, y, z| MATA140(x, y, z)}, aCabec, aLinha, 3)
		If lMsErroAuto
			MostraErro()
		Endif

		If !lMsErroAuto
			SF1->(DbSetOrder(1))
			SF1->(DbSeek(xFilial("SF1")+cNumero+cSerie+SF1->F1_FORNECE+SF1->F1_LOJA))
			//Gravar DHR
			For nx := 1 to Len(aLinha)
				cItem := StrZero(nX, TamSx3("D1_ITEM")[2])
				DHR->(DbGoTop())
				DHR->(DbSetOrder(1))
				lAchou := DHR->(DbSeek(xFilial("DHR")+cNumero+cSerie+SF1->F1_FORNECE+SF1->F1_LOJA))
				If !lAchou

					DHR->(Reclock("DHR",.t.))
					DHR->DHR_FILIAL     := XfILIAL("DHR")
					DHR->DHR_DOC        := SF1->F1_DOC
					DHR->DHR_SERIE      := SF1->F1_SERIE
					DHR->DHR_FORNEC     := SF1->F1_FORNECE
					DHR->DHR_LOJA       := SF1->F1_LOJA
					DHR->DHR_ITEM       := cItem
					DHR->DHR_NATREN     := Posicione("DHR",1,+cNumDoc+cNumSerie+cFornece+cLoja+cItem, "DHR_NATREN")
					DHR->(MsUnlock())

				Endif
			Next nX
			l103Auto := .F.
			l116Auto := .F.
			INCLUI := .F.
			ALTERA := .T.

			dbSelectArea("SX3")
			SX3->(dbSetOrder(2))
			SX3->(DbSeek("DHR_ITEM"))
			Aadd(aHeadAux,{ AllTrim(X3Titulo()),;
				SX3->X3_CAMPO     ,;
				SX3->X3_PICTURE   ,;
				SX3->X3_TAMANHO   ,;
				SX3->X3_DECIMAL   ,;
				SX3->X3_VALID     ,;
				SX3->X3_USADO     ,;
				SX3->X3_TIPO      ,;
				SX3->X3_F3        ,;
				SX3->X3_CONTEXT   ,;
				SX3->X3_CBOX      ,;
				SX3->X3_RELACAO})
			SX3->(DbSeek("DHR_NATREN"))
			Aadd(aHeadAux,{ AllTrim(X3Titulo()),;
				SX3->X3_CAMPO     ,;
				SX3->X3_PICTURE   ,;
				SX3->X3_TAMANHO   ,;
				SX3->X3_DECIMAL   ,;
				SX3->X3_VALID     ,;
				SX3->X3_USADO     ,;
				SX3->X3_TIPO      ,;
				SX3->X3_F3        ,;
				SX3->X3_CONTEXT   ,;
				SX3->X3_CBOX      ,;
				SX3->X3_RELACAO})

			lRet := A103NFiscal("SF1",SF1->(Recno()), 4,.T.)
			if !lRet .or. __LMT103CAN
				DisarmTransaction()
			Endif
		else
			DisarmTransaction()
		Endif

	End Transaction

	RestArea(aArea)
Return


static function PergX()
	local aParamBox	:= {}
	local cPerg 		:= "CPYDOCENT"

	AADD(aParamBox,{1,"Numero"				, Space(9)	                ,""			,"","",""	, 90,.F.})
	AADD(aParamBox,{1,"Série"				, Space(3)	                ,""			,"","",""	, 90,.F.})

return ParamBox(aParamBox,"Digite o numero da nota",,,,,,,,cPerg,.T.,.T.)
