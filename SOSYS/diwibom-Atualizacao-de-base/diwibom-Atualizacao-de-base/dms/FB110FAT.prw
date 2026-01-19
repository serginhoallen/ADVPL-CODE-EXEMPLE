#Include "Fileio.ch"
#Include "Topconn.ch"
#Include "tbiconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB110FAT  บAutor  ณEzequiel Pianegonda บ Data ณ  21/12/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImportOrderInvoice - Importacao cabecalho pedidos de venda  บฑฑ
ฑฑบ          ณe notas. ImportOrderItemInvoiceItem - importacao itens dos  บฑฑ
ฑฑบ          ณpedidos. (DEVOLUCOES)                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function FB110FAT(_dDataBase)
	Local nHandle:= -1
	Local cLinha:= ""
	Local cQuery:= ""
	Local cAli:= GetNextAlias()
//Local cArq:= StrTran("\dms\gerados\ImportOrderInvoice_"+DtoS(_dDataBase)+Time()+".txt", ":", "")
//Local cArqi:= StrTran("\dms\gerados\ImportOrderItemInvoiceItem_"+DtoS(_dDataBase)+Time()+".txt", ":", "")
	Local cArq:= 	"\dms\gerados\ImportOrderInvoice_"+DtoS(_dDataBase)+Alltrim(str(Val(StrTran(Time(), ":", ""))+1000))+".txt"
	Local cArqi:= "\dms\gerados\ImportOrderItemInvoiceItem_"+DtoS(_dDataBase)+Alltrim(str(Val(StrTran(Time(), ":", ""))+1000))+".txt"
	Local cAux:= ""
//campos do cabecalho
	Local cdOrder:= ""
	Local cdOrID:= ""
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
	Local nrSeqOrder:= ""
	Local nrQuantityOrder:= ""
	Local vlDiscSubtot:= ""
	Local vlSubtotalOrder:= ""
	Local vlTaxPriceOrder:= ""
	Local nrSequenceInvoice:= ""
	Local nrQuantityInvoice:= ""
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
		Else                                 //20130513 - no final do programa tem o sql abaixo ja formatado para SQL
			cQuery:= " SELECT FT_NFISCAL,"
			cQuery+= "  FT_NFORI "
			cQuery+= " ,F2_CLIENTE "
			cQuery+= " ,F2_LOJA "
			cQuery+= " ,F2_DDTVISI "
			cQuery+= " ,F2_VEND1 "
			cQuery+= " ,F2_EMISSAO "
			cQuery+= " ,FT_PRODUTO "
			cQuery+= " ,FT_ITEMORI "
			cQuery+= " ,FT_ITEM "
			cQuery+= " ,FT_QUANT "
			cQuery+= " ,FT_DESCONT "
			cQuery+= " ,FT_TOTAL "
			cQuery+= " ,FT_VALICM "
			cQuery+= " ,FT_VALPIS "
			cQuery+= " ,FT_EMISSAO "
			cQuery+= " ,FT_VALCOF "
			cQuery+= " ,D2_CF "
			cQuery+= " FROM "+RetSqlName("SFT")+" SFT, "
			cQuery+= "      "+RetSqlName("SF1")+" SF1, "
			cQuery+= "      "+RetSqlName("SB1")+" SB1, "
			cQuery+= "      "+RetSqlName("SF2")+" SF2, "
			cQuery+= "      "+RetSqlName("SD2")+" SD2 "
			cQuery+= " WHERE FT_TIPO = 'D' AND "
			cQuery+= "  FT_TIPOMOV = 'E' AND "
			cQuery+= "       FT_EMISSAO BETWEEN '"+DtoS((_dDataBase))+"' AND '"+DtoS((_dDataBase))+"' AND "
			//cQuery+= "  FT_EMISSAO BETWEEN '20120620' AND '201207631' AND "
			//cQuery+= "  D2_EMISSAO BETWEEN '20110101' AND '20120122' AND "
			cQuery+= "       SFT.D_E_L_E_T_ = '' AND "
			cQuery+= "       FT_FILIAL = '"+xFilial("SFT")+"' AND "
			cQuery+= "       SF1.D_E_L_E_T_ = '' AND "
			cQuery+= "       F1_FILIAL = '"+xFilial("SFT")+"' AND "
			cQuery+= "       FT_NFISCAL = F1_DOC AND "
			cQuery+= "       FT_SERIE = F1_SERIE AND "
			cQuery+= "       FT_CLIEFOR = F1_FORNECE AND "
			cQuery+= "       FT_LOJA = F1_LOJA AND "
			cQuery+= "       F1_FORNECE = FT_CLIEFOR AND "
			cQuery+= "       FT_CFOP IN ('1411', '1202', '1910', '1949') AND "
			cQuery+= "       FT_PRODUTO = B1_COD AND "
			cQuery+= "       D2_TES <> '069' AND "
			cQuery+= "       B1_FILIAL = '"+xFilial("SB1")+"' AND "
			cQuery+= "       B1_GRUPO IN ('0001', '0002', '0003', '0005', '0006', '0007') AND "
			cQuery+= "       SB1.D_E_L_E_T_ = '' AND "
			cQuery+= "       SF2.D_E_L_E_T_ = '' AND "
			cQuery+= "       F2_DOC = FT_NFORI AND "
			cQuery+= "       F2_SERIE = FT_SERORI AND "
			cQuery+= "       F2_FILIAL = '"+xFilial("SF2")+"' AND "
			cQuery+= "       D2_FILIAL = '"+xFilial("SD2")+"' AND "
			cQuery+= "       SD2.D_E_L_E_T_ = '' AND "
			cQuery+= "       D2_DOC = FT_NFORI AND "
			//cQuery+= "     D2_SERIE = FT_SERORI AND "
			cQuery+= "       FT_ITEMORI = D2_ITEM AND "
			cQuery+= "       D2_COD = FT_PRODUTO "
			cQuery+= "       AND FT_TES <> '021' "   //20190218 - PARA NAO ENVIAR MAIS DE UMA INCIDENCIA - PROBLEMA DE TRATAMENTO DA UNILEVER
			cQuery+= "       AND FT_QUANT > 0 "
			cQuery+= " ORDER BY FT_NFORI,FT_NFISCAL"
			TCQuery ChangeQuery(cQuery) New Alias &(cAli)

			Do While !&(cAli)->(EOF())
				//If cdOrder != &(cAli)->(FT_$NFORI)
				//	cdOrder:= &(cAli)->(FT_NFORI)+Chr(9)

				If cdOrID != &(cAli)->(FT_NFORI) + &(cAli)->(FT_NFISCAL)

					cdOrID  := &(cAli)->(FT_NFORI)+ &(cAli)->(FT_NFISCAL)
					cdOrder := &(cAli)->(FT_NFORI)+Chr(9)

					If Empty(GetRota(&(cAli)->(F2_CLIENTE), &(cAli)->(F2_LOJA), StoD(&(cAli)->(F2_DDTVISI))))
						dbSelectArea("DA7")
						dbSetOrder(2)
						dbSeek(xFilial("DA7")+&(cAli)->(F2_CLIENTE)+&(cAli)->(F2_LOJA))
						If Found()
							cdVisitInstance:= Alltrim(DA7->DA7_PERCUR)+Alltrim(DA7->DA7_SEQUEN)+&(cAli)->(F2_EMISSAO)+Chr(9)   //&(cAli)->(F2_DDTVISI)+Chr(9)
							//cdVisitInstance:= ""+Chr(9)
						Else
							cdVisitInstance:= ""+Chr(9)
						EndIf
					Else

						cdVisitInstance:= IIF(StoD(&(cAli)->(F2_EMISSAO)) < StoD('20120101'), "", Alltrim(GetRota(&(cAli)->(F2_CLIENTE), &(cAli)->(F2_LOJA), StoD(&(cAli)->(F2_DDTVISI)))))+Chr(9)
						//cdVisitInstance:= ""+Chr(9)
					EndIf

					cdCreationUser:= &(cAli)->(F2_VEND1)+Chr(9)
					cdStore:= &(cAli)->(F2_CLIENTE)+Chr(9)
					cdRegion:= &(cAli)->(F2_VEND1)+Chr(9)
					dtOrder:= Left(&(cAli)->(FT_EMISSAO), 4)+"-"+SubStr(&(cAli)->(FT_EMISSAO), 5, 2)+"-"+Right(&(cAli)->(FT_EMISSAO), 2)+Chr(9)
					cdStatusOrder:= "DEVOL"+Chr(9)
					cdInvoice:= &(cAli)->(FT_NFISCAL)+Chr(9)
					dsDisplayText:= "BOLETO"+Chr(9)
					dtInvoice:= Left(&(cAli)->(FT_EMISSAO), 4)+"-"+SubStr(&(cAli)->(FT_EMISSAO), 5, 2)+"-"+Right(&(cAli)->(FT_EMISSAO), 2)+Chr(9)
					cdStatusInvoice:= "DELIV"+Chr(9)
					cdTypeInvoice:= "DEVOL"+Chr(9)
					cLinha:= cdOrder+cdVisitInstance+cdCreationUser+cdStore+cdRegion+dtOrder+cdStatusOrder+cdInvoice+dsDisplayText+dtInvoice+cdStatusInvoice+cdTypeInvoice
					FWrite(nHandle, cLinha+Chr(13)+Chr(10))


					//20140814 - Verifica nota de devolu็ใo para reenviar nota original para nใo ocasionar erro
				/*If &(cAli)->(FT_EMISSAO) <> &(cAli)->(F2_EMISSAO)    
					u_fb108fat(&(cAli)->(FT_NFORI), &(cAli)->(FT_SERORI))   
					sleep(1000)
				Endif*/
			EndIf
			
			//cdOrder:= Alltrim(&(cAli)->(FT_NFISCAL))+Chr(9)
			cdOrder:= Alltrim(&(cAli)->(FT_NFORI))+Chr(9)
			cdProduct:= Alltrim(&(cAli)->(FT_PRODUTO))+Chr(9)
			Do While SubStr(cdProduct, 1, 1) == '0'
				cdProduct:= Right(cdProduct, Len(cdProduct)-1)
			EndDo
			
			//nrSeqOrder:= Alltrim(&(cAli)->(FT_ITEM))+Chr(9)
			nrSeqOrder:= Alltrim(&(cAli)->(FT_ITEMORI))+Chr(9)
			
			nrQuantityOrder:= Alltrim(cValToChar(Int(&(cAli)->(FT_QUANT)*Posicione("SB1", 1, xFilial("SB1")+&(cAli)->(FT_PRODUTO), "B1_QE"))))+Chr(9)
			vlDiscSubtot:= Alltrim(StrTran(StrTran(Transform(&(cAli)->(FT_DESCONT), "@e 999,999,999.99"), ".", ""), ",", "."))+Chr(9)
			vlSubtOrder:= Alltrim(StrTran(StrTran(Transform(&(cAli)->(FT_TOTAL), "@e 999,999,999.99"), ".", ""), ",", "."))+Chr(9)
			vlTaxPrOrder:= Alltrim(StrTran(StrTran(Transform(&(cAli)->(FT_VALICM)+&(cAli)->(FT_VALPIS)+&(cAli)->(FT_VALCOF), "@e 999,999,999.99"), ".", ""), ",", "."))+Chr(9)
			cdInvoice:= Alltrim(&(cAli)->(FT_NFISCAL))+Chr(9)
			nrSequenceInvoice:= Alltrim(&(cAli)->(FT_ITEM))+Chr(9)       

			nrQuantitInvoice:= Alltrim(cValToChar(Int(&(cAli)->(FT_QUANT)*SB1->B1_QE)))+Chr(9) 

			vlSubTotalInvoice:= Alltrim(StrTran(StrTran(Transform(&(cAli)->(FT_TOTAL), "@e 999,999,999.99"), ".", ""), ",", "."))+Chr(9)    
			//20141218 = valores do valiimp5 estแo sempre zerados
			//vlTaxPrice:= Alltrim(StrTran(StrTran(Transform(&(cAli)->(FT_VALICM)+&(cAli)->(FT_VALIMP5)+&(cAli)->(FT_VALIMP6), "@e 999,999,999.99"), ".", ""), ",", "."))+Chr(9)
			vlTaxPrice:= Alltrim(StrTran(StrTran(Transform(&(cAli)->(FT_VALICM)+&(cAli)->(FT_VALPIS)+&(cAli)->(FT_VALCOF), "@e 999,999,999.99"), ".", ""), ",", "."))+Chr(9)
			vlDiscountAmount:= Alltrim(StrTran(StrTran(Transform(&(cAli)->(FT_DESCONT), "@e 999,999,999.99"), ".", ""), ",", "."))+Chr(9)//"0"+Chr(9)
			cdInvoiceItemType:= IIF(Alltrim(&(cAli)->(D2_CF)) $ "5405,5102,5922", "VENDA", IIF(Alltrim(&(cAli)->(D2_CF)) $ "5910", "BONIF", ""))+Chr(9)
			cLinha:= cdOrder+cdProduct+nrSeqOrder+nrQuantityOrder+vlDiscSubtot+vlSubtOrder+vlTaxPrOrder+cdInvoice+nrSequenceInvoice+nrQuantitInvoice+vlSubTotalInvoice+vlTaxPrice+vlDiscountAmount+cdInvoiceItemType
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

Static Function GetDiaSemana(dData)
Local nRet:= 0

If GetSemana(dData) == 0
	nRet:= Dow(dData)-2
Else
	nRet:= Dow(dData)+3
EndIf

Return nRet


