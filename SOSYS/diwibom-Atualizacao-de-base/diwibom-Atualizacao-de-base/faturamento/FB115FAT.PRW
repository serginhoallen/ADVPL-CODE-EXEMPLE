#Include "Topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB115FAT  ºAutor  ³Ezequiel Pianegonda º Data ³  23/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calculo consumo dos campos nos ultimos 365 dias...          º±±
±±º          ³A1_DANOTOT,A1_WSCOSEC,A1_WIMPULS,A1_WMULTIP,A1_WCOBERT      º±±
±±º          ³A1_WTAKEHO                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FB115FAT(cCli, cLoja)
Local nRet:= 0
Local aArea:= GetArea()
Local aSA1:= SA1->(GetArea())
Local cQuery:= ""
Local cAli:= GetNextAlias()
Local nX:= 0

If FWCODEMP() == "01" //20201217 - Marchi - Só deve ser executado para Diwibom (Empresa 01)

	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+cCli+cLoja)
	If Found()
	//	Reclock("SA1", .F.)   2013
		For nX:= 1 To 6
		
			cQuery:= " SELECT COALESCE(SUM(ZY_LITROS), 0) RET "
			cQuery+= " FROM  "+RetSqlTab("SZY")
			cQuery+= " WHERE "+RetSqlFil("SZY")+" AND "
			cQuery+= "       ZY_ANO+ZY_MES BETWEEN '"+Left(DtoS(dDataBase-365), 6)+"' AND '"+Left(DtoS(dDataBase), 6)+"' AND "
			Do Case
				Case nX == 1
					cQuery+= "ZY_GRUPO IN ('0001','0002','0003','0004','0005','0007')AND "
				Case nX == 2
					cQuery+= "ZY_GRUPO IN ('0003','0004')AND "
				Case nX == 3
					cQuery+= "ZY_GRUPO IN ('0001')AND "
				Case nX == 4
					cQuery+= "ZY_GRUPO IN ('0007')AND "
				Case nX == 5
					cQuery+= "ZY_GRUPO IN ('0005')AND "
				Case nX == 6
					cQuery+= "ZY_GRUPO IN ('0002')AND "
			EndCase
			cQuery+= "       ZY_CLI = '"+cCli+"' AND "
			cQuery+= "       ZY_LOJA = '"+cLoja+"' AND "
			cQuery+= "       "+RetSqlDel("SZY")
			TCQuery ChangeQuery(cQuery) New Alias &(cAli)
			Reclock("SA1", .F.)
			Do Case 
				Case nX == 1
					SA1->A1_DANOTOT:= &(cAli)->(RET)
				Case nX == 2
					SA1->A1_WSCOSEC:= &(cAli)->(RET)
				Case nX == 3
					SA1->A1_WIMPULS:= &(cAli)->(RET)
				Case nX == 4
					SA1->A1_WMULTIP:= &(cAli)->(RET)
				Case nX == 5
					SA1->A1_WCOBERT:= &(cAli)->(RET)
				Case nX == 6
					SA1->A1_WTAKEHO:= &(cAli)->(RET)
			EndCase
			MsUnlock()		
			&(cAli)->(dbCloseArea())
			
		Next nX
	//2013	MsUnlock()
	EndIf
EndIf	

RestArea(aArea)
RestArea(aSA1)
	
Return nRet