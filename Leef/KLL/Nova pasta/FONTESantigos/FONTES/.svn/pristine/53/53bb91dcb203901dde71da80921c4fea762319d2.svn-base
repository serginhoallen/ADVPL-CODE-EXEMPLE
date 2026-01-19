#include 'protheus.ch'
#include 'parmtype.ch'
// Coletânea de Pontos de Entrada da Rotina WMSA331

user function WM330QRY()

Local _cPeQuery := ""
Local _cDataQry := dDataBase - 60

	_cPeQuery := " AND DB_SERVIC <> ' ' "
	_cPeQuery += " AND DB_SERVIC <> '903' "
	_cPeQuery += " AND DB_DATA >= '"+dtos(_cDataQry)+"' "

return(_cPeQuery)
