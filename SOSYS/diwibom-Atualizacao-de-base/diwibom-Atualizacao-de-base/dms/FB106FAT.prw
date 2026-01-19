#Include "Fileio.ch"
#Include "Topconn.ch"
#Include "tbiconn.ch"

#DEFINE _sEnter  CHR(13)+chr(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB106FAT  บAutor  ณEzequiel Pianegonda บ Data ณ  19/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImportStock - importacao estoque diario.                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function FB106FAT(_dDataBase)
Local nHandle:= -1
Local cLinha:= ""
Local cQuery:= ""
Local cAli:= GetNextAlias()
Local cArq:= StrTran("\dms\gerados\ImportStock_"+DtoS(_dDataBase)+Time()+".txt", ":", "")
//campos do arquivo
Local cdProduct:= ""
Local vlMonthAmount:= ""
Local vlMonthQuantity:= ""
Local vlReceivedQuantity:= ""
Local vlDispatchedQuantity:= ""
Local dtStok:= ""
Local cdStatus:= ""

//RPCSetType(3)
//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '00'
//SetModulo("SIGAFAT","FAT")

nHandle:= FCREATE(cArq)
If nHandle == -1
	conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
Else
	cQuery:= " SELECT * "
	cQuery+= " FROM "+RetSqlName("SB1")+" SB1, "
	cQuery+= "      "+RetSqlName("SB2")+" SB2 "
	cQuery+= " WHERE B1_COD = B2_COD AND "
	cQuery+= "       B1_LOCPAD = B2_LOCAL AND "
	cQuery+= "       B1_ENVDMIS = 'S' AND "
	cQuery+= "       B1_TIPO = 'PA' AND "
	cQuery+= "       B1_LOCPAD = '01' AND "
  	cQuery+= "       B1_MSBLQL = '2' AND " 
	cQuery+= "       B1_GRUPO IN ('0001','0002','0003','0005','00006','00007') AND "
	cQuery+= "      "+RetSqlCond("SB1")+" AND "
	cQuery+= "      "+RetSqlCond("SB2")
	
	TCQuery ChangeQuery(cQuery) New Alias &(cAli)
	
	Do While !&(cAli)->(EOF())
		cdProduct:= Alltrim(&(cAli)->(B1_COD))+Chr(9)
		Do While SubStr(cdProduct, 1, 1) == '0'
			cdProduct:= Right(cdProduct, Len(cdProduct)-1)
		EndDo
		
		
		If (cAli)->B1_QE > 0
			_QtdEmb := (cAli)->B1_QE
		Else
			_QtdEmb := 1
		EndIf	
		
		//vlMonthAmount:= Alltrim(StrTran(StrTran(cValToChar(&(cAli)->(B2_VATU1)), '.', ''), ',', '.'))+Chr(9)
		// 20190801 - Colocado . no lugar da virgula
		//vlMonthAmount:= Alltrim(StrTran(StrTran(cValToChar(&(cAli)->(B2_DCUSDMS)), '.', ''), ',', '.'))+Chr(9)
		vlMonthAmount:= Alltrim(StrTran(cValToChar(&(cAli)->(B2_DCUSDMS)), ',', '.'))+Chr(9)
		//vlMonthQuantity:= Alltrim(StrTran(StrTran(cValToChar(&(cAli)->(B2_QATU)*&(cAli)->(B1_QE)), '.', ''), ',', '.'))+Chr(9)
		vlMonthQuantity:= Alltrim(StrTran(StrTran(cValToChar(&(cAli)->(B2_DQTDDMS)), '.', ''), ',', '.'))+Chr(9)
		//vlMonthQuantity:= Alltrim(StrTran(StrTran(cValToChar(_QtdEmb), '.', ''), ',', '.'))+Chr(9)
		//vlReceivedQuantity:= Alltrim(StrTran(StrTran(cValToChar(GetEnt(&(cAli)->(B1_COD),_dDataBase)), '.', ''), ',', '.'))+Chr(9)
		//vlDispatchedQuantity:= Alltrim(StrTran(StrTran(cValToChar(GetSai(&(cAli)->(B1_COD),_dDataBase)), '.', ''), ',', '.'))+Chr(9)
		vlReceivedQuantity:= Alltrim(StrTran(StrTran(cValToChar(GetEnt(&(cAli)->(B1_COD),_dDataBase)*_QtdEmb), '.', ''), ',', '.'))+Chr(9)
		vlDispatchedQuantity:= Alltrim(StrTran(StrTran(cValToChar(GetSai(&(cAli)->(B1_COD),_dDataBase)*_QtdEmb), '.', ''), ',', '.'))+Chr(9)
		dtStok:= Left(DtoS(_dDataBase), 4)+"-"+SubStr(DtoS(_dDataBase), 5, 2)+"-"+Right(DtoS(_dDataBase), 2)+Chr(9)
		cdStatus:= IIF(Alltrim(&(cAli)->(B1_MSBLQL)) == "1", "DEACT", "ACT")+Chr(9)
		cLinha:= cdProduct+vlMonthAmount+vlMonthQuantity+vlReceivedQuantity+vlDispatchedQuantity+dtStok+cdStatus
		FWrite(nHandle, cLinha+Chr(13)+Chr(10))
		&(cAli)->(dbSkip())
	EndDo
	
	&(cAli)->(dbCloseArea())
	FClose(nHandle)
EndIf
//RESET ENVIRONMENT
Return cArq

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetSai    บAutor  ณEzequiel Pianegonda บ Data ณ  19/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca as saidas de um produto                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GetSai(cProd,_dDataBase)
Local nRet:= 0
Local _nQtdEmp := 0 //20210524 - Marchi - Solicitado pelo Diogo para acrescentar a quantidade empenhado เ qtde de saํdas
Local aArea:= GetArea()
Local cQuery:= ""
Local cAli:= GetNextAlias()
Local _sCfopSai := SuperGetMv("DW_DMSCFS")

cQuery:= " SELECT SUM(FT_QUANT) QTD "
cQuery+= " FROM "+RetSqlName("SFT")+" SFT "
cQuery+= " WHERE FT_PRODUTO = '"+cProd+"' AND "
cQuery+= "       FT_ENTRADA BETWEEN '"+DtoS(FirstDay(_dDataBase))+"' AND '"+DtoS(_dDataBase)+"' AND "
cQuery+= "       FT_TIPOMOV = 'S' AND "
cQuery+= "       FT_ESTOQUE = 'S' AND "
//cQuery+= "       FT_CFOP IN ('5405', '5102', '5910') AND "
cQuery+= "       FT_CFOP IN ("+_sCfopSai+") AND "
cQuery+= "       FT_OBSERV <> 'NF CANCELADA' AND "
cQuery+= "       FT_DTCANC = '' AND "
cQuery+= "     "+RetSqlCond("SFT")
TCQuery ChangeQuery(cQuery) New Alias &(cAli)
nRet:= &(cAli)->(QTD)
&(cAli)->(dbCloseArea())

//20210524 - Marchi - Solicitado pelo Diogo para acrescentar a quantidade empenhado เ qtde de saํdas
//_nQtdEmp := GetEmpenho(cProd)
//nRet += _nQtdEmp

RestArea(aArea)
Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetEnt    บAutor  ณEzequiel Pianegonda บ Data ณ  19/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca as entradas de um produto                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GetEnt(cProd,_dDataBase)
Local nRet:= 0
Local aArea:= GetArea()
Local cQuery:= ""
Local cAli:= GetNextAlias()
Local _sCfopEnt := SuperGetMv("DW_DMSCFE")

cQuery:= " SELECT SUM(FT_QUANT) QTD "
cQuery+= " FROM "+RetSqlName("SFT")+" SFT "
cQuery+= " WHERE FT_PRODUTO = '"+cProd+"' AND "
cQuery+= "       FT_ENTRADA BETWEEN '"+DtoS(FirstDay(_dDataBase))+"' AND '"+DtoS(_dDataBase)+"' AND "
cQuery+= "       FT_TIPOMOV = 'E' AND "
cQuery+= "       FT_ESTOQUE = 'S' AND "
//cQuery+= "       FT_CFOP IN ('1411', '1202', '1910', '1949','2403') AND "
cQuery+= "       FT_CFOP IN ("+_sCfopEnt+") AND "
cQuery+= "       FT_OBSERV <> 'NF CANCELADA' AND "
cQuery+= "     "+RetSqlCond("SFT")
TCQuery ChangeQuery(cQuery) New Alias &(cAli)
nRet:= &(cAli)->(QTD)
&(cAli)->(dbCloseArea())

RestArea(aArea)
Return nRet

//20210524 - Marchi - Rotina responsแvel por retornar a quantidade empenhada do item
Static Function GetEmpenho(cProd)
	Local _sQuery := ""
	Local _aAreaEmp := GetArea()
	Local _nRet := 0

	_sQuery := "SELECT (B2_RESERVA) AS QTDEMP" +_sEnter
	_sQuery += "  FROM SB2010                 " +_sEnter
	_sQuery += "  WHERE D_E_L_E_T_ = ''       " +_sEnter
	_sQuery += "    AND B2_COD = '"+cProd+"'   " +_sEnter
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),"_SQLEMP",.f.,.f.) 
	
	While !_SQLEMP->(EOF())
		_nRet += _SQLEMP->QTDEMP	
		_SQLEMP->(dbSkip())
	End
	_SQLEMP->(dbCloseArea())
	RestArea(_aAreaEmp)

Return _nRet
