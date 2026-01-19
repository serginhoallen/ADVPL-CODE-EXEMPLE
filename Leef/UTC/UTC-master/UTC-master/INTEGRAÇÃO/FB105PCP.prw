#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"

User Function FB105PCP(aOPsFeitas,cDB)

	Local aCabec  := {}
	Local aItens  := {}
	Local aLinha  := {}
	Local cFilBkp := ""
	Local nI := 0
	Local cQuery3 := ""
	Local cErro   := ""
	Local lSkip   := .F.
	Local cDB     := cDB
	Local aOPsFeitas := aOPsFeitas

	If Len(aOPsFeitas) == 0
		//alert("## Nunhuma OP encontrada para apontamento - FB103PCP")
		//RESET ENVIRONMENT
		Return
	EndIf

	cFilBkp := cFilAnt

	cQuery3 := "SELECT * FROM "+ cDB + "PERDAOP SBC " + CRLF
	cQuery3 += " WHERE SBC.D_E_L_E_T_ <> '*' "
	cQuery3 += " AND ("
	For nI := 1 to Len(aOPsFeitas)
		If nI == Len(aOPsFeitas)
			cQuery3 += " (SBC.BC_FILIAL = '" + AllTrim(aOPsFeitas[nI,1]) + "' AND SBC.BC_OP = '" + AllTrim(aOPsFeitas[nI,2]) + "') "
		Else
			cQuery3 += " (SBC.BC_FILIAL = '" + AllTrim(aOPsFeitas[nI,1]) + "' AND SBC.BC_OP = '" + AllTrim(aOPsFeitas[nI,2]) + "') OR "
		EndIf
	Next nI
	cQuery3 += " ) AND SBC.IMPORT = 'N' "
	cQuery3 += " ORDER BY SBC.BC_OP "

	MemoWrite("C:\temp\FB105PCP_ini.txt", cQuery3)

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery3), "MTRB9", .F., .T.)


	//alert("## Query SD3 - FB103PCP - " + DTOC(Date()) + ' ' + Time())
	//alert(cQuery3)

	MTRB9->(dbGoTop())

	While !MTRB9->(EoF())
		cFilAnt := MTRB9->BC_FILIAL
		aCabec := {{"BC_OP",      MTRB9->BC_OP,     NIL}}
		_cMcdOP := MTRB9->BC_OP

		While MTRB9->BC_OP == _cMcdOP
			aItens := {{"BC_QUANT",   MTRB9->BC_QUANT, NIL},;
				{"BC_PRODUTO", MTRB9->BC_PRODUTO, NIL},;
				{"BC_TIPO",    MTRB9->BC_TIPO,           NIL},;
				{"BC_LOCORIG",  MTRB9->BC_LOCORIG,         NIL},;
				{"BC_LOCALIZ",  MTRB9->BC_LOCALIZ,         NIL},;
				{"BC_DTVALID",  dDatabase,       NIL}}

			aADD(aLinha, aItens)
			MTRB9->(dbSkip())
			lSkip := .T.
		EndDo
		lMsErroAuto := .F.

		MsExecAuto( {|x,y,z| MATA685(x,y,z) }, aCabec, aLinha, 3)

		If lMsErroAuto
			//alert('erro')
			MostraErro("\LogIntg\","fb105pcp.txt")
			cQuery := "UPDATE " + cDB + " SET IMPORT = 'E' "
			cQuery += " WHERE D_E_L_E_T_ <> '*' "
			cQuery += "  AND BC_FILIAL = '" + MTRB9->BC_FILIAL  + "' "
			cQuery += "  AND BC_OP = '" + MTRB9->BC_OP  + "' "
			cQuery += "  AND IMPORT = '" + 'N'  + "' "
			TCSQLExec (cQuery)


			If !Empty(AllTrim(cErro))
				cErro := ""
			EndIf
		Else
			cQuery := "UPDATE " + cDB + " SET IMPORT = 'S' "
			cQuery += " WHERE D_E_L_E_T_ <> '*' "
			cQuery += "  AND BC_FILIAL = '" + MTRB9->BC_FILIAL  + "' "
			cQuery += "  AND BC_OP = '" + MTRB9->BC_OP  + "' "
			cQuery += "  AND IMPORT = '" + 'N'  + "' "
			TCSQLExec (cQuery)
		Endif
	EndDo
	MTRB9->(dbCloseArea())


Return

