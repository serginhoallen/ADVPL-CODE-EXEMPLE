#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SPURTM2   ºAutor  ³ Josue Valente      º Data ³  24/ABR/15  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Programa para preencher grid de Transferencia Modelo 2 por º±±
±±º          ³ Empenhos de OP's                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SCHALTER LTDA.                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function SPURTM2()

	Private aArea		:= GetArea()
	Private lOk			:= .F.
	Private _cQuery		:= ""
	Private cLocDest	:= "09"
	Private cOpEst		:= Criavar("D3_OP",.F.)
	Private _cLoteCtl	:= Criavar("D3_LOTECTL",.F.)
	Private Y			:= 1
	
	_cLoteCtl			:= M->D3_LOTECTL

	If FunName() == "MATA261"	// Transferencia Modelo II

		DEFINE MSDIALOG oDlg FROM  140,000 TO 300,400 TITLE OemToAnsi("Informar OP / Armazem Destino") PIXEL
		@ 10,15 TO 63,185 LABEL Alltrim(RetTitle("D3_OP")) + " - Local Destino" OF oDlg PIXEL	
		@ 35,030 MSGET cOpEst F3 "SC2" Picture PesqPict("SD3","D3_OP")	Valid (Vazio() .Or. ExistCpo("SC2",cOpEst)) SIZE 70,9 OF oDlg PIXEL
		@ 35,115 MSGET cLocDest Picture "99" Valid Len(cLocDest) = 2		SIZE 20,9 OF oDlg PIXEL
		//@ 35,20 MSGET cProdEst F3 "SB1" Picture PesqPict("SD3","D3_COD") When( lSugSemSld := If(Empty(cOpEst),.F.,lSugSemSld),oSugerSld:lVisible:=!Empty(cOpEst),SysRefresh(),.T.) Valid (NaoVazio() .Or. ExistCpo("SB1",cProdEst)) SIZE 70,9 OF oDlg PIXEL
		//@ 35,95 MSGET nQtdOrigEs Picture PesqPict("SD3","D3_QUANT") Valid (Positivo() .And. NaoVazio()) SIZE 60,9 OF oDlg PIXEL
		//@ 50,20 CHECKBOX oSugerSld Var lSugSemSld PROMPT OemtoAnsi( "COM SALDO" )	SIZE 150,10 OF oDlg PIXEL	
		DEFINE SBUTTON FROM 67,131 TYPE 1 ACTION (oDlg:End(),lOk := .T.)	ENABLE OF oDlg
		DEFINE SBUTTON FROM 67,158 TYPE 2 ACTION oDlg:End() 				ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg CENTERED

		//SELECT DOS EMPENHOS E ADICAO NO ACOLS
		If lOk

			If Empty(aCols[1,1])	//nPosCod
				ADEL(aCols,1)
				ASIZE(aCols,Len(aCols)-1)
			EndIf

			// Adiciona item no acols
			AADD(aCols,Array(Len(aHeader)+1))

			// Preenche conteudo do acols
			For nx:=1 to Len(aHeader)
				cCampo:=Alltrim(aHeader[nx,2])
				aCols[Len(aCols)][nx] := CriaVar(cCampo,.F.)
			Next nx

			aCOLS[Len(aCols)][Len(aHeader)+1] := .F.

			If Select("WD4") <> 0
				WD4->(dbCloseArea())
			Endif

			_cQuery += "SELECT * FROM " + RetSQLName("SD4") + " SD4, " + RetSQLName("SB1") + " SB1 "
			_cQuery += "WHERE	SD4.D4_FILIAL = '" + xFilial("SD4") + "' "
			_cQuery += "AND		SB1.B1_FILIAL = '" + xFilial("SB1") + "' "
			_cQuery += "AND		SD4.D_E_L_E_T_ = ' ' "
			_cQuery += "AND		SB1.D_E_L_E_T_ = ' ' "
			_cQuery += "AND		SD4.D4_COD = SB1.B1_COD "
			_cQuery += "AND		SD4.D4_OP = '" + cOpEst + "' "
			_cQuery += "ORDER 	BY SD4.D4_COD, SD4.D4_TRT "
	
			TCQuery _cQuery ALIAS "WD4" NEW

			TCSetField("WD4","D4_QUANT","N",17,2)

			Y	:= Len(aCols)

			dbSelectArea("WD4")
			Do While !Eof()

				If WD4->D4_QUANT <= 0 
					dbSkip()
					loop
				EndIf
	
				aCols[Y,01]	:= WD4->D4_COD
				aCols[Y,02]	:= WD4->B1_DESC
				aCols[Y,03]	:= WD4->B1_UM
				aCols[Y,04]	:= WD4->B1_LOCPAD
		  		aCols[Y,06]	:= WD4->D4_COD
		  		aCols[Y,07]	:= WD4->B1_DESC
		  		aCols[Y,08]	:= WD4->B1_UM
		  		aCols[Y,09]	:= cLocDest
		  		aCols[Y,14]	:= cTod("  /  /    ")
		  		aCols[Y,16]	:= WD4->D4_QUANT
				aCols[Y,21]	:= cTod("  /  /    ")
	
				oGet:obrowse:Refresh()

				dbSkip()
	
				If !Eof() .and. WD4->D4_QUANT > 0
					eval(oGet:obrowse:badd)
				EndIf

				Y++
		
			EndDo

			oGet:ForceRefresh()
			WD4->(dbCloseArea("WD4"))

		Endif

	Endif

	RestArea(aArea)

Return(_cLoteCtl)