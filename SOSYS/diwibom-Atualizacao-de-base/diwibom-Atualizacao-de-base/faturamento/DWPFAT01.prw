#Include 'Protheus.ch'

/*
Programa que retorna o saldo disponivel para o funcionário comprar

*/
User Function DWPFAT01()


aAreaTMP1 := GetArea()
_compra	:= Posicione("SA1",1,xFilial("SA1")+SCJ->CJ_CLIENTE+SCJ->CJ_LOJA,"A1_LC")
_data:=DDATABASE

primeiro:=FirstDate(_data)
ultimo:=LastDate(_data)       

	
	cQuery := " SELECT SUM(CK_VALOR) AS VALOR "
	cQuery += " FROM "+ RetSqlName("SCJ") + " CJ, "+ RetSqlName("SCK") + " CK "
	cQuery += " WHERE CJ.D_E_L_E_T_ ='' "
	cQuery += " AND CJ.CJ_FILIAL='"+xFilial("SCJ")+"'"
	cQuery += " AND CK.D_E_L_E_T_ ='' "
	cQuery += " AND CK.CK_FILIAL='"+xFilial("SCK")+"'"
	cQuery += " AND CJ.CJ_NUM=CK.CK_NUM "
	cQuery += " AND CJ.CJ_CLIENTE=CK.CK_CLIENTE "
	cQuery += " AND CJ.CJ_LOJA=CK.CK_LOJA "
	cQuery += " AND CJ.CJ_CLIENTE='"+SCJ->CJ_CLIENTE+"' "
	cQuery += " AND CJ.CJ_LOJA='"+SCJ->CJ_LOJA+"' "
	cQuery += " AND CJ.CJ_EMISSAO BETWEEN '"+DTOS(primeiro)+"' AND '"+DTOS(ultimo)+"' " 
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRA", .F., .T.)
	
	_comprado:= TRA->VALOR 
	_saldo := _compra - _comprado
	
	MSGALERT("Funcionário tem saldo de R$"+cValTochar(_saldo), "Saldo Funcionário")
	
	
   TRA->(DbCloseArea())	


RestArea(aAreaTMP1)


Return

