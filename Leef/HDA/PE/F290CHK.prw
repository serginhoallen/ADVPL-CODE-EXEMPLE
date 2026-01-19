#include 'totvs.ch'

/*/{Protheus.doc} F290CHK
O ponto de entrada F290CHK altera os titulos que podem ser incluídos numa fatura a pagar, como por exemplo, selecionar tipo PR.
@type function
@author Bruno Silva
@since 02/02/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/User Function F290CHK()

	Local cFiltro :=  PARAMIXB
	Local cCgcForn := SubStr(Posicione("SA2",1,xFilial("SA2") + cForn, "A2_CGC"),1,8)
	
	//Alert("foi")
	
	cFiltro := StrTran(cFiltro, "AND E2_FORNECE ='"+ cForn +"'","")
	
	cFiltro += " AND E2_FORNECE IN "
	cFiltro += " ( SELECT A2_COD "
	cFiltro += "  FROM "+ RetSQLName("SA2") +" SA2 "
	cFiltro += "  WHERE SUBSTRING(A2_CGC,1,8) = '"+ cCgcForn +"' "
	cFiltro += "  AND SA2.D_E_L_E_T_ = ' ' ) "
	
Return cFiltro