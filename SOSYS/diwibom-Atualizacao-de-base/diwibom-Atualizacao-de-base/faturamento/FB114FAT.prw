#Include "Topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB114FAT  ºAutor  ³Ezequiel Pianegonda º Data ³  16/07/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inicializador padrao dos campos A1_DTOTANO, A1_DIMPULS,     º±±
±±º          ³A1_DTAKEHO, A1_DSCOOSE, A1_DCOBERT, A1_DCAREDO e A1_DMULTIP º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FB114FAT(cCli, cLoja, cGrupo)
Local nRet:= 0
Local cQuery:= ""
Local cAli:= GetNextAlias()

If !INCLUI .and. FwCodEmp() == '01'

	cQuery:= " SELECT COALESCE(SUM(ZY_LITROS), 0) RET "
	cQuery+= " FROM  "+RetSqlTab("SZY")
	cQuery+= " WHERE "+RetSqlFil("SZY")+" AND "
	cQuery+= "       ZY_ANO+ZY_MES BETWEEN '"+Left(DtoS(dDataBase-365), 6)+"' AND '"+Left(DtoS(dDataBase), 6)+"' AND "
	If !Empty(ParamIxb[3])
		cQuery+= "       ZY_GRUPO IN ("+ParamIxb[3]+")AND "
	EndIf
	cQuery+= "       ZY_CLI = '"+ParamIxb[1]+"' AND "
	cQuery+= "       ZY_LOJA = '"+ParamIxb[2]+"' AND "
	cQuery+= "       "+RetSqlDel("SZY")
	
	TCQuery ChangeQuery(cQuery) New Alias &(cAli)
	nRet:= &(cAli)->(RET)
	&(cAli)->(dbCloseArea())
	
EndIf
	
Return nRet
