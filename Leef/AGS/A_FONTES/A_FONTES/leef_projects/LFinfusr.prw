#include "Protheus.ch"
#include "TOTVS.CH"

User Function LfUInf()
	Local cMemo
	Local oDlg
	Local oBtn
	DEFINE MSDIALOG oDlg TITLE "Usuarios com Acessos SDU/Admin Group" FROM 010, 010 TO 600, 600 PIXEL
	@ 010,090 BUTTON oBtn PROMPT "Listar " SIZE 40,11 PIXEL OF oDlg ACTION (cMemo := LoadGrp() )
	@ 030,005 GET oMemo VAR cMemo  OF oDlg MEMO PIXEL SIZE 285,255
	ACTIVATE MSDIALOG oDlg CENTERED
Return
// Carrega as informações das parametrizacoes do grupo informado

Static Function LoadGrp()
	Local cMemo
	Local aAllUsers:={}
	Local ni,xni
	aAllUsers := FWSFALLUSERS()
	cTxtVarGer:=''
	For ni:=1 to len(aAllUsers)
		cTxVar:=''
		cAtuUsr:=aAllUsers[ni][2]
		cNomUsr:=aAllUsers[ni][4]
		aGRPUSR:=UsrRetGrp(,cAtuUsr)
		For xni:=1 to len(aGRPUSR)
			if aGRPUSR[xni] = '000000'
				cTxVar+=cAtuUsr+ " - " +alltrim(cNomUsr)
			endif
		Next
		if len(cTxVar) >0
			cTxtVarGer+=cTxVar + chr(13) + chr(10)
		endif
	NExt ni
	memowrit('c:\temp\UsariosAcessSDU.txt',cTxtVarGer)
	cMemo:=cTxtVarGer
Return cMemo







