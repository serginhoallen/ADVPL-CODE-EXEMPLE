#Include "Fileio.ch"
#Include "Topconn.ch"
#Include "tbiconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB103FAT  บAutor  ณEzequiel Pianegonda บ Data ณ  19/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImportStore - importacao cadastro de clientes               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function FB103FAT(DData)
Local nHandle:= -1
Local cLinha:= ""
Local cQuery:= ""
Local cAli:= GetNextAlias()
Local cArq:= StrTran("\dms\gerados\ImportStore_"+DtoS(dDataBase)+Time()+".txt", ":", "")
//campos do arquivo
Local cdStore:= ""
Local cdStatus:= ""
Local cdStoreBrand:= ""
Local dsName:= ""
Local dsCorporateName:= ""
Local cdClass1:= ""
Local cdClass2:= ""
Local cdCity:= ""
Local cdRegion:= ""
Local nmAddress:= ""
Local nrAddress:= ""
Local dsAddressComplement:= ""
Local nrZipCode:= ""
Local nmNeighborhood:= ""
Local idInstitutionType:= ""
Local cdLegalCode:= ""
Local cdLegal2:= ""
Local cdFrequency:= ""
Local cdEconomicGroup:= ""
Local cdHasContract:= ""
Local dtDueDateContract:= ""
Local cdDebito:= ""
Local cdBussinesType:= ""
Local cdPaymentTerm:= ""
Local cdStoreFiscalClass:= ""
Local cdClosedReason:= ""
Local dsShotName:= ""
Local nrPhone1:= ""
Local nrDDD1:= ""
Local dtStartStore:= ""
Local dtEndStore:= ""
Local cdClienteUrbano:= ""
Local cdClasseVisibilidade:= ""

//RPCSetType(3)
//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '00' TABLES "SA1", "SE4", "SZL"
//SetModulo("SIGAFAT","FAT")

nHandle:= FCREATE(cArq)
If nHandle == -1
	conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
Else                           
/* 2013 - muitos campos - colocados no SQL apenas os campos necessarios
	cQuery:= " SELECT SA1.* "
	cQuery+= " FROM "+RetSqlName("SA1")+" SA1, "
	cQuery+= "      "+RetSqlName("ZZB")+" ZZB "
	cQuery+= " WHERE "
	//cQuery+= "       A1_POSFREG = 'S' AND "
	//cQuery+= "       A1_MSBLQL = '2' AND "  
	//cQuery+= "       SA1.D_E_L_E_T_='' "
	cQuery+= "       ZZB_ALIAS = 'SA1' AND "
	cQuery+= "       ZZB_RECNO = SA1.R_E_C_N_O_ AND "
	cQuery+= "       "+RetSqlCond("SA1")+" AND "
	cQuery+= "       "+RetSqlCond("ZZB")
	cQuery+= " UNION "
	cQuery+= " SELECT * "
	cQuery+= " FROM "+RetSqlName("SA1")+" SA1 "
	cQuery+= " WHERE A1_DALTDMS = 'S' AND "
	cQuery+= "       "+RetSqlCond("SA1")
	*/
/*
SELECT SA1.A1_COD,
SA1.A1_POSFREG,
SA1.A1_CGC,
SA1.A1_NREDUZ,
SA1.A1_NOME,
SA1.A1_CODCAN,
SA1.A1_WTIPNEG,
SA1.A1_EST,
SA1.A1_COD_MUN,
SA1.A1_VEND,
SA1.A1_END,
SA1.A1_COMPLEM,
SA1.A1_CEP,
SA1.A1_BAIRRO,
SA1.A1_PESSOA,
SA1.A1_INSCR,
SA1.A1_DESCFRE,
SA1.A1_CODECO,
SA1.A1_EXCLUSI,
SA1.A1_VALATE,
SA1.A1_LOJA,
SA1.A1_CANAL,
SA1.A1_COND,
SA1.A1_PRAZO,
SA1.A1_DMOTENC,
SA1.A1_CONTATO,
SA1.A1_TEL,
SA1.A1_DDD,
SA1.A1_DTCAD,
SA1.A1_DTCANC,
SA1.A1_DLOCURB,
SA1.A1_WCLASVI
 FROM SA1010 SA1 , ZZB010 ZZB 
WHERE  ZZB_ALIAS = 'SA1' AND ZZB_RECNO = SA1.R_E_C_N_O_ AND A1_FILIAL = '  ' 
AND SA1.D_E_L_E_T_ = ' ' AND ZZB_FILIAL = '00' AND ZZB.D_E_L_E_T_ = ' '  
UNION   
SELECT A1_COD,A1_POSFREG,A1_CGC,
A1_NREDUZ,A1_NOME,
A1_CODCAN,A1_WTIPNEG,
A1_EST,A1_COD_MUN,
A1_VEND,A1_END,
A1_COMPLEM,A1_CEP,
A1_BAIRRO,A1_PESSOA,
A1_INSCR,A1_DESCFRE,
A1_CODECO,A1_EXCLUSI,
A1_VALATE,A1_LOJA,
A1_CANAL,A1_COND,
A1_PRAZO,A1_DMOTENC,
A1_CONTATO,A1_TEL,
A1_DDD,A1_DTCAD,
A1_DTCANC,A1_DLOCURB,
A1_WCLASVI FROM SA1010 SA1 
WHERE  A1_DALTDMS = 'S' AND A1_FILIAL = '  ' AND SA1.D_E_L_E_T_ = ' '
*/

/*20130423 - atual

cQuery:= "SELECT SA1.A1_COD,SA1.A1_POSFREG,SA1.A1_CGC,SA1.A1_NREDUZ,SA1.A1_NOME,SA1.A1_CODCAN,SA1.A1_WTIPNEG,SA1.A1_EST,SA1.A1_COD_MUN,SA1.A1_VEND, "
cQuery+= "SA1.A1_END,SA1.A1_COMPLEM,SA1.A1_CEP,SA1.A1_BAIRRO,SA1.A1_PESSOA,SA1.A1_INSCR,SA1.A1_DESCFRE,SA1.A1_CODECO, "
cQuery+= "SA1.A1_EXCLUSI,SA1.A1_VALATE,SA1.A1_LOJA,SA1.A1_CANAL,SA1.A1_COND,SA1.A1_PRAZO,SA1.A1_DMOTENC,SA1.A1_CONTATO, "
cQuery+= "SA1.A1_TEL,SA1.A1_DDD,SA1.A1_DTCAD,SA1.A1_DTCANC,SA1.A1_DLOCURB,SA1.A1_WCLASVI,SA1.R_E_C_N_O_                                 "
cQuery+= " FROM SA1010 SA1 , ZZB010 ZZB                                                                                   "
cQuery+= "WHERE  ZZB_ALIAS = 'SA1' AND ZZB_RECNO = SA1.R_E_C_N_O_ AND A1_FILIAL = '  '                                     "

//	cQuery+= "       AND "+RetSqlCond("SA1")+" AND "
//	cQuery+= "       "+RetSqlCond("ZZB")

cQuery+= "AND SA1.D_E_L_E_T_ = ' ' AND ZZB_FILIAL = '00' AND ZZB.D_E_L_E_T_ = ' '                                           "
cQuery+= "UNION                                                                                                              "
cQuery+= "SELECT A1_COD,A1_POSFREG,A1_CGC,                                                                                    "
cQuery+= "A1_NREDUZ,A1_NOME,                                                                                                   "
cQuery+= "A1_CODCAN,A1_WTIPNEG,                                                                                                 "
cQuery+= "A1_EST,A1_COD_MUN,                                                                                                     "
cQuery+= "A1_VEND,A1_END,                                                                                                         "
cQuery+= "A1_COMPLEM,A1_CEP,A1_BAIRRO,A1_PESSOA,A1_INSCR,A1_DESCFRE,                                                               "
cQuery+= "A1_CODECO,A1_EXCLUSI,A1_VALATE,A1_LOJA,A1_CANAL,A1_COND,A1_PRAZO,A1_DMOTENC,A1_CONTATO,A1_TEL,A1_DDD,A1_DTCAD,A1_DTCANC,A1_DLOCURB,A1_WCLASVI,R_E_C_N_O_ "
cQuery+= "FROM SA1010 SA1 "
cQuery+= "WHERE  A1_DALTDMS = 'S' AND A1_FILIAL = '  ' AND SA1.D_E_L_E_T_ = ' ' "
                  */
//cQuery+= "       AND "+RetSqlCond("SA1")
	


	cQuery:= " SELECT SA1.A1_COD,SA1.A1_POSFREG,SA1.A1_CGC,SA1.A1_NREDUZ,SA1.A1_NOME,SA1.A1_CODCAN,SA1.A1_WTIPNEG,SA1.A1_EST,SA1.A1_COD_MUN,SA1.A1_VEND, "
    cQuery+= "SA1.A1_END,SA1.A1_COMPLEM,SA1.A1_CEP,SA1.A1_BAIRRO,SA1.A1_PESSOA,SA1.A1_INSCR,SA1.A1_DESCFRE,SA1.A1_CODECO, "
    cQuery+= "SA1.A1_EXCLUSI,SA1.A1_VALATE,SA1.A1_LOJA,SA1.A1_CANAL,SA1.A1_COND,SA1.A1_PRAZO,SA1.A1_DMOTENC,SA1.A1_CONTATO, "
    cQuery+= "SA1.A1_TEL,SA1.A1_DDD,SA1.A1_DTCAD,SA1.A1_DTCANC,SA1.A1_DLOCURB,SA1.A1_WCLASVI,SA1.R_E_C_N_O_  "
	cQuery+= " FROM "+RetSqlName("SA1")+" SA1, "
	cQuery+= "      "+RetSqlName("ZZB")+" ZZB "
	cQuery+= " WHERE "
	//cQuery+= "       A1_POSFREG = 'S' AND "
	cQuery+= "        A1_DESDMS <> '1' AND "  
	//cQuery+= "       A1_MSBLQL = '2' AND "  
	//cQuery+= "       SA1.D_E_L_E_T_ = ' ' "
	//cQuery+= "       AND ZZB.D_E_L_E_T_ = ' '  "
	cQuery+= "       ZZB_ALIAS = 'SA1' AND "
	cQuery+= "       ZZB_RECNO = SA1.R_E_C_N_O_ AND "
	cQuery+= "       "+RetSqlCond("SA1")+" AND "
	cQuery+= "       "+RetSqlCond("ZZB")
	cQuery+= " UNION "
	cQuery+= " SELECT A1_COD,A1_POSFREG,A1_CGC,                                                                                    "
    cQuery+= "A1_NREDUZ,A1_NOME,                                                                                                   "
	cQuery+= "A1_CODCAN,A1_WTIPNEG,                                                                                                 "
	cQuery+= "A1_EST,A1_COD_MUN,                                                                                                     "
	cQuery+= "A1_VEND,A1_END,                                                                                                         "
	cQuery+= "A1_COMPLEM,A1_CEP,A1_BAIRRO,A1_PESSOA,A1_INSCR,A1_DESCFRE,                                                               "
	cQuery+= "A1_CODECO,A1_EXCLUSI,A1_VALATE,A1_LOJA,A1_CANAL,A1_COND,A1_PRAZO,A1_DMOTENC,A1_CONTATO,A1_TEL,A1_DDD,A1_DTCAD,A1_DTCANC,A1_DLOCURB,A1_WCLASVI,R_E_C_N_O_ "	
	cQuery+= " FROM "+RetSqlName("SA1")+" SA1 "
	cQuery+= " WHERE A1_DALTDMS = 'S' AND "   
	cQuery+= "       A1_DESDMS <> '1' AND "  
	cQuery+= "       "+RetSqlCond("SA1")
	
	
	
  	//CqUERY:= "SELECT * FROM SA1010 WHERE A1_DTCAD BETWEEN '20050101' AND '20111231' AND D_E_L_E_T_ = '' AND A1_MSBLQL = '2' "
	
	TCQuery ChangeQuery(cQuery) New Alias &(cAli)
	
	Do While !&(cAli)->(EOF())
		cdStore:= Alltrim(&(cAli)->(A1_COD))+Chr(9)
		cdStatus:= Alltrim(IIF(&(cAli)->(A1_POSFREG) == "N", "DEACT", "APROV"))+Chr(9)
		cdStoreBrand:= Alltrim(IIF(Empty(fBuscaCpo("SZL", 1, xFilial("SZL")+&(cAli)->(A1_CGC), "ZL_CODBAND")) .OR. Alltrim(fBuscaCpo("SZL", 1, xFilial("SZL")+&(cAli)->(A1_CGC), "ZL_CODBAND"))=="98", "8102", fBuscaCpo("SZL", 1, xFilial("SZL")+&(cAli)->(A1_CGC), "ZL_CODBAND")))+Chr(9)
		dsName:= Alltrim(&(cAli)->(A1_NREDUZ))+Chr(9)
		dsCorporateName:= Alltrim(&(cAli)->(A1_NOME))+Chr(9)
		cdClass1:= Alltrim(&(cAli)->(A1_CODCAN))+Chr(9)
		cdClass2:= Alltrim(&(cAli)->(A1_WTIPNEG))+Chr(9)
		cdCity:= UFKIBOM(&(cAli)->(A1_EST))+Alltrim(&(cAli)->(A1_COD_MUN))+Chr(9)
		cdRegion:= Alltrim(&(cAli)->(A1_VEND))+Chr(9)
		nmAddress:= Alltrim(SubStr(&(cAli)->(A1_END), 1, IIF(AT(",", &(cAli)->(A1_END)) == 0, Len(&(cAli)->(A1_END)), AT(",", &(cAli)->(A1_END)))))+Chr(9)
		nrAddress:= Left(StrTran(IIF(AT(",", &(cAli)->(A1_END)) != 0, Alltrim(SubStr(&(cAli)->(A1_END), AT(",", &(cAli)->(A1_END))+1, Len(&(cAli)->(A1_END))-AT(",", &(cAli)->(A1_END)))), 'SN'), " ", ""), 5)+Chr(9)
		dsAddressComplement:= Alltrim(&(cAli)->(A1_COMPLEM))+Chr(9)
		nrZipCode:= Alltrim(&(cAli)->(A1_CEP))+Chr(9)
		nmNeighborhood:= Alltrim(&(cAli)->(A1_BAIRRO))+Chr(9)
		idInstitutionType:= Alltrim(IIF(&(cAli)->(A1_PESSOA) == "F", "0", "1"))+Chr(9)
		cdLegalCode:= Alltrim(&(cAli)->(A1_CGC))+Chr(9)
		cdLegal2:= Alltrim(&(cAli)->(A1_INSCR))+Chr(9)
		cdFrequency:= Alltrim(&(cAli)->(A1_DESCFRE))+Chr(9)//"QUINZENAL 2/4"+Chr(9)
		cdEconomicGroup:= Alltrim(IIF(Empty(&(cAli)->(A1_CODECO)), "SEMGRUPO", &(cAli)->(A1_CODECO)))+Chr(9)
		cdHasContract:= Alltrim(IIF(&(cAli)->(A1_EXCLUSI) == "K", "0", "029"))+Chr(9) //Alltrim(IIF(&(cAli)->(A1_EXCLUSI) == "K", "0", &(cAli)->(A1_CODCONC)))+Chr(9)
		dtDueDateContract:= IIF(Empty(&(cAli)->(A1_VALATE)), "", Alltrim(Left(&(cAli)->(A1_VALATE), 4)+"-"+SubStr(&(cAli)->(A1_VALATE), 5, 2)+"-"+Right(&(cAli)->(A1_VALATE), 2)))+Chr(9)
		cdDebito:= Alltrim(GetAtraso(&(cAli)->(A1_COD), &(cAli)->(A1_LOJA)))+Chr(9)
		cdBussinesType:= Alltrim(&(cAli)->(A1_CANAL))+Chr(9)
		cdPaymentTerm:= Alltrim(fBuscaCpo("SE4", 1, xFilial("SE4")+&(cAli)->(A1_COND), "E4_DCODDMS"))+Chr(9)
		cdStoreFiscalClass:= "0"+Alltrim(&(cAli)->(A1_PRAZO))+Chr(9)
		cdClosedReason:= Alltrim(&(cAli)->(A1_DMOTENC))+Chr(9)
		dsShotName:= Alltrim(&(cAli)->(A1_CONTATO))+Chr(9)
		nrPhone1:= Alltrim(SubStr(&(cAli)->(A1_TEL), 5))+Chr(9)
		nrDDD1:= Alltrim(&(cAli)->(A1_DDD))+Chr(9)
		dtStartStore:= Alltrim(Left(&(cAli)->(A1_DTCAD), 4)+"-"+SubStr(&(cAli)->(A1_DTCAD), 5, 2)+"-"+Right(&(cAli)->(A1_DTCAD), 2))+Chr(9)
		dtEndStore:= IIF(Empty(&(cAli)->(A1_DTCANC)), "", Alltrim(Left(&(cAli)->(A1_DTCANC), 4)+"-"+SubStr(&(cAli)->(A1_DTCANC), 5, 2)+"-"+Right(&(cAli)->(A1_DTCANC), 2)))+Chr(9)
		cdClienteUrbano:= Alltrim(IIF(&(cAli)->(A1_DLOCURB) == "2", "1", "0"))+Chr(9)
		cdClasseVisibilidade:= Alltrim(&(cAli)->(A1_WCLASVI))+Chr(9)

		cLinha:= cdStore+cdStatus+cdStoreBrand+dsName+dsCorporateName+cdClass1+cdClass2+cdCity+cdRegion+nmAddress+nrAddress+dsAddressComplement+nrZipCode+nmNeighborhood+idInstitutionType+cdLegalCode+cdLegal2+cdFrequency+cdEconomicGroup+cdHasContract+dtDueDateContract+cdDebito+cdBussinesType+cdPaymentTerm+cdStoreFiscalClass+cdClosedReason+dsShotName+nrPhone1+nrDDD1+dtStartStore+dtEndStore+cdClienteUrbano+cdClasseVisibilidade
		
		FWrite(nHandle, cLinha+Chr(13)+Chr(10))
		
		//flego os campos A1_DALTDMS e A1_DDATDMS
		dbSelectArea("SA1")
		dbGoTo(&(cAli)->(R_E_C_N_O_))
		RecLock("SA1", .F.)
//		SA1->A1_DALTDMS = 'N'
//		SA1->A1_DDATDMS = dDataBase
		MsUnLock()
		
		&(cAli)->(dbSkip())
	EndDo
	
	//20130425 - para atualizar arquivos do dia 12-04-13 ate 23-04-13
	//TcSqlExec("DELETE FROM "+RetSqlName("ZZB")+" WHERE ZZB_ALIAS = 'SA1' ")
	
	//TcSqlExec("UPDATE "+RetSqlName("SA1")+" SET A1_DALTDMS = 'N' ")
	
	&(cAli)->(dbCloseArea())
	FClose(nHandle)
EndIf
//RESET ENVIRONMENT
Return cArq

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetAtraso บAutor  ณEzequiel Pianegonda บ Data ณ  19/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณIndica se o cliente possui titulos em atraso                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GetAtraso(cCli, cLoja)
Local cRet:= "FALSE"
Local aArea:= GetArea()
Local cQuery:= ""
Local cAli:= GetNextAlias()

cQuery:= " SELECT COALESCE(COUNT(*), 0) QTD "
cQuery+= " FROM "+RetSqlName("SE1")+" SE1 "
cQuery+= " WHERE E1_TIPO IN ('NF', 'CH','DP') AND "
cQuery+= "       E1_SALDO > 0 AND "
cQuery+= "       E1_VENCREA < '"+DtoS(dDataBase)+"' AND "
cQuery+= "       E1_CLIENTE = '"+cCli+"' AND "
cQuery+= "       E1_LOJA = '"+cLoja+"' AND "
cQuery+= "      "+RetSqlCond("SE1")
TCQuery ChangeQuery(cQuery) New Alias &(cAli)
cRet:= IIF(&(cAli)->(QTD) == 0, "FALSE", "TRUE")
&(cAli)->(dbCloseArea())

RestArea(aArea)

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUFKIBOM   บAutor  ณEzequiel Pianegonda บ Data ณ  27/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o codigo do estado segundo cadastro da KIBOM        บฑฑ
ฑฑบ          ณpara geracao dos arquivos do projeto DMS.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function UFKIBOM(cEst)
Local cRet:= ""
cEst:= Upper(Alltrim(cEst))

Do Case
	Case cEst == "TO" 
		cRet:= cValToChar(17)
	Case cEst == "MA" 
		cRet:= cValToChar(21)
	Case cEst == "PI" 
		cRet:= cValToChar(22)
	Case cEst == "CE" 
		cRet:= cValToChar(23)
	Case cEst == "RN" 
		cRet:= cValToChar(24)
	Case cEst == "PB" 
		cRet:= cValToChar(25)
	Case cEst == "PE" 
		cRet:= cValToChar(26)
	Case cEst == "AL" 
		cRet:= cValToChar(27)
	Case cEst == "SE" 
		cRet:= cValToChar(28)
	Case cEst == "BA" 
		cRet:= cValToChar(29)
	Case cEst == "MG" 
		cRet:= cValToChar(31)
	Case cEst == "ES" 
		cRet:= cValToChar(32)
	Case cEst == "RJ" 
		cRet:= cValToChar(33)
	Case cEst == "SP" 
		cRet:= cValToChar(35)
	Case cEst == "PR" 
		cRet:= cValToChar(41)
	Case cEst == "SC" 
		cRet:= cValToChar(42)
	Case cEst == "RS" 
		cRet:= cValToChar(43)
	Case cEst == "MS" 
		cRet:= cValToChar(50)
	Case cEst == "MT" 
		cRet:= cValToChar(51)
	Case cEst == "GO" 
		cRet:= cValToChar(52)
	Case cEst == "DT" 
		cRet:= cValToChar(53)
EndCase
	
Return cRet