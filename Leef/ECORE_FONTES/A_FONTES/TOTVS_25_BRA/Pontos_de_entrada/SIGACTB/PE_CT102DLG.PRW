#INCLUDE "PROTHEUS.CH"
#INCLUDE "rwmake.CH"
#Include 'Totvs.ch'


// Ponto de entrada executado após montagem da tela de Lançamentos Contábeis Automáticos,
// antes de ativar a janela (dialog). -> Objeto oGetDb
// Também é chamado na CTAB105 -> CTABNFS
User Function CT102DLG()
	AjustEC()
	// Local nPapInd
	// If Alltrim(UPPER(FunName())) == "CTBA102"
	// 	oPapDialog := getwnddefault()
	// 	For nPapInd := 1 To Len(oPapDialog:aControls)
	// 		If Upper(oPapDialog:aControls[nPapInd]:ClassName()) == "BRGETDDB"
	// 			oPapDialog:ACONTROLS[nPapInd]:OMOTHER:OBROWSE:NFREEZE := 1
	// 			Exit
	// 		EndIf
	// 	Next
	// Endif
Return

Static function AjustEC()
	local 	aARETMP:=NIL
	local lTemEC05 := (CT2->(Fieldpos("CT2_EC05CR")) <> 0)
	local lTemEC06 := (CT2->(Fieldpos("CT2_EC06CR")) <> 0)
	local lTemEC07 := (CT2->(Fieldpos("CT2_EC07CR")) <> 0)
	local lTemEC08 := (CT2->(Fieldpos("CT2_EC08CR")) <> 0)
	local lTemEC09 := (CT2->(Fieldpos("CT2_EC09CR")) <> 0)
	Local lTemEC10 := ((CT2->(Fieldpos("CT2_EC10C")) <> 0) .or. (CT2->(Fieldpos("CT2_EC10D")) <> 0))
	if SELECT("TMP") > 0
		aARETMP:=TMP->(getarea())
		if lTemEC10
			TMP->(DbGotop())
			do While !(TMP->(eof()))
				if Reclock("TMP",.F.)
					If !empty(TMP->CT2_EC10C)
						TMP->CT2_CCC   := iif(Empty(TMP->CT2_CCC),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10C,"Z3_CC"),TMP->CT2_CCC)
						TMP->CT2_CLVLCR:= iif(Empty(TMP->CT2_CLVLCR),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10C,"Z3_CLVL"),TMP->CT2_CLVLCR)
						TMP->CT2_ITEMC := iif(Empty(TMP->CT2_ITEMC),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10C,"Z3_ITEMCT"),TMP->CT2_ITEMC)
						if lTemEC05
							TMP->CT2_EC05CR:= iif(Empty(TMP->CT2_EC05CR),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10C,"Z3_EC05DB"),TMP->CT2_EC05CR)
						endif
						if lTemEC06
							TMP->CT2_EC06CR:= iif(Empty(TMP->CT2_EC06CR),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10C,"Z3_EC06DB"),TMP->CT2_EC06CR)
						endif
						if lTemEC07
							TMP->CT2_EC07CR:= iif(Empty(TMP->CT2_EC07CR),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10C,"Z3_EC07DB"),TMP->CT2_EC07CR)
						endif
						if lTemEC08
							TMP->CT2_EC08CR:= iif(Empty(TMP->CT2_EC08CR),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10C,"Z3_EC08DB"),TMP->CT2_EC08CR)
						endif
						if lTemEC09
							TMP->CT2_EC09CR:= iif(Empty(TMP->CT2_EC09CR),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10C,"Z3_EC09DB"),TMP->CT2_EC09CR)
						endif
					Endif
					If !empty(TMP->CT2_EC10D)
						TMP->CT2_CCD   :=  iif(Empty(TMP->CT2_CCD),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10D,"Z3_CC"),TMP->CT2_CCD)
						TMP->CT2_CLVLDB:=  iif(Empty(TMP->CT2_CLVLDB),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10D,"Z3_CLVL"),TMP->CT2_CLVLDB)
						TMP->CT2_ITEMD :=  iif(Empty(TMP->CT2_ITEMD),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10D,"Z3_ITEMCT"),TMP->CT2_ITEMD)
						if lTemEC05
							TMP->CT2_EC05DB:=  iif(Empty(TMP->CT2_EC05DB),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10D,"Z3_EC05CR"),TMP->CT2_EC05DB)
						endif
						if lTemEC06
							TMP->CT2_EC06DB:=  iif(Empty(TMP->CT2_EC06DB),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10D,"Z3_EC06CR"),TMP->CT2_EC06DB)
						endif
						if lTemEC07
							TMP->CT2_EC07DB:=  iif(Empty(TMP->CT2_EC07DB),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10D,"Z3_EC07CR"),TMP->CT2_EC07DB)
						endif
						if lTemEC08
							TMP->CT2_EC08DB:=  iif(Empty(TMP->CT2_EC08DB),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10D,"Z3_EC08CR"),TMP->CT2_EC08DB)
						endif
						if lTemEC09
							TMP->CT2_EC09DB:=  iif(Empty(TMP->CT2_EC09DB),Posicione('SZ3',1,xFilial("SZ3")+TMP->CT2_EC10D,"Z3_EC09CR"),TMP->CT2_EC09DB)
						endif
					endif
					TMP->(MSUNLOCK())
				Endif
				TMP->(Dbskip())
			enddo
		endif
		restarea(aARETMP)
	endif
return
