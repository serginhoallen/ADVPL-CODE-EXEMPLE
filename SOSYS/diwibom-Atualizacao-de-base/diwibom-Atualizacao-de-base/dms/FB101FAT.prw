#Include "Fileio.ch"
#Include "Topconn.ch"
#Include "tbiconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB101FAT  บAutor  ณEzequiel Pianegonda บ Data ณ  19/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImportRegionUser - Layout importacao regioes                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function FB101FAT(_dDataBase)
Local nHandle:= -1
Local cLinha:= ""
Local cQuery:= ""
Local cAli:= GetNextAlias()
Local cArq:= StrTran("\dms\gerados\ImportRegionUser_"+DtoS(_dDataBase)+Time()+".txt", ":", "")
//campos do arquivo
Local cdRegion:= ""
Local cdRegionType:= "ZONE"
Local dsRegion:= ""
Local cdRegionStatus:= ""
Local cdParentRegion:= ""
Local cdUser:= ""
Local nmFirstName:= ""
Local nmLastName:= ""
Local nrPhone1:= ""
Local nrPhone2:= ""
Local Email:= ""
Local cdUserStatus:= ""

//RPCSetType(3)
//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '00'
//SetModulo("SIGAFAT","FAT")

nHandle:= FCREATE(cArq)
If nHandle == -1
	conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
Else
	//busco todos os vendedores
	cQuery:= " SELECT SA3.* "
	cQuery+= " FROM "+RetSqlName("SA3")+" SA3, "
	cQuery+= "      "+RetSqlName("ZZB")+" ZZB "
	cQuery+= " WHERE (A3_SUPER <> '' OR A3_COD IN (SELECT DISTINCT A3_SUPER FROM "+RetSqlName("SA3")+" SA3 WHERE A3_SUPER <> '' AND "+RetSqlCond("SA3")+")) AND "  
	cQuery+= "        SA3.D_E_L_E_T_='' AND "
	cQuery+= "       ZZB_ALIAS = 'SA3' AND "
	cQuery+= "       ZZB_RECNO = SA3.R_E_C_N_O_ AND "
	cQuery+= "       "+RetSqlCond("SA3")+" AND "
	cQuery+= "       "+RetSqlCond("ZZB")
	cQuery+= " UNION "
	cQuery+= " SELECT * "
	cQuery+= " FROM "+RetSqlName("SA3")+" SA3 "
	cQuery+= " WHERE A3_DALTDMS = 'S' AND "
	cQuery+= "       "+RetSqlCond("SA3")
	
	TCQuery ChangeQuery(cQuery) New Alias &(cAli)
	
	Do While !&(cAli)->(EOF())
		cdRegion:= Alltrim(&(cAli)->(A3_COD))+Chr(9)
		cdRegionType:= IIF(Empty(&(cAli)->(A3_SUPER)), "DISTR", "ZONE")+Chr(9)
		dsRegion:= Alltrim(&(cAli)->(A3_COD))+"-"+Alltrim(&(cAli)->(A3_NREDUZ))+Chr(9)
		cdRegionStatus:= Alltrim(IIF(&(cAli)->(A3_MSBLQL) == "1", "DEACT", "ACT"))+Chr(9)
	  //	cdRegionStatus:= "ACT"+Chr(9)
		cdParentRegion:= Alltrim(&(cAli)->(A3_SUPER))+Chr(9)
		cdUser:= Alltrim(&(cAli)->(A3_COD))+Chr(9)
		//nmFirstName:= Alltrim(&(cAli)->(A3_NREDUZ))+Chr(9)
		//nmLastName:= Alltrim(&(cAli)->(A3_NOME))+Chr(9)
		nmFirstName:= Alltrim(SubStr(&(cAli)->(A3_NOME), 1, AT(" ", &(cAli)->(A3_NOME))))+Chr(9)
		nmLastName:= Alltrim(SubStr(&(cAli)->(A3_NOME), AT(" ", &(cAli)->(A3_NOME))))+Chr(9)
		nrPhone1:= Alltrim(&(cAli)->(A3_CELULAR))+Chr(9)
		nrPhone2:= ""+Chr(9)
		Email:= Alltrim(&(cAli)->(A3_EMAIL))+Chr(9) 
		cdUserStatus:= Alltrim(IIF(&(cAli)->(A3_MSBLQL) == "1", "DEACT", "ACT"))+Chr(9)
	  //	cdUserStatus:= "ACT"+Chr(9)
		cLinha:= cdRegion+cdRegionType+dsRegion+cdRegionStatus+cdParentRegion+cdUser+nmFirstName+nmLastName+nrPhone1+nrPhone2+Email+cdUserStatus
		FWrite(nHandle, cLinha+Chr(13)+Chr(10))
		&(cAli)->(dbSkip())
	EndDo
	
	TcSqlExec("DELETE FROM "+RetSqlName("ZZB")+" WHERE ZZB_ALIAS = 'SA3' ")
	TcSqlExec("UPDATE "+RetSqlName("SA3")+" SET A3_DALTDMS = 'N' ")
	
	&(cAli)->(dbCloseArea())
	FClose(nHandle)
EndIf
//RESET ENVIRONMENT
Return cArq