#Include "Fileio.ch"
#Include "Topconn.ch"
#Include "tbiconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB102FAT  ºAutor  ³Ezequiel Pianegonda º Data ³  19/12/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ImportQuota - importacao metas de venda por vendedor        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FB102FAT(_dDataBase)
Local nHandle:= -1
Local cLinha:= ""
Local cQuery:= ""
Local cAli:= GetNextAlias()
Local cArq:= StrTran("\dms\gerados\ImportQuota_"+DtoS(_dDataBase)+Time()+".txt", ":", "")
//campos do arquivo
Local cdQuota:= ""
Local nrMonth:= ""
Local nrYear:= ""
Local cdRegion:= ""
Local cdClassification:= ""
Local vlQuota:= ""
Local vlQuotaLT:= ""
Local cdClientPotencial:= ""
Local cdStatus:= ""
Local cdEan:= ""
Local cdBusinessType:= ""
Local cdSKU:= ""

//RPCSetType(3)
//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '00' TABLES "SBM"
//SetModulo("SIGAFAT","FAT")

nHandle:= FCREATE(cArq)
If nHandle == -1
	conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
Else
	//metas dos vendedores
	cQuery:= " SELECT ZW_GRUPO, ZW_ANOMES, ZW_VEND, META "
	cQuery+= " FROM ( "
	cQuery+= "      SELECT ZW_GRUPO, ZW_ANOMES, ZW_VEND, SUM(ZW_META) META "
	cQuery+= "      FROM "+RetSqlName("SZW")+" SZW "
	cQuery+= "      WHERE ZW_ANOMES = '"+Left(DtoS(_dDataBase), 6)+"' AND "
	cQuery+= "            ZW_GRUPO IN ('0001', '0002', '0007', '0003', '0005') AND "
	cQuery+= "            "+RetSqlCond("SZW")
	cQuery+= "      GROUP BY ZW_GRUPO, ZW_ANOMES, ZW_VEND "
	cQuery+= "      ) METAS "
	cQuery+= " WHERE ZW_GRUPO IN ('0001') "
	
	cQuery+= " UNION ALL "
	
	cQuery+= " SELECT ZW_GRUPO, ZW_ANOMES, ZW_VEND, SUM(META) "
	cQuery+= " FROM ( "
	cQuery+= "      SELECT CASE WHEN ZW_GRUPO = '0007' THEN '0002' ELSE '0002' END ZW_GRUPO, ZW_ANOMES, ZW_VEND, META "
	cQuery+= "      FROM ( "
	cQuery+= "           SELECT ZW_GRUPO, ZW_ANOMES, ZW_VEND, SUM(ZW_META) META "
	cQuery+= "           FROM "+RetSqlName("SZW")+" SZW "
	cQuery+= "           WHERE ZW_ANOMES = '"+Left(DtoS(_dDataBase), 6)+"' AND "
	cQuery+= "                 ZW_GRUPO IN ('0001', '0002', '0007', '0003', '0005') AND "
	cQuery+= "                 "+RetSqlCond("SZW")
	cQuery+= "           GROUP BY ZW_GRUPO, ZW_ANOMES, ZW_VEND "
	cQuery+= "           ) METAS "
	cQuery+= "      WHERE ZW_GRUPO IN ('0002', '0007') "
	cQuery+= "      ) METAS "
	cQuery+= " GROUP BY ZW_GRUPO, ZW_ANOMES, ZW_VEND "

	cQuery+= " UNION ALL "

	cQuery+= " SELECT ZW_GRUPO, ZW_ANOMES, ZW_VEND, SUM(META) "
	cQuery+= " FROM ( "
	cQuery+= "      SELECT CASE WHEN ZW_GRUPO = '0005' THEN '0003' ELSE '0003' END ZW_GRUPO, ZW_ANOMES, ZW_VEND, META "
	cQuery+= "      FROM ( "
	cQuery+= "           SELECT ZW_GRUPO, ZW_ANOMES, ZW_VEND, SUM(ZW_META) META "
	cQuery+= "           FROM "+RetSqlName("SZW")+" SZW "
	cQuery+= "           WHERE ZW_ANOMES = '"+Left(DtoS(_dDataBase), 6)+"' AND "
	cQuery+= "                 ZW_GRUPO IN ('0001', '0002', '0007', '0003', '0005') AND "
	cQuery+= "                "+RetSqlCond("SZW")
	cQuery+= "           GROUP BY ZW_GRUPO, ZW_ANOMES, ZW_VEND "
	cQuery+= "           ) METAS "
	cQuery+= "      WHERE ZW_GRUPO IN ('0003', '0005') "
	cQuery+= "      ) METAS "
	cQuery+= " GROUP BY ZW_GRUPO, ZW_ANOMES, ZW_VEND "
	
	cQuery+= " UNION ALL "
	
	//metas dos coordenadores
	
	cQuery+= " SELECT DISTINCT ZW_GRUPO, ZW_ANOMES, ZW_COORD, SUM(ZW_META) "
	cQuery+= " FROM "+RetSqlName("SZW")+" SZW "
	cQuery+= " WHERE ZW_ANOMES = '"+Left(DtoS(_dDataBase), 6)+"' AND "
	cQuery+= "       ZW_GRUPO IN ('0001') AND "
	cQuery+= "      "+RetSqlCond("SZW")
	cQuery+= " GROUP BY ZW_GRUPO, ZW_ANOMES, ZW_COORD "

	cQuery+= " UNION ALL "

	cQuery+= " SELECT ZW_GRUPO, ZW_ANOMES, ZW_COORD, SUM(META) "
	cQuery+= " FROM ( "
	cQuery+= "      SELECT CASE ZW_GRUPO WHEN '0007' THEN '0002' ELSE '0002' END ZW_GRUPO, ZW_ANOMES, ZW_COORD, SUM(ZW_META) META "
	cQuery+= "      FROM "+RetSqlName("SZW")+" SZW "
	cQuery+= "      WHERE ZW_ANOMES = '"+Left(DtoS(_dDataBase), 6)+"' AND "
	cQuery+= "            ZW_GRUPO IN ('0002', '0007') AND "
	cQuery+= "            "+RetSqlCond("SZW")
	cQuery+= "      GROUP BY ZW_GRUPO, ZW_ANOMES, ZW_COORD "
	cQuery+= "      ) METAS "
	cQuery+= " GROUP BY ZW_GRUPO, ZW_ANOMES, ZW_COORD "

	cQuery+= " UNION ALL "

	cQuery+= " SELECT ZW_GRUPO, ZW_ANOMES, ZW_COORD, SUM(META) "
	cQuery+= " FROM ( "
	cQuery+= "      SELECT CASE ZW_GRUPO WHEN '0005' THEN '0003' ELSE '0003' END ZW_GRUPO, ZW_ANOMES, ZW_COORD, SUM(ZW_META) META "
	cQuery+= "      FROM "+RetSqlName("SZW")+" SZW "
	cQuery+= "      WHERE ZW_ANOMES = '"+Left(DtoS(_dDataBase), 6)+"' AND "
	cQuery+= "            ZW_GRUPO IN ('0003', '0005') AND "
	cQuery+= "            "+RetSqlCond("SZW")
	cQuery+= " GROUP BY ZW_GRUPO, ZW_ANOMES, ZW_COORD "
	cQuery+= ") METAS "
	cQuery+= " GROUP BY ZW_GRUPO, ZW_ANOMES, ZW_COORD "
		
	TCQuery ChangeQuery(cQuery) New Alias &(cAli)
	
	Do While !&(cAli)->(EOF())
		cdQuota:= "KPI_MENSAL_VENDAS_NIV_LT"+Chr(9)
		nrMonth:= Alltrim(Right(&(cAli)->(ZW_ANOMES), 2))+Chr(9)
		nrYear:= Alltrim(Left(&(cAli)->(ZW_ANOMES), 4))+Chr(9)
		cdRegion:= Alltrim(&(cAli)->(ZW_VEND))+Chr(9)
		cdClassification:= Alltrim(fBuscaCpo("SBM", 1, xFilial("SBM")+&(cAli)->(ZW_GRUPO), "BM_DCLASS2"))+Chr(9)
		vlQuota:= StrTran(StrTran(Alltrim(Transform(0, "@e 999,999,999.99")), '.', ''), ',', '.')+Chr(9)
		vlQuotaLT:= StrTran(StrTran(Alltrim(Transform(&(cAli)->(META), "@e 999,999,999.99")), '.', ''), ',', '.')+Chr(9)
		cdClientPotencial:= ""+Chr(9)
		cdStatus:= "ACT"+Chr(9)
		cdEan:= ""+Chr(9)
		cdBusinessType:= ""+Chr(9)
		cdSKU:= ""+Chr(9)
		cLinha:= cdQuota+nrMonth+nrYear+cdRegion+cdClassification+vlQuota+vlQuotaLT+cdClientPotencial+cdStatus+cdEan+cdBusinessType+cdSKU
		FWrite(nHandle, cLinha+Chr(13)+Chr(10))
		&(cAli)->(dbSkip())
	EndDo
	
	&(cAli)->(dbCloseArea())
	FClose(nHandle)
EndIf
//RESET ENVIRONMENT
Return cArq