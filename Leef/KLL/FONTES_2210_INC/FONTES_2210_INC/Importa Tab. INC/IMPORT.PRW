#include "protheus.ch"
#include "rwmake.ch"

// Importacao das tabelas INCORPORACAO
// Leef - Douglas - SC5 - SC6 - SC7 - SUA - SUB

User Function Import() // Chamar no menu para importacao das tabelas
	Local aPergs := {}
	aAdd(aPergs, {2, "Tabela p/ Importar",, {"1=SC5","2=SC6","3=SC7","4=SCR","5=SUA","6=SUB","7=QTD"},122, ".T.", .F.})
	Parambox(aPergs,"Escolha a Tabela" )
	If MV_PAR01 == "1"
		U_COPYSC5()
	ElseIf MV_PAR01 == "2"
		U_COPYSC6()
	ElseIf MV_PAR01 == "3"
		U_COPYSC7()
	ElseIf MV_PAR01 == "4"
		U_COPYSCR()
	ElseIf MV_PAR01 == "5"
		U_COPYSUA()
	ElseIf MV_PAR01 == "6"
		U_COPYSUB()
	ElseIf MV_PAR01 == "7"
		U_QUANTSC6()
	EndIf
Return
//-------------------------------------------------------------------------
User Function CopySC5()
	Local cQuery
	Local aEstrut   := SC5->(DbStruct())
	Local cAlias    := GETNEXTALIAS()
	Local n

	cQuery := "SELECT DD.*,DD.QTDP "
	cQuery += "FROM (SELECT C5.*, "
	cQuery += "(SELECT COUNT(C6_NUM) "
	cQuery += "FROM SC6010 "
	cQuery += "WHERE C6_QTDENT <  C6_QTDVEN "
	cQuery += "AND D_E_L_E_T_ <>'*' "
	cQuery += "AND C6_FILIAL = C5.C5_FILIAL AND C6_NUM = C5.C5_NUM) AS QTDP "
	cQuery += "FROM SC5010 C5 "
	cQuery += "WHERE C5_NOTA='' AND C5.D_E_L_E_T_ <>'*'  )  AS DD "
	cQuery += "WHERE DD.QTDP >0 "

	dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.f.,.t.)
	(cAlias)->(DbGotop())
	Do While !((cAlias)->(EOF()))
		DbSelectArea("SC5")
		RecLock("SC5", .T.)
		For n := 1 to len(aEstrut)
			If (cAlias)->(FieldPos(aEstrut[n][1])) > 0 .And. (FieldPos(aEstrut[n][1])) > 0
				If aEstrut[n][1] == "C5_FILIAL"
					If &(cAlias+"->"+aEstrut[n][1]) == "0101"
						&(aEstrut[n][1]) := "0203"
					ElseIf &(cAlias+"->"+aEstrut[n][1]) == "0102"
						&(aEstrut[n][1]) := "0201"
					else
						&(aEstrut[n][1]) := "0204"
					EndIf
				ElseIf aEstrut[n][2] =="D"
					&(aEstrut[n][1]) := StoD(&(cAlias+"->"+aEstrut[n][1]))
				Else
					&(aEstrut[n][1]) := &(cAlias+"->"+aEstrut[n][1])
				Endif
			Endif
		next
		MsUnLock()
		(cAlias)->(dBSkip())
	EndDo
	Alert("Inclusão SC5 Finalizada!")
Return
//-----------------------------------------------------------
User Function CopySC6()
	Local cQuery
	Local aEstrut   := SC6->(DbStruct())
	Local cAlias    := GETNEXTALIAS()
	Local n
	Local nVal		:= 0

	cQuery := "SELECT * "
	cQuery += "FROM SC6010 SC6 "
	cQuery += "INNER JOIN SC5010 SC5 ON C6_FILIAL = C5_FILIAL AND C6_NUM = C5_NUM AND C5_NOTA='' AND SC5.D_E_L_E_T_ <>'*' "
	cQuery += "WHERE C6_QTDENT <  C6_QTDVEN AND SC6.D_E_L_E_T_ <>'*' "

	dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.f.,.t.)
	(cAlias)->(DbGotop())
	Do While !((cAlias)->(EOF()))
		DbSelectArea("SC6")
		RecLock("SC6", .T.)
		For n := 1 to len(aEstrut)
			If (cAlias)->(FieldPos(aEstrut[n][1])) > 0 .And. (FieldPos(aEstrut[n][1])) > 0
				If aEstrut[n][1] == "C6_FILIAL"
					If &(cAlias+"->"+aEstrut[n][1]) == "0101"
						&(aEstrut[n][1]) := "0203"
					ElseIf &(cAlias+"->"+aEstrut[n][1]) == "0102"
						&(aEstrut[n][1]) := "0201"
					else
						&(aEstrut[n][1]) := "0204"
					EndIf
				ElseIf aEstrut[n][2] =="D"
					&(aEstrut[n][1]) := StoD(&(cAlias+"->"+aEstrut[n][1]))
				Else
					&(aEstrut[n][1]) := &(cAlias+"->"+aEstrut[n][1])
				Endif
			Endif
		next
		MsUnLock()
		(cAlias)->(dBSkip())
	EndDo
	DbSelectArea('SC6')
	DBGOTOP()
	While !EOF()
		If SC6->C6_QTDENT <> 0
			RecLock("SC6", .F.)
			nVal := SC6->C6_QTDVEN - SC6->C6_QTDENT
			SC6->C6_QTDVEN := nVal
			SC6->C6_QTDENT := 0
			MsUnLock()
		EndIf
		DbSkip()
	EndDo
	Alert("Inclusão Finalizada!")
Return
//---------------------------------------------------------------------------
User Function CopySC7()
	Local cQuery
	Local aEstrut   := SC7->(DbStruct())
	Local cAlias    := GETNEXTALIAS()
	Local n
	Local nVal      := 0

	cQuery := "SELECT * "
	cQuery += "FROM SC7010 "
	cQuery += "WHERE C7_RESIDUO <> 'S' AND C7_ENCER <> 'E' AND D_E_L_E_T_ <> '*' "

	dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.f.,.t.)
	(cAlias)->(DbGotop())
	Do While !((cAlias)->(EOF()))
		DbSelectArea("SC7")
		RecLock("SC7", .T.)
		For n := 1 to len(aEstrut)
			If (cAlias)->(FieldPos(aEstrut[n][1])) > 0 .And. (FieldPos(aEstrut[n][1])) > 0
				If aEstrut[n][1] == "C7_FILIAL"
					If &(cAlias+"->"+aEstrut[n][1]) == "0101"
						&(aEstrut[n][1]) := "0203"
					ElseIf &(cAlias+"->"+aEstrut[n][1]) == "0102"
						&(aEstrut[n][1]) := "0201"
					else
						&(aEstrut[n][1]) := "0204"
					EndIf
				Elseif aEstrut[n][1] == "C7_FILENT"
					If &(cAlias+"->"+aEstrut[n][1]) == "0101"
						&(aEstrut[n][1]) := "0203"
					ElseIf &(cAlias+"->"+aEstrut[n][1]) == "0102"
						&(aEstrut[n][1]) := "0201"
					else
						&(aEstrut[n][1]) := "0204"
					EndIf
				ElseIf aEstrut[n][2] =="D"
					&(aEstrut[n][1]) := StoD(&(cAlias+"->"+aEstrut[n][1]))
				elseif aEstrut[n][2] =="L"
					If &(cAlias+"->"+aEstrut[n][1]) == "F"
						&(aEstrut[n][1]) := .F.
					Else
						&(aEstrut[n][1]) := .T.
					Endif
				Else
					&(aEstrut[n][1]) := &(cAlias+"->"+aEstrut[n][1])
				Endif
			Endif
		next
		MsUnLock()
		(cAlias)->(dBSkip())
	EndDo
	DbSelectArea('SC7')
	DBGOTOP()
	While !EOF()
		If SC7->C7_QUJE <> 0
			RecLock("SC7", .F.)
			nVal := SC7->C7_QUANT - SC7->C7_QUJE
			SC7->C7_QUANT := nVal
			SC7->C7_QUJE := 0
			SC7->C7_TOTAL := SC7->C7_QUANT * SC7->C7_PRECO
			MsUnLock()
		EndIf
		DbSkip()
	EndDo
	Alert("Inclusão Finalizada!")
Return
//------------------------------------------------------------------------
User Function CopySCR()
	Local cQuery
	Local aEstrut   := SCR->(DbStruct())
	Local cAlias    := GETNEXTALIAS()
	Local n

	cQuery := "SELECT * "
	cQuery += "FROM SCR010 CR "
	cQuery += "INNER JOIN SC7010 C7 ON C7_FILIAL = CR_FILIAL AND C7_NUM = CR_NUM AND C7_RESIDUO <> 'S' AND C7_ENCER <> 'E' AND C7.D_E_L_E_T_ <> '*' "
	cQuery += "WHERE C7.D_E_L_E_T_ <> '*'"

	dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.f.,.t.)
	(cAlias)->(DbGotop())
	Do While !((cAlias)->(EOF()))
		DbSelectArea("SCR")
		RecLock("SCR", .T.)
		For n := 1 to len(aEstrut)
			If (cAlias)->(FieldPos(aEstrut[n][1])) > 0 .And. (FieldPos(aEstrut[n][1])) > 0
				If aEstrut[n][1] == "CR_FILIAL"
					If &(cAlias+"->"+aEstrut[n][1]) == "0101"
						&(aEstrut[n][1]) := "0203"
					ElseIf &(cAlias+"->"+aEstrut[n][1]) == "0102"
						&(aEstrut[n][1]) := "0201"
					else
						&(aEstrut[n][1]) := "0204"
					EndIf
				ElseIf aEstrut[n][2] =="D"
					&(aEstrut[n][1]) := StoD(&(cAlias+"->"+aEstrut[n][1]))
				elseif aEstrut[n][2] =="L"
					If &(cAlias+"->"+aEstrut[n][1]) == "F"
						&(aEstrut[n][1]) := .F.
					Else
						&(aEstrut[n][1]) := .T.
					Endif
				Else
					&(aEstrut[n][1]) := &(cAlias+"->"+aEstrut[n][1])
				Endif
			Endif
		next
		MsUnLock()
		(cAlias)->(dBSkip())
	EndDo
	Alert("Inclusão Finalizada!")
Return
//-------------------------------------------------------------------------------------
User Function CopySUA()
	Local cQuery
	Local aEstrut   := SUA->(DbStruct())
	Local cAlias    := GETNEXTALIAS()
	Local n

	cQuery := "SELECT * "
	cQuery += "FROM SUA010 "
	cQuery += "WHERE (UA_STATUS='SUP' OR UA_STATUS='ORC') AND D_E_L_E_T_<>'*'"

	dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.f.,.t.)
	(cAlias)->(DbGotop())
	Do While !((cAlias)->(EOF()))
		DbSelectArea("SUA")
		RecLock("SUA", .T.)
		For n := 1 to len(aEstrut)
			If (cAlias)->(FieldPos(aEstrut[n][1])) > 0 .And. (FieldPos(aEstrut[n][1])) > 0
				If aEstrut[n][1] == "UA_FILIAL"
					If &(cAlias+"->"+aEstrut[n][1]) == "0101"
						&(aEstrut[n][1]) := "0203"
					ElseIf &(cAlias+"->"+aEstrut[n][1]) == "0102"
						&(aEstrut[n][1]) := "0201"
					else
						&(aEstrut[n][1]) := "0204"
					EndIf
				ElseIf aEstrut[n][2] =="D"
					&(aEstrut[n][1]) := StoD(&(cAlias+"->"+aEstrut[n][1]))
				elseif aEstrut[n][2] =="L"
					If &(cAlias+"->"+aEstrut[n][1]) == "F"
						&(aEstrut[n][1]) := .F.
					Else
						&(aEstrut[n][1]) := .T.
					Endif
				else
					&(aEstrut[n][1]) := &(cAlias+"->"+aEstrut[n][1])
				Endif
			Endif
		next
		MsUnLock()
		(cAlias)->(dBSkip())
	EndDo
	Alert("Inclusão Finalizada!")
Return
//-----------------------------------------------------------------------------------
User Function CopySUB()
	Local cQuery
	Local aEstrut   := SUB->(DbStruct())
	Local cAlias    := GETNEXTALIAS()
	Local n

	cQuery := "SELECT * "
	cQuery += "FROM SUB010 UB "
	cQuery += "INNER JOIN SUA010 UA ON UA_FILIAL = UB_FILIAL AND UA_NUM = UB_NUM AND (UA_STATUS='SUP' OR UA_STATUS='ORC') AND UA.D_E_L_E_T_<>'*' "
	cQuery += "WHERE UB.D_E_L_E_T_<>'*' "

	dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.f.,.t.)
	(cAlias)->(DbGotop())
	Do While !((cAlias)->(EOF()))
		DbSelectArea("SUB")
		RecLock("SUB", .T.)
		For n := 1 to len(aEstrut)
			If (cAlias)->(FieldPos(aEstrut[n][1])) > 0 .And. (FieldPos(aEstrut[n][1])) > 0
				If aEstrut[n][1] == "UB_FILIAL"
					If &(cAlias+"->"+aEstrut[n][1]) == "0101"
						&(aEstrut[n][1]) := "0203"
					ElseIf &(cAlias+"->"+aEstrut[n][1]) == "0102"
						&(aEstrut[n][1]) := "0201"
					else
						&(aEstrut[n][1]) := "0204"
					EndIf
				ElseIf aEstrut[n][2] =="D"
					&(aEstrut[n][1]) := StoD(&(cAlias+"->"+aEstrut[n][1]))
				elseif aEstrut[n][2] =="L"
					If &(cAlias+"->"+aEstrut[n][1]) == "F"
						&(aEstrut[n][1]) := .F.
					Else
						&(aEstrut[n][1]) := .T.
					Endif
				Else
					&(aEstrut[n][1]) := &(cAlias+"->"+aEstrut[n][1])
				Endif
			Endif
		next
		MsUnLock()
		(cAlias)->(dBSkip())
	EndDo
	Alert("Inclusão Finalizada!")
Return
//-----------------------------------------------------------
User Function QUANTSC6()
	Local cQuery
	Local cAlias    := GETNEXTALIAS()
	Local cFil
	Local cNum
	Local cItem
	Local cProd
	Local cQuant

	cQuery := "SELECT C6_FILIAL, C6_NUM, C6_ITEM, C6_PRODUTO, C6_QTDVEN, C6_QTDENT "
	cQuery += "FROM SC6010 SC6 "
	cQuery += "INNER JOIN SC5010 SC5 ON C6_FILIAL = C5_FILIAL AND C6_NUM = C5_NUM AND C5_NOTA='' AND SC5.D_E_L_E_T_ <>'*' "
	cQuery += "WHERE SC6.D_E_L_E_T_ <>'*' "

	dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.f.,.t.)
	(cAlias)->(DbGotop())
	Do While !((cAlias)->(EOF()))

		cFil	:= (cAlias)->C6_FILIAL
		cNum	:= (cAlias)->C6_NUM
		cItem   := (cAlias)->C6_ITEM
		cProd	:= (cAlias)->C6_PRODUTO
		cQuant	:= (cAlias)->C6_QTDVEN
		cQtEnt	:= (cAlias)->C6_QTDENT

		If cFil  == '0101'
			cFil := '0203'
		elseif cFil == '0102'
			cFil := '0201'
		else
			cFil := '0204'
		Endif

		DbSelectArea("SC6")
		DbSetOrder(1)
		IF DbSeek(cFil+cNum+cItem+cProd)
			If cQuant > SC6->C6_QTDVEN
				RecLock("SC6", .F.)
				SC6->C6_QTDVEN := cQuant
				//SC6->C6_QTDENT := cQtEnt
				MsUnLock()
			Endif
		Endif
		(cAlias)->(dBSkip())
	EndDo
	Alert("Inclusão Finalizada!")
Return
