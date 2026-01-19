#INCLUDE "PROTHEUS.CH"
#INCLUDE "rwmake.CH"
#Include 'Totvs.ch'

User Function CT105LOK()
	Local lret:=.T.
	Local cTexto:=""
	If Select("TMP") > 0 .and. !FwIsInCallStack("CTBA500")
		If !empty(TMP->CT2_EC10C)
			If z3UnBlock(TMP->CT2_EC10C)
				cTexto+="Linha "+TMP->CT2_LINHA+": Account "+TMP->CT2_EC10C+" bloqueada"+Chr(13)+Chr(10)
			Endif
		Endif
		If !empty(TMP->CT2_EC10D)
			If z3UnBlock(TMP->CT2_EC10D)
				cTexto+="Linha "+TMP->CT2_LINHA+": Account "+TMP->CT2_EC10D+" bloqueada"
			endif
		Endif
		If !empty(cTexto)
			MsgInfo(cTexto,"Atenção....")
			lret:=.f.
		End
	END
RETURN lret

Static function Z3UnBlock(cId)

	Local lRet := .t. 	  as logical
	Local cQuery, cQrySZ3 as Character
	Local cAlias 		  as Character

	//Conout('******************************Cache e bind***************')
	cQuery := "SELECT ? FROM " + RetSqlName("SZ3") + " WHERE D_E_L_E_T_ <> ? AND Z3_CODIGO = ? "
	cQuery += " AND Z3_FILIAL = ?"
	oExec := FWExecStatement():New(cQuery)
	oExec:SetUnsafe(1,'Z3_MSBLQL')
	oExec:SetString(2,'*')
	oExec:SetString(3,cId)
	oExec:SetString(4,FwxFilial("SZ3"))

	cQrySZ3 := oExec:GetFixQuery()


	//nTime := Seconds()

	oExec:OpenAlias(@cAlias,'3200','3200')
	//aStruQry	:= &(cAlias)->(dbStruct())
	//Conout('Tempo decorrido - '+ cValToChar(Seconds() - ntime ))
	lRet := (cAlias)->Z3_MSBLQL == "1"

	(cAlias)->(DbCloseArea())


Return lRet
