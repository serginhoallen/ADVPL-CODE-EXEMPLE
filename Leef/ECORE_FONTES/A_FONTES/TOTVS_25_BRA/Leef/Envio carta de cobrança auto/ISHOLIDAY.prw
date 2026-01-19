#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#include 'parmtype.ch'
#DEFINE CRLF CHR(13)+CHR(10)

User Function ISHOLIDAY(lRet)

	Local  cQuery    := ""
	Local  cAliasNew := GetNextAlias()
	Local  dDTAtu    := DTOC(DATE())
	Local  dFeriado
	

	dDTAtu  := LEFT(dDTAtu,5)

	cQuery += "SELECT X5_TABELA,X5_CHAVE,X5_DESCRI "
	cQuery += " FROM "+RetSqlName('SX5')+" X5 "
	cQuery += " WHERE X5_TABELA = '63' "
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query
	DBGOTOP()
	Do While !eof()

		dFeriado :=   Left((cAliasnew)->X5_DESCRI,5)

		If dFeriado == dDTAtu
			lRet := .F.
			//Return 
		Else
			lRet := .T.
		EndIf
		dbselectarea((cAliasnew))
		dbskip()

	EndDo
Return(lRet)

