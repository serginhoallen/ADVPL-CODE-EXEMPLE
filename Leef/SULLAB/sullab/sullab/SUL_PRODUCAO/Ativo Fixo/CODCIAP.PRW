#Include "Topconn.ch"
#include "protheus.ch"

User Function codciap()

	local cQuery   := ""
	Local _cAlias  := GetNextAlias()
	Local nUcod
	Local cCod01   := "001980"
	Local cCod03   := "001160"
	Local CCod04   := "000340"
	Local CfilQry 

	cQuery := "SELECT MAX(N1_CBASE) AS COD"
	cQuery += "FROM "+RetSqlName('SN1')+" AS SN1 "
	cQuery += "WHERE SN1.D_E_L_E_T_ <> '*'"
	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),_cAlias,.T.,.T.)
	cFilQry := cFilant
	If cFilQry = '0101'
		If (_cAlias)->COD < cCod01
			nUcod := cCod01
		Else 
			nUcod := (_cAlias)->COD
		Endif 
	Elseif cFilQry $ '0301/0302'
	 	If (_cAlias)->COD < cCod03
			nUcod := cCod03
		Else 
			nUcod := (_cAlias)->COD
		Endif 
	Elseif cFilQry = '0401'
		If (_cAlias)->COD < cCod04
			nUcod := cCod04
		Else 
			nUcod := (_cAlias)->COD
		Endif
	Endif 

	nUcod := VAL(nUcod) + 1
	nUcod := strzero(nUcod,6)

Return nUcod
