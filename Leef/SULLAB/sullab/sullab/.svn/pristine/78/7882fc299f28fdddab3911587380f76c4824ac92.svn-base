#INCLUDE "PROTHEUS.CH"
#include "RWMAKE.ch"
#include "Colors.ch"
#include "Font.ch"
#Include "HBUTTON.CH"
#include "Topconn.ch"
#INCLUDE "AP5MAIL.CH"
#Define STR_PULA    Chr(13)+Chr(10)

User Function ASR_XML
Private _NFE_NOTA  := Space(9)
Private _NFE_SERIE := "1  "
Private Nx := 1
Private ll := 1
Private cFile 		:= Space(10)
Private dINICIO := date()
Private dFINAL := date()
Do While .T.
	cLctLF := "N"
	DEFINE MSDIALOG _oPT00005 FROM  50, 050 TO 400,500 TITLE OemToAnsi('Faturamento NCM XML') PIXEL	// "Movimenta‡„o Banc ria"
	@ 003,005 SAY "Data Inicial"                            SIZE 070,10 PIXEL OF _oPT00005 
	@ 003,070 MSGET oVar   VAR dINICIO   Picture "99/99/99" SIZE 040,10 PIXEL OF _oPT00005
	@ 013,005 SAY "Data Final"                              SIZE 070,10 PIXEL OF _oPT00005 
	@ 013,070 MSGET oVar   VAR dFINAL    Picture "99/99/99" SIZE 040,10 PIXEL OF _oPT00005 VALID (dFINAL<=(dINICIO+31))
	@ 023,005 SAY "Os periodos devem ser 30/31 dias, dependendo do mes."    SIZE 170,10 PIXEL OF _oPT00005 
	@ 135,110 Button OemToAnsi("Gerar Excel")  Size 036,016 Action U__gExcl(dINICIO,dFINAL)
	@ 135,160 Button OemToAnsi("Sair")   Size 036,016 Action Fecha()
	Activate Dialog _oPT00005 CENTERED
	exit
Enddo
Return


StatiC Function Fecha()
Close(_oPT00005)
Return