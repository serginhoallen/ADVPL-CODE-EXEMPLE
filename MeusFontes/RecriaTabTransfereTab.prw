#include "PROTHEUS.CH"
#include 'Tbiconn.ch'
#include "Rwmake.ch"
#include "Topconn.ch"
User function recriatab()

	Local nX       := 0
	Local nErro    := 0
	Local cQuery   := ""
	Local cTab010  := ""
	Local lRet     := .F.
	static aTab   := {"SA1090"}

	For nX := 1 to len(aTab)
		cTab010 := SUBSTR(aTab[nX],1,3)
		DbSelectArea(cTab010)
		DbCloseArea()
		cQuery := "DROP TABLE "+RetSQLName(cTab010)+ " "
		nErro := Tcsqlexec(cQuery) //entra na query
		If nErro <> 0
			Conout("Erro na execução da query: "+TcSqlError(), "Atenção")
			DisarmTransaction()
		EndIf

	Next
	If nErro == 0
		lRet := CriaTB(aTab)
	endif
	If lRet
		u_Passdata(aTab)
	Endif


Return
Static function CriaTB(aTab)
	local ll := 1
	local cTab010 := ""
	local lRet := .F.


	For ll:=1 to len(aTab)
		cTab010 := SUBSTR(aTab[ll],1,3)
		CHKFILE(cTab010)
		DbSelectarea(cTab010)
		DbGotop()
		Conout("Tabela " + cTab010 + ' OK !')
        lRet := .T.
	Next local

Return lRet
User function Passdata(aTab)

	Local nX        := 0
	Local nErro     := 0
	Local cQuery    := ""
	local cCampos   := ""
	local cTab010   := ""
	local cSQLRec1  := ",D_E_L_E_T_, R_E_C_N_O_, R_E_C_D_E_L_"
	local cSQLRec2  := ",D_E_L_E_T_, R_E_C_N_O_, '' AS R_E_C_D_E_L_"

	For nX := 1 to len(aTab)

		cTab010 := SUBSTR(aTab[nX],1,3)
		DbSelectArea(cTab010)
		DbGotop()
		cCampos:=TTGETSTRU(,cTab010,",")
		DbCloseArea()

		cQuery += " INSERT INTO "+RetSQLName(cTab010)+" ("+cCampos+cSQLRec1+")"
		cQuery += " SELECT "+cCampos+cSQLRec2+ " "
		cQuery += " FROM "+aTab[nX]+" "
		cQuery += " WHERE D_E_L_E_T_ <> '*' "
		nErro := Tcsqlexec(cQuery)
		If nErro <> 0
			Conout("Erro na execução da query: "+TcSqlError(), "Atenção")
			DisarmTransaction()
		EndIf

	Next

	Conout("================  Sucesso!  ================= ")
	Conout("============== Fim da transação ============= ")
    Conout("                                              ")
    Conout("                                              ")
	Conout("=====================  Atenção!  =================")
	Conout("================ Verifique cada tabela ================")
    

Return
