#include "protheus.ch"

#INCLUDE "TOTVS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MT120FIL  ³ Autor ³ Henrique Martins		³ Data ³03/10/2022³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pedido de Compras e Autorizacao de Entrega                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MT120FIL(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Ferring			                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   

User Function MT120FIL()

	Local cFiltro	:= ''
	Local cCompM	:= GetMV("ZZ_USRVSBC")  ///  Visualizar Banco de Conhecimento
	Local cCompP    := GETMV("ZZ_USRVSPC")  ///Codigo de usuario que terao acesso a visualizar   pedido de compras - Area de Compras
	Local cClassC   := GETMV("ZZ_CLASSPC")  /// Codigo das Classes permissao usuario compras
	Local nRet      := 0

	Public cCombo := " "
	Private oDlg
	Private vTempo :=SPACE(10)



	If __CUSERID $ cCompP

		OpcA:= {"Não","Sim"}

		DEFINE MSDIALOG oDlg TITLE "Visualizar Pedidos" FROM 379,492 TO 468,795 PIXEL

		@ 011,065 ComboBox cCombo Items OpcA COLOR CLR_BLUE Size 089,010 PIXEL OF oDlg
		@ 012,009 Say "Filtra Pedidos PJ?" Size 047,008 COLOR CLR_BLUE PIXEL OF oDlg

		DEFINE SBUTTON FROM 028,120 TYPE 1 ENABLE OF oDlg ACTION (nRet:=1,oDlg:End())
		ACTIVATE MSDIALOG oDlg CENTERED

	EndIf


	//// Verifica se tem tratamento especial , se usuário consta da tabela 	ZZG


	DBSelectArea("ZZG")
	DBSetOrder(1)

	if dbSeek(xFilial('ZZG')+__CUSERID)
		wxClass:=allTrim(ZZG_CLASSE)
		wxUSRGRP :=allTrim(ZZG_USRGRP)


		If nRet == 1 .and. cCombo = "Sim"

			cFiltro := " (C7_XCODCLA $ '"+wxClass +"') .AND. '"+__CUSERID + "' $ C7_XUSERO "

		else


			IF !empty(wxUSRGRP) .and. !empty(wxClass)
				cFiltro :=" (C7_XUSERO $ '"+__CUSERID +"')   "     ////  O Próprio Usuário
				cfiltro := cFiltro + " .or.   ( C7_XUSERO $ '"+wxUSRGRP+ ")' .and.  !(C7_XCODCLA $ '"+wxClass + "') )"
			Endif

			IF empty(wxUSRGRP) .and. !empty(wxClass)
				cfiltro :=   " !(C7_XCODCLA $ '"+wxClass + "')  "
			endif

			IF !empty(wxUSRGRP) .and. empty(wxClass)
				cFiltro :=" (C7_XUSERO $ '"+__CUSERID +"')   "     ////  O Próprio Usuário
				cfiltro := cFiltro + " .or.   ( C7_XUSERO $ '"+wxUSRGRP+ "' )"
			Endif

		Endif



		Return (cFiltro)

	EndIf

	///////////////////   Fim do Tratamento especial


	If nRet == 1 .and. cCombo = "Sim"

		cFiltro := "(C7_XCODCLA $ '"+cClassC +"') .AND. '"+__CUSERID + "' $ C7_XUSERO "

	Else

		DO CASE
		CASE __CUSERID = '000000'
			Return cFiltro
		CASE __CUSERID $ cCompM
			Return cFiltro
		CASE ! __CUSERID  $ cCompM .AND. __CUSERID <> '000000' .AND. !(__CUSERID $ cCompP)
			cFiltro := "'"+__CUSERID + "' $ C7_XUSERO"
		CASE ! __CUSERID  $ cCompM .AND. __CUSERID <> '000000' .AND. __CUSERID $ cCompP
			cFiltro :="!(C7_XCODCLA $ '"+cClassC + "')" + ' .AND. ' + " (C7_XUSERO $ '"+cCompP +"')   "
		ENDCASE

	Endif



Return (cFiltro)
