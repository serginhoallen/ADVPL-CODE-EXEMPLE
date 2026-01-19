#include 'totvs.ch'

/*/{Protheus.doc} F280CHQRY
Permite a alteração da query que seleciona os títulos para a fatura a receber. 
Diferente do PE FA280QRY que permite apenas a inclusão das cláusulas adicionais à query gerada pela rotina de faturas a receber.
@type function
@author Bruno Silva
@since 02/02/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function F280CHQRY()
	Local cCgcCli := SubStr(Posicione("SA1",1,xFilial("SA1") + cCli, "A1_CGC"),1,8)
	Local _cQry := PARAMIXB[1]
	
	
	_cQry := StrTran(_cQry, "AND E1_CLIENTE='"+ cCli +"'","")
	If MV_PAR01 == 1 // Seleciona loja
		_cQry := StrTran(_cQry, "AND E1_LOJA='"+ cLoja +"'","")
	EndIf
	_cQry := StrTran(_cQry, "ORDER BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,RECNO","")	
		
	_cQry += " AND E1_CLIENTE IN "
	_cQry += " ( SELECT A1_COD "
	_cQry += "  FROM "+ RetSQLName("SA1") +" SA1 "
	_cQry += "  WHERE SUBSTRING(A1_CGC,1,8) = '"+ cCgcCli +"' "
	_cQry += "  AND SA1.D_E_L_E_T_ = ' ' ) "
				
	_cQry += "  ORDER BY E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,RECNO "
	
Return _cQry