#Include "Fileio.ch"
#Include "Topconn.ch"
#Include "tbiconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB109FAT  บAutor  ณEzequiel Pianegonda บ Data ณ  22/03/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImportOrderInvoice - Importacao cabecalho pedidos de venda  บฑฑ
ฑฑบ          ณe notas. ImportOrderItemInvoiceItem - importacao itens dos  บฑฑ
ฑฑบ          ณpedidos. (VENDAS E BONIFICACOES)                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function FB109FAT(_dDataBase)
Local nHandle:= -1
Local nHandle1:= -1
Local cLinha:= ""
Local cQuery:= ""
Local cAli:= GetNextAlias()
Local cArq:= StrTran("\dms\gerados\ImportOrderInvoice_"+DtoS(_dDataBase)+Time()+".txt", ":", "")
Local cArqi:= StrTran("\dms\gerados\ImportOrderItemInvoiceItem_"+DtoS(_dDataBase)+Time()+".txt", ":", "")
Local cAux:= ""
//campos do cabecalho
Local cdOrder:= ""
Local cdVisitInstance:= ""
Local cdCreationUser:= ""
Local cdStore:= ""
Local cdRegion:= ""
Local dtOrder:= ""
Local cdStatusOrder:= ""
Local cdInvoice:= ""
Local dsDisplayText:= ""
Local dtInvoice:= ""
Local cdStatusInvoice:= ""
Local cdTypeInvoice:= ""
//campos dos itens
Local cdProduct:= ""
Local nrSequenceOrder:= ""
Local nrQuantityOrder:= ""
Local vlDiscSubtot:= ""
Local vlSubtotalOrder:= ""
Local vlTaxPriceOrder:= ""
Local nrSequenceInvoice:= ""
Local nrQuantitInvoice:= ""
Local vlSubTotalInvoice:= ""
Local vlTaxPrice:= ""
Local vlDiscountAmount:= ""
Local cdInvoiceItemType:= ""

//RPCSetType(3)
//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '00'
//SetModulo("SIGAFAT","FAT")

//cabecalho e itens
nHandle:= FCREATE(cArq)
If nHandle == -1
	conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
	Return
Else
	//itens
	nHandle1:= FCREATE(cArqi)
	If nHandle == -1
		conout("Erro ao criar arquivo - ferror " + Str(Ferror()))
	Else
		cQuery:= " SELECT * "
		cQuery+= " FROM "+RetSqlName("SFT")+" SFT, "
		cQuery+= "      "+RetSqlName("SB1")+" SB1, "
		cQuery+= "      "+RetSqlName("SF2")+" SF2 "   
		cQuery+= " WHERE FT_TIPOMOV = 'S' AND "
		cQuery+= "       FT_TIPO <> 'D' AND "
		cQuery+= "       FT_DTCANC <> '' AND "
		cQuery+= "       FT_DTCANC > FT_EMISSAO AND "
	  	cQuery+= "       FT_DTCANC BETWEEN '"+DtoS((_dDataBase))+"' AND '"+DtoS(_dDataBase)+"' AND "  
	  	//cQuery+= "  	  FT_EMISSAO BETWEEN '20120702' AND '20120702' AND "
		cQuery+= "       SFT.D_E_L_E_T_ = '' AND "
		cQuery+= "       FT_FILIAL = '"+xFilial("SFT")+"' AND "
		cQuery+= "       SF2.D_E_L_E_T_ = '*' AND "
		cQuery+= "       F2_FILIAL = '"+xFilial("SF2")+"' AND " 
		cQuery+= "       FT_NFISCAL = F2_DOC AND "
		cquery+= "       FT_SERIE = F2_SERIE AND "
		cQuery+= "       FT_CLIEFOR = F2_CLIENTE AND "
		cQuery+= "       FT_LOJA = F2_LOJA AND "
      cQuery+= "       FT_SERIE = FT_SERIE AND "
      cQuery+= "       F2_CLIENTE = FT_CLIEFOR AND "
      cQuery+= "       FT_CFOP IN ('5405', '5102', '5910','5922') AND "
      cQuery+= "       FT_PRODUTO = B1_COD AND "
      cQuery+= "       B1_FILIAL = '"+xFilial("SB1")+"' AND "
      cQuery+= "       B1_GRUPO IN ('0001','0002','0003','0005','0006','0007') AND "
      cQuery+= "       SB1.D_E_L_E_T_ = '' AND "
		cQuery+= "       FT_QUANT > 0 "
		cQuery+= " ORDER BY FT_NFISCAL"
		TCQuery ChangeQuery(cQuery) New Alias &(cAli)
	
		Do While !&(cAli)->(EOF())
			If cdOrder != &(cAli)->(FT_NFISCAL)
				cdOrder:= &(cAli)->(FT_NFISCAL)+Chr(9)
				
				If Empty(GetRota(&(cAli)->(F2_CLIENTE), &(cAli)->(F2_LOJA), StoD(&(cAli)->(F2_DDTVISI))))
					dbSelectArea("DA7")
					dbSetOrder(2)
					dbSeek(xFilial("DA7")+&(cAli)->(F2_CLIENTE)+&(cAli)->(F2_LOJA))
					If Found()
					  	cdVisitInstance:= Alltrim(DA7->DA7_PERCUR)+Alltrim(DA7->DA7_SEQUEN)+&(cAli)->(F2_EMISSAO)+Chr(9)    //+&(cAli)->(F2_DDTVISI)+Chr(9)    
					  //	cdVisitInstance:= ""+Chr(9)
					Else
						cdVisitInstance:= ""+Chr(9)
					EndIf
				Else

					cdVisitInstance:= Alltrim(GetRota(&(cAli)->(F2_CLIENTE), &(cAli)->(F2_LOJA), StoD(&(cAli)->(F2_DDTVISI))))+Chr(9) 
					//cdVisitInstance:= ""+Chr(9)
				EndIf
				
				cdCreationUser:= &(cAli)->(F2_VEND1)+Chr(9)
				cdStore:= &(cAli)->(F2_CLIENTE)+Chr(9)
				cdRegion:= &(cAli)->(F2_VEND1)+Chr(9)
				dtOrder:= Left(&(cAli)->(FT_EMISSAO), 4)+"-"+SubStr(&(cAli)->(FT_EMISSAO), 5, 2)+"-"+Right(&(cAli)->(FT_EMISSAO), 2)+Chr(9)
				cdStatusOrder:= "CANC"+Chr(9)
				cdInvoice:= &(cAli)->(FT_NFISCAL)+Chr(9)
				dsDisplayText:= "BOLETO"+Chr(9)
				dtInvoice:= Left(&(cAli)->(FT_EMISSAO), 4)+"-"+SubStr(&(cAli)->(FT_EMISSAO), 5, 2)+"-"+Right(&(cAli)->(FT_EMISSAO), 2)+Chr(9)
				cdStatusInvoice:= "CANC"+Chr(9)
				cdTypeInvoice:= "VENDA"+Chr(9)
				cLinha:= cdOrder+cdVisitInstance+cdCreationUser+cdStore+cdRegion+dtOrder+cdStatusOrder+cdInvoice+dsDisplayText+dtInvoice+cdStatusInvoice+cdTypeInvoice
				FWrite(nHandle, cLinha+Chr(13)+Chr(10))
			EndIf
			
			cdOrder:= Alltrim(&(cAli)->(FT_NFISCAL))+Chr(9)
			cdProduct:= Alltrim(&(cAli)->(FT_PRODUTO))+Chr(9)
			Do While SubStr(cdProduct, 1, 1) == '0'
				cdProduct:= Right(cdProduct, Len(cdProduct)-1)
			EndDo
			nrSequenceOrder:= Alltrim(&(cAli)->(FT_ITEM))+Chr(9)
			nrQuantityOrder:= Alltrim(cValToChar(Int(&(cAli)->(FT_QUANT)*Posicione("SB1", 1, xFilial("SB1")+&(cAli)->(FT_PRODUTO), "B1_QE"))))+Chr(9)
			vlDiscSubtot:= Alltrim(StrTran(StrTran(Transform(&(cAli)->(FT_DESCONT), "@e 999,999,999.99"), ".", ""), ",", "."))+Chr(9)
			vlSubtotalOrder:= Alltrim(StrTran(StrTran(Transform(&(cAli)->(FT_TOTAL), "@e 999,999,999.99"), ".", ""), ",", "."))+Chr(9)
			vlTaxPriceOrder:= Alltrim(StrTran(StrTran(Transform(&(cAli)->(FT_VALICM)+&(cAli)->(FT_VALPIS)+&(cAli)->(FT_VALCOF), "@e 999,999,999.99"), ".", ""), ",", "."))+Chr(9)
			cdInvoice:= Alltrim(&(cAli)->(FT_NFISCAL))+Chr(9)
			nrSequenceInvoice:= Alltrim(&(cAli)->(FT_ITEM))+Chr(9)

			nrQuantitInvoice:= Alltrim(cValToChar(Int(&(cAli)->(FT_QUANT)*SB1->B1_QE)))+Chr(9) 

			vlSubTotalInvoice:= Alltrim(StrTran(StrTran(Transform(&(cAli)->(FT_TOTAL), "@e 999,999,999.99"), ".", ""), ",", "."))+Chr(9)
			vlTaxPrice:= Alltrim(StrTran(StrTran(Transform(&(cAli)->(FT_VALICM)+&(cAli)->(FT_VALPIS)+&(cAli)->(FT_VALCOF), "@e 999,999,999.99"), ".", ""), ",", "."))+Chr(9)
			vlDiscountAmount:= Alltrim(StrTran(StrTran(Transform(&(cAli)->(FT_DESCONT), "@e 999,999,999.99"), ".", ""), ",", "."))+Chr(9)//"0"+Chr(9)
			cdInvoiceItemType:= IIF(Alltrim(&(cAli)->(FT_CFOP)) $ "5405,5102,5922", "VENDA", IIF(Alltrim(&(cAli)->(FT_CFOP)) $ "5910", "BONIF", ""))+Chr(9)
			cLinha:= cdOrder+cdProduct+nrSequenceOrder+nrQuantityOrder+vlDiscSubtot+vlSubtotalOrder+vlTaxPriceOrder+cdInvoice+nrSequenceInvoice+nrQuantitInvoice+vlSubTotalInvoice+vlTaxPrice+vlDiscountAmount+cdInvoiceItemType
			FWrite(nHandle1, cLinha+Chr(13)+Chr(10))
			
			&(cAli)->(dbSkip())
		EndDo
	
		&(cAli)->(dbCloseArea())
		FClose(nHandle)
		FClose(nHandle1)
	EndIf
EndIf
//RESET ENVIRONMENT
Return {cArq, cArqi}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetWeek   บAutor  ณEzequiel Pianegonda บ Data ณ  25/01/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
/*
Static Function GetWeek(dData, cPercurso)

Do Case
	Case DOW(dData) == 2	//SEGUNDA
		If GetSemana() == 1
			Return IIF(SubStr(cPercurso, 4, 1) $ "0", cPercurso, "")
		Else
			Return IIF(SubStr(cPercurso, 4, 1) $ "5", cPercurso, "")
		EndIf
	Case DOW(dData) == 3	//TERCA
		If GetSemana() == 1
			Return IIF(SubStr(cPercurso, 4, 1) $ "1", cPercurso, "")
		Else
			Return IIF(SubStr(cPercurso, 4, 1) $ "6", cPercurso, "")
		EndIf
	Case DOW(dData) == 4	//QUARTA
		If GetSemana() == 1
			Return IIF(SubStr(cPercurso, 4, 1) $ "2", cPercurso, "")
		Else
			Return IIF(SubStr(cPercurso, 4, 1) $ "7", cPercurso, "")
		EndIf
	Case DOW(dData) == 5	//QUINTA
		If GetSemana() == 1
			Return IIF(SubStr(cPercurso, 4, 1) $ "3", cPercurso, "")
		Else
			Return IIF(SubStr(cPercurso, 4, 1) $ "8", cPercurso, "")
		EndIf
	Case DOW(dData) == 6	//SEXTA
		If GetSemana() == 1
			Return IIF(SubStr(cPercurso, 4, 1) $ "4", cPercurso, "")
		Else
			Return IIF(SubStr(cPercurso, 4, 1) $ "9", cPercurso, "")
		EndIf
EndCase

Return*/
/*
Static Function GetSemana()
Local nRet:= 0
nRet:= Val(Left(RetSem(_dDataBase),2))-IIF(DOW(StoD(Left(DtoS(_dDataBase), 4)+'0101'))==1, 0, 1)
nRet:= IIF((nRet%2 == 0),1,0)
Return nRet

Static Function GetRota(cCli, cLoj)
Local cRota:= ""
Local aArea:= GetArea()
Local cQuery:= ""
Local cAli:= GetNextAlias()

cQuery:= " SELECT * "
cQuery+= " FROM "+RetSqlName("DA7")+" DA7 "
cQuery+= " WHERE DA7_CLIENT = '"+cCli+"' AND "
cQuery+= "       DA7_LOJA = '"+cLoj+"' AND "
cQuery+= "       SUBSTRING(DA7_PERCUR, 4, 1) = '"+cValToChar(GetDiaSemana())+"' AND "
cQuery+= "      "+RetSqlCond("DA7")
TCQuery ChangeQuery(cQuery) New Alias &(cAli)
cRota:= Alltrim(&(cAli)->(DA7_PERCUR))+Alltrim(&(cAli)->(DA7_SEQUEN))
If !Empty(cRota)
	cRota+= DtoS(_dDataBase)
EndIf
&(cAli)->(dbCloseArea())
RestArea(aArea)
Return cRota

Static Function GetDiaSemana()
Local nRet:= 0

If GetSemana() == 0
	nRet:= Dow(_dDataBase)-2
Else
	nRet:= Dow(_dDataBase)+3
EndIf

Return nRet*/

Static Function GetSemana(dData)
Local nRet:= 0
/*nRet:= Val(Left(RetSem(dData),2))-IIF(DOW(StoD(Left(DtoS(dData), 4)+'0101'))==1, 0, 1)
nRet:= IIF((nRet%2 == 0),1,0)*/

cSem := retSem(dData)
nSem:= Val(substring(cSem,At(":",cSem)+1,2)) - IIF(DOW(StoD(Left(DtoS(dData), 4)+'0101'))==1, 1, 0)
//nRet := IIF((nSem%2 == 0),1,0)

//20180105 - Alterado porque na primeira semana do ano estava saindo como 0 ao inv้s de 1.
nRet := nSem%2

nRet := nRet-1


Return nRet

Static Function GetDiaSemana(dData)
Local nRet:= 0

If GetSemana(dData) == 0
	nRet:= Dow(dData)-2
Else
	nRet:= Dow(dData)+3
EndIf

Return nRet

Static Function GetRota(cCli, cLoj, dData)
Local cRota:= ""
Local aArea:= GetArea()
Local cQuery:= ""
Local cAli:= GetNextAlias()

cQuery:= " SELECT * "
cQuery+= " FROM "+RetSqlName("DA7")+" DA7 "
cQuery+= " WHERE DA7_CLIENT = '"+cCli+"' AND "
cQuery+= "       DA7_LOJA = '"+cLoj+"' AND "
cQuery+= "       SUBSTRING(DA7_PERCUR, 4, 1) = '"+cValToChar(GetDiaSemana(dData))+"' AND "
cQuery+= "      "+RetSqlCond("DA7")
TCQuery ChangeQuery(cQuery) New Alias &(cAli)
cRota:= Alltrim(&(cAli)->(DA7_PERCUR))+Alltrim(&(cAli)->(DA7_SEQUEN))
If !Empty(cRota)
	cRota+= DtoS(dData)
EndIf
&(cAli)->(dbCloseArea())
RestArea(aArea)
Return cRota
