#include 'rwmake.ch'
#include "protheus.ch"

/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: proxnuma2     | Autor: Sérgio Simões         || Data: 17/11/25  ||
||-------------------------------------------------------------------------||
|| Descrição: PE na geração do controle de numeração sequencial            ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function proxnuma2()

	Local aArea		:= GetArea()
	Local cCampo    := ReadVar()
	Local cQuery    := ""
	Local cRet      := ""
	Local cAliasNew := GetNextAlias()

	If aArea[1] == 'SA2' .and. ( cCampo == "M->A2_COD" .or. cCampo == Nil )

		cQuery := " SELECT RIGHT('0000000000' + CAST(MAX(CAST(A2_COD AS INT)) + 1 AS VARCHAR(10)), 10) AS PROX_COD "
		cQuery += " FROM "+RetSqlName("SA2")+ " "
		cQuery += " WHERE D_E_L_E_T_ <> '*' "
		cQuery += " AND A2_COD LIKE '000000%' "
		cQuery += " AND A2_COD NOT LIKE '%[A-Z]%' "
		cQuery += " AND A2_COD <> '.F.' "
		cQuery += " AND ISNUMERIC(A2_COD) = 1 "
		cQuery += " AND CAST(A2_COD AS INT) NOT IN (46863,47394, 48584, 126154,  131970, 132521, 1607006, 1607170  ); "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query

		If (cAliasnew)->(!EOF())

			cRet := (cAliasNew)->PROX_COD

			if cRet == "46863"
				cRet := "46864"
			endif

			if cRet == "47394"
				cRet := "47395"
			endif

			if cRet == "48584"
				cRet := "48585"
			endif

			if cRet == "126154"
				cRet := "126155"
			endif

			if cRet == "131970"
				cRet := "131971"
			endif

			if cRet == "132521"
				cRet := "132522"
			endif

			if cRet == "1607006"
				cRet := "1607007"
			endif

			if cRet == "1607170"
				cRet := "1607171"
			endif

			if !Empty(cRet)
				M->A2_COD := cRet
			endif

			(cAliasNew)->( dbCloseArea() )

		EndIf

	EndIf

	//RestArea( (cAliasNew) )

Return( cRet )
