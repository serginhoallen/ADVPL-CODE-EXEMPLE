#include 'protheus.ch'
#include "rwmake.ch"

User Function FISTRFNFE
	
	aadd(aRotina,{"Ajustar Data/Hora","u_DW_AltDat()"     ,0,2,0 ,NIL})
	Aadd(aRotina,{'Altera Veiculo',  "ExecBlock('DW_TLVEI',.F.,.F., {.T.})", 0 , 6 })
	
Return



user Function DW_AltDat()
	cPerg := "DW_AltDat"
	
	_validPerg()
	if !(Pergunte(cPerg,.T.))
		return()
	endif
	
	dbSelectArea("SF2")
	dbSetOrder(1)
	DbSeek(xFilial("SF2")+MV_PAR01+MV_PAR03)
	Do While !Eof() .AND. SF2->F2_DOC >= MV_PAR01 .AND. SF2->F2_DOC <= MV_PAR02 .and. SF2->F2_SERIE == MV_PAR03
		
		RecLock("SF2",.F.)
		SF2->F2_DTSAIDA := MV_PAR04
		SF2->F2_HRSAIDA := MV_PAR05
		MsUnlock("SF2")
		dbSelectArea("SF2")
		DBSKIP()
	Enddo
	
	
	
	
return


user function DW_TLVEI()

	cPerg := "DW_TLVEI"
	
	_ValidPVe()
	if !(Pergunte(cPerg,.T.))
		return()
	endif
	
	
	_aAreaSF2 := SF2->(GetArea())
	/*
	_cVei := iif(!Empty(Alltrim(SF2->F2_VEICUL1)),SF2->F2_VEICUL1,SPACE(TamSx3("F2_VEICUL1")[1]))
	
	DEFINE MSDIALOG oDlg2 TITLE "Digite Novo Veiculo"	From 9,0 To 18,63 OF oMainWnd
	@ 001.0,010 MSGet _cVei			Size 080,17 Of oDlg2 F3 "DA3"
	@ 010.0,170 BUTTON " Confirma "   	Size 40,15 ACTION ( _lConf := .T. , Close(oDlg2) )
	ACTIVATE MSDIALOG oDlg2 CENTERED	
	
	if _lConf
		reclock("SF2",.F.)
		SF2->F2_VEICUL2 := SF2->F2_VEICUL1
		SF2->F2_VEICUL1 := _cVei 
		msunlock()
	
		msgalert("Atualizacao de veiculo concluida para a nota " + SF2->F2_DOC + ".")
	Endif
	*/
	
	dbSelectArea("SF2")
	dbSetOrder(1)
	DbSeek(xFilial("SF2")+MV_PAR01+MV_PAR03)
	Do While !Eof() .AND. SF2->F2_DOC >= MV_PAR01 .AND. SF2->F2_DOC <= MV_PAR02 .and. SF2->F2_SERIE == MV_PAR03
		
		RecLock("SF2",.F.)
		//Problema no MDFE se fizer esse backup no f2_veicul2
		//SF2->F2_VEICUL2 := SF2->F2_VEICUL1
		SF2->F2_VEICUL1 := mv_par04
		MsUnlock("SF2")
		dbSelectArea("SF2")
		DBSKIP()
	ENDDO
	
	MsgInfo("Notas fiscais alteradas com sucesso!","Notas alteradas")
	RestArea(_aAreaSF2)
	
return


Static Function _ValidPerg ()
	local _aRegsPerg := {}
	//                     PERGUNT                           _Tipo TAM DEC VALID F3     Opcoes                        Help
	aadd (_aRegsPerg, {01, "Nota de                      ?", "C", 09, 0,  "",   "SF2", {},                           ""})
	aadd (_aRegsPerg, {02, "Nota ate                     ?", "C", 09, 0,  "",   "SF2", {},                           ""})
	aadd (_aRegsPerg, {03, "Serie                        ?", "C", 03, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {04, "Data                         ?", "D", 08, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {05, "Hora                         ?", "C", 05, 0,  "",   "   ", {},                           ""})
	
	U_ValPerg (cPerg, _aRegsPerg)
Return


Static Function _ValidPVe ()
	local _aRegsPerg := {}
	//                     PERGUNT                           _Tipo TAM DEC VALID F3     Opcoes                        Help
	aadd (_aRegsPerg, {01, "Nota de                      ?", "C", 09, 0,  "",   "SF2", {},                           ""})
	aadd (_aRegsPerg, {02, "Nota ate                     ?", "C", 09, 0,  "",   "SF2", {},                           ""})
	aadd (_aRegsPerg, {03, "Serie                        ?", "C", 03, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {04, "Novo Veiculo                 ?", "C", TamSx3("F2_VEICUL1")[1], 0,  "",   "DA3", {},                           ""})
		
	U_ValPerg (cPerg, _aRegsPerg)
Return
