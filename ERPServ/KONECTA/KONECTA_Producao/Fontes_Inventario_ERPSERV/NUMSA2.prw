#INCLUDE "PROTHEUS.CH"
#INCLUDE "rwmake.ch"

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³ NUMSA2   º Autor  ³ Romero          º Data ³  12/01/2020 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDesc.     ³ Rotina que gera o sequencial do cadastro de fornecedor     º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/

User Function NUMSA2()

local cRet := ""

	If SELECT ("TKNKT") > 0
		dbSelectArea("TKNKT")
		TKNKT->(dbCloseArea())
	Endif

	cQuery := " SELECT "
	cQuery += "   MAX(A2_COD)+1 CODIGO "
	cQuery += " FROM " +  RetSqlName("SA2") + " SA2 "
	cQuery += " WHERE "
	cQuery += "   SA2.D_E_L_E_T_ = '' "
	cQuery += "   AND SA2.A2_COD <= '999999' " 
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),'TKNKT',.T.,.T.)
	
	cRet := StrZero(TKNKT->CODIGO,6)

 //	alert( cRet)

Return cRet
