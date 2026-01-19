#Include "Fileio.ch"
#Include "Topconn.ch"
#Include "tbiconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB105FAT  ºAutor  ³Ezequiel Pianegonda º Data ³  19/12/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ImportCabinetInventory - inventario de conservadoras        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FB105FAT(_dDataBase)
Local nHandle:= -1
Local cLinha:= ""
Local cQuery:= ""
Local cAli:= GetNextAlias()
Local cArq:= StrTran("\dms\gerados\ImportCabinetInventory_"+DtoS(_dDataBase)+Time()+".txt", ":", "")
//campos do arquivo
Local cdCabinet:= ""
Local cdStore:= ""
Local cdStatus:= ""
Local dtInventory:= ""
Local dsGluingStatus:= ""
Local dsLocationStore:= ""

//RPCSetType(3)
//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '00' TABLES "SA1", "ST9"
//SetModulo("SIGAFAT","FAT")

nHandle:= FCREATE(cArq)
If nHandle == -1
	conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
Else
	cQuery:= " SELECT T9_CLIENTE, T9_DSTATUS, T9_DADESIV, T9_LOJACLI, T9_CODBEM, T9_PROPRI, T9_DCODBAR "
	cQuery+= " FROM "+RetSqlName("ST9")+" ST9 "
	//cQuery+= "      "+RetSqlName("ZZB")+" ZZB "
	cQuery+= " WHERE T9_PROPRI='K' AND "
	cQuery+= "       T9_CODFAMI = '000100' AND " 
	//cQuery+= "       T9_SITBEM = 'A' AND "
	//cQuery+= "       ZZB_ALIAS = 'ST9' AND "
	//cQuery+= "       ZZB_RECNO = ST9.R_E_C_N_O_ AND "
	cQuery+= "       "+RetSqlCond("ST9") "
	//cQuery+= "       "+RetSqlCond("ZZB")
	/*cQuery+= " UNION "
	cQuery+= " SELECT T9_CLIENTE, T9_DSTATUS, T9_DADESIV, T9_LOJACLI, T9_CODBEM, T9_PROPRI "
	cQuery+= " FROM "+RetSqlName("ST9")+" ST9 "
	cQuery+= " WHERE T9_DALTDMS = 'S' AND "
	cQuery+= "       "+RetSqlCond("ST9")*/
	
	TCQuery ChangeQuery(cQuery) New Alias &(cAli)
	
	Do While !&(cAli)->(EOF())
		If EMPTY(&(cAli)->(T9_DCODBAR))
			cdCabinet:= Alltrim(&(cAli)->(T9_CODBEM))+Chr(9)
		else
			cdCabinet:= Alltrim(&(cAli)->(T9_DCODBAR))+Chr(9)
		EndIf	
		If &(cAli)->(T9_PROPRI) == "K"
			Do While SubStr(cdCabinet, 1, 1) == '0'  
				cdCabinet:= Right(cdCabinet, Len(cdCabinet)-1)  
			EndDo
			cdCabinet:= "2236"+cdCabinet
		EndIf
		
		cdStore:= Alltrim(IIF(   Alltrim(&(cAli)->(T9_CLIENTE)) == "001839" .or. Alltrim(&(cAli)->(T9_DSTATUS)) $ "NOVA;REPLA;MANUT;DESCA;PERD;PROC" , "", &(cAli)->(T9_CLIENTE)))+Chr(9)
		cdStatus:= Alltrim(&(cAli)->(T9_DSTATUS))+Chr(9)//"ALOC"+Chr(9)//Alltrim(&(cAli)->(T9_DSTATUS))+Chr(9)
		dtInventory:= Alltrim(Left(DtoS(_dDataBase), 4)+"-"+SubStr(DtoS(_dDataBase), 5, 2)+"-"+Right(DtoS(_dDataBase), 2))+Chr(9)
		dsGluingStatus:= Alltrim(&(cAli)->(T9_DADESIV))+Chr(9)//"001"+Chr(9)
		dsLocationStore:= IIF( Alltrim(&(cAli)->(T9_CLIENTE)) == "001839" .or. Alltrim(&(cAli)->(T9_DSTATUS)) $ "NOVA;REPLA;MANUT;DESCA;PERD;PROC" , "", Alltrim(fBuscaCpo("SA1", 1, xFilial("SA1")+&(cAli)->(T9_CLIENTE)+&(cAli)->(T9_LOJACLI), "A1_WLOCALI")))+Chr(9)
		cLinha:= cdCabinet+cdStore+cdStatus+dtInventory+dsGluingStatus+dsLocationStore
		FWrite(nHandle, cLinha+Chr(13)+Chr(10))
		&(cAli)->(dbSkip())
	EndDo
	
	TcSqlExec("DELETE FROM "+RetSqlName("ZZB")+" WHERE ZZB_ALIAS = 'ST9' ")
	TcSqlExec("UPDATE "+RetSqlName("ST9")+" SET T9_DALTDMS = 'N' ")
	
	&(cAli)->(dbCloseArea())
	FClose(nHandle)
EndIf
//RESET ENVIRONMENT
Return cArq
