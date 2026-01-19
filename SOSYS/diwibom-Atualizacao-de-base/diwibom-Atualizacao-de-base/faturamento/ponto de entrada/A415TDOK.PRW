#Include "RWMAKE.CH"

User Function A415TDOK()
Local aAreaTMP1 := {}
Local lAux      := .T.
Local nItem     := 0
Local _valor		:= 0 
 
aAreaTMP1 := GetArea()
_compra	:= Posicione("SA1",1,xFilial("SA1")+CJ_CLIENTE+CJ_LOJA,"A1_LC")
_grupo	:= Posicione("SA1",1,xFilial("SA1")+CJ_CLIENTE+CJ_LOJA,"A1_GRPVEN")
_data:=CJ_EMISSAO

primeiro:=FirstDate(_data)
ultimo:=LastDate(_data)       

if _grupo $ GetMV("DW_GRPCLI")
	
	cQuery := " SELECT SUM(CK_VALOR) AS VALOR "
	cQuery += " FROM "+ RetSqlName("SCJ") + " CJ, "+ RetSqlName("SCK") + " CK "
	cQuery += " WHERE CJ.D_E_L_E_T_ ='' "
	cQuery += " AND CJ.CJ_FILIAL='"+xFilial("SCJ")+"'"
	cQuery += " AND CK.D_E_L_E_T_ ='' "
	cQuery += " AND CK.CK_FILIAL='"+xFilial("SCK")+"'"
	cQuery += " AND CJ.CJ_NUM=CK.CK_NUM "
	cQuery += " AND CJ.CJ_CLIENTE=CK.CK_CLIENTE "
	cQuery += " AND CJ.CJ_LOJA=CK.CK_LOJA "
	cQuery += " AND CJ.CJ_CLIENTE='"+CJ_CLIENTE+"' "
	cQuery += " AND CJ.CJ_LOJA='"+CJ_LOJA+"' "
	cQuery += " AND CJ.CJ_EMISSAO BETWEEN '"+DTOS(primeiro)+"' AND '"+DTOS(ultimo)+"' " 
	cQuery += " AND CJ.CJ_NUM <> '"+CJ_NUM+"'"
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRA", .F., .T.)
	
	TMP1->(Dbgotop())

	While TMP1->(!EOF())
		
		if ! tmp1 -> ck_flag //VERIFICA SE ITEM DELETADO
	   		_valor:=_valor+TMP1->CK_VALOR		
	    endif  
	    
		TMP1->(dbskip())
	Enddo

	_comprado:= TRA->VALOR + _valor
	_saldo := _compra - _comprado
	if _comprado > _compra
		MSGALERT("Total do orçamento excede o limite de compra do funcionário. Excede em R$ "+Transform(_saldo*(-1), '@E 999,999,999.99'),"Verifique!")
		lAux:=.F.
	else
		//tem saldo
		MSGALERT("Funcionário tem saldo de R$ "+Transform(_saldo, '@E 999,999,999.99'), "Saldo Funcionário")
		lAux:=.T.
	endif
	
	
   TRA->(DbCloseArea())	

endif 
RestArea(aAreaTMP1)


Return lAux



