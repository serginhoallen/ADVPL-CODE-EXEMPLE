#INCLUDE "PROTHEUS.CH"

User Function MDSQLSF2()

	Local cQuerySQL := PARAMIXB[1] //Query padrão para filtrar mdf-e

	If  AT( 'SF1010', cQuerySQL )=0
		cQuerySQL += " AND F2_UFDEST = '" + CUFDESC + "'"
	EndIf
Return cQuerySQL
