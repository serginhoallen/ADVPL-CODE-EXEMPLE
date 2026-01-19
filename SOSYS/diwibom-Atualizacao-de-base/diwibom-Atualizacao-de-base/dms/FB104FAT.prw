#Include "Fileio.ch"
#Include "Topconn.ch"
#Include "tbiconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB104FAT  ºAutor  ³Ezequiel Pianegonda º Data ³  19/12/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ImportCabinet - Importacao dados conservadoras              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FB104FAT(_dDataBase)
Local nHandle:= -1
Local cLinha:= ""
Local cQuery:= ""
Local cAli:= GetNextAlias()
Local cArq:= StrTran("\dms\gerados\ImportCabinet_"+DtoS(_dDataBase)+Time()+".txt", ":", "")
//campos do arquivo
Local cdCabinet:= ""
Local dsCabinet:= ""
Local cdStatus:= ""
Local cdCabinetType:= ""
Local dsManufacturer:= ""
Local cdModel:= ""
Local dsModel:= ""
Local dsVoltage:= ""
Local dtManufacture:= ""

//RPCSetType(3)
//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '00' TABLES "ZZA", "ST7"
//SetModulo("SIGAFAT","FAT")

nHandle:= FCREATE(cArq)
If nHandle == -1
	conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
Else
	cQuery:= " SELECT ST9.* "
	cQuery+= " FROM "+RetSqlName("ST9")+" ST9 "
	//cQuery+= "      "+RetSqlName("ZZB")+" ZZB "
	cQuery+= " WHERE T9_PROPRI = 'D' AND "
	cQuery+= "       T9_CODFAMI = '000100' AND "
  	cQuery+= "       T9_SITBEM = 'A' AND "  
  	cQuery+= "       ST9.D_E_L_E_T_=''  "
	//cQuery+= "       ZZB_ALIAS = 'ST9' AND "
	//cQuery+= "       ZZB_RECNO = ST9.R_E_C_N_O_ AND "
	//cQuery+= "       "+RetSqlCond("ST9") AND "
	//cQuery+= "       "+RetSqlCond("ZZB")
  //	cQuery+= " UNION "
	//cQuery+= " SELECT * "
	//cQuery+= " FROM "+RetSqlName("ST9")+" ST9 "
	//cQuery+= " WHERE T9_DALTDMS = 'S' AND "
	//cQuery+= "       "+RetSqlCond("ST9")
	
	TCQuery ChangeQuery(cQuery) New Alias &(cAli)
	
	Do While !&(cAli)->(EOF())
	
		If EMPTY(&(cAli)->T9_DCODBAR)
			cdCabinet:= Alltrim(&(cAli)->(T9_CODBEM))+Chr(9)
		else
			cdCabinet:= Alltrim(&(cAli)->(T9_DCODBAR))+Chr(9)
		EndIf	
		
		dsCabinet:= Alltrim(Alltrim(fBuscaCpo("ZZA", 1, xFilial("ZZA")+&(cAli)->(T9_DMODCON), "ZZA_DESCRI")))+Chr(9)//Alltrim(Alltrim(fBuscaCpo("ZZA", 1, xFilial("ZZA")+"100000067846", "ZZA_DESCRI")))+Chr(9)//Alltrim(Alltrim(fBuscaCpo("ZZA", 1, xFilial("ZZA")+&(cAli)->(T9_CODMOD), "ZZA_DESCRI")))+Chr(9)
		cdStatus:= Alltrim(IIF(&(cAli)->(T9_SITBEM) == "A", "ACT", "DEACT"))+Chr(9)
		cdCabinetType:= Alltrim(IIF(&(cAli)->(T9_TIPO) == "H", "HORIZONTAL", IIF(&(cAli)->(T9_TIPO) == "V", "VERTICAL", "OUTROS")))+Chr(9)
		dsManufacturer:= Alltrim(fBuscaCpo("ST7", 1, &(cAli)->(T9_FILIAL)+&(cAli)->(T9_FABRICA), "T7_NOME"))+Chr(9)
		cdModel:= Alltrim(&(cAli)->(T9_DMODCON))+Chr(9) //"100000067846"+Chr(9)//Alltrim(&(cAli)->(T9_CODMOD))+Chr(9)
		dsModel:= Alltrim(Alltrim(fBuscaCpo("ZZA", 1, xFilial("ZZA")+&(cAli)->(T9_DMODCON), "ZZA_DESCRI")))+Chr(9)//Alltrim(fBuscaCpo("ZZA", 1, xFilial("ZZA")+"100000067846", "ZZA_DESCRI"))+Chr(9)//Alltrim(fBuscaCpo("ZZA", 1, &(cAli)->(T9_FILIAL)+cdModel, "ZZA_DESCRI"))+Chr(9)
		dsVoltage:= Alltrim(Alltrim(IIF(&(cAli)->(T9_VOLTS) == "1", "110", IIF(&(cAli)->(T9_VOLTS) == "2", "220", "BIVOL"))))+Chr(9)
		dtManufacture:=Left(&(cAli)->(T9_DTCOMPR), 4)+"-"+SubStr(&(cAli)->(T9_DTCOMPR), 5, 2)+"-"+Right(&(cAli)->(T9_DTCOMPR), 2)+Chr(9)

		cLinha:= cdCabinet+dsCabinet+cdStatus+cdCabinetType+dsManufacturer+cdModel+dsModel+dsVoltage+dtManufacture
		FWrite(nHandle, cLinha+Chr(13)+Chr(10))
		&(cAli)->(dbSkip())
	EndDo
	
	&(cAli)->(dbCloseArea())
	FClose(nHandle)
EndIf
//RESET ENVIRONMENT
Return cArq
