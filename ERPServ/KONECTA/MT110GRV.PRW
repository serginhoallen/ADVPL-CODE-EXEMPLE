#INCLUDE "TOTVS.CH"

User Function MT110GRV()

	Local ATRB      := GetArea()
	Local lRet      := .T.
	Local nC1REC    := 0

	Local cQuery    := ""
	Local cPC1NUM   := ""
	Local cAliasNew := GetNextAlias()

	Static cC1NUM   := ""  // guarda o número base da inclusão (primeiro item)

	nC1REC := SC1->(LastRec())

	If INCLUI .AND. !ALTERA

		// Somente roda a query na primeira vez
		cQuery := " SELECT  LPAD(NVL(MAX(CASE WHEN REGEXP_LIKE(C1_NUM, '^[0-9]+$')  THEN TO_NUMBER(TRIM(C1_NUM))  END), 0) + 1, 6, '0') AS C1NUM "
		cQuery += " FROM " +RetSqlName("SC1") + " C1"
		cQuery += " WHERE REGEXP_LIKE(C1_NUM, '^[0-9]+$')"
		DbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), cAliasNew, .T., .T.)

		if Empty(cC1NUM) // Guarda o número do primeiro item
			cC1NUM := (cAliasNew)->C1NUM
		endif

		cPC1NUM := (cAliasNew)->C1NUM

		(cAliasNew)->(DbCloseArea())

		// Volta pra SC1
		DbSelectArea("SC1")
		DbGoTo(nC1REC)

		// Item 0001 ? usa o número calculado no banco
		If SC1->C1_ITEM == "0001"
			cC1NUM := cPC1NUM
			RecLock("SC1", .F.)
			SC1->C1_NUM := cPC1NUM
			MsUnlock()
		EndIf

		// Itens posteriores ? usam o mesmo número
		If SC1->C1_ITEM > "0001"
			RecLock("SC1", .F.)
			SC1->C1_NUM := cC1NUM
			MsUnlock()
		EndIf

		RestArea(ATRB)

	EndIf

Return (lRet)
