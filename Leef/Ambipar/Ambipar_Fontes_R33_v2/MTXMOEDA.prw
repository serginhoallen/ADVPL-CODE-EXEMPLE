#Include "Protheus.ch"
Static aMoedaFat

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MTXMOEDA บAutor  ณ Experfite          บ Data ณ  02/05/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de entrada na fun็ใo xMoeda                          บฑฑ
ฑฑบ          ณ - Utilizado para alterar a cota็ใo da moeda da Fatura TMS  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AMBIPAR                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function MTXMOEDA()
Local aAreaAux,cAliasQry,cQuery
Local nValor,nMoedp,nMoedd,dData,nDecimal,nTaxap,nTaxad,nValRet

Default aMoedaFat := {"",0}

nValor   := PARAMIXB[1]
nMoedp   := PARAMIXB[2]
nMoedd   := PARAMIXB[3]
dData    := PARAMIXB[4]
nDecimal := PARAMIXB[5]
nTaxap   := PARAMIXB[6]
nTaxad   := PARAMIXB[7]
nValRet  := PARAMIXB[8]

//-- Se estiver sendo chamado pelo TMS, na fatura, para a moeda 2, verifica a taxa dos CRT's para utilizar no tํtulo (SE1) da Fatura 
If nMoedp <> 1 .And. IsInCallStack("Tmsa850Grava") .And. DT6->(FieldPos("DT6_TXMOED")) > 0 ;
   .And. Type("cFatura") <> "U" .And. Type("cTipo") <> "U" .And. Type("aCols") <> "U" ;
   .And. Len(aCols) >= 1 .And. Len(aCols[1]) > 1 .And. ValType(aCols[1][1]) == "C" 

	aMoedaFat := {"",0}
	aAreaAux := GetArea()
	cAliasQry := GetNextAlias()                                           

	cQuery := " SELECT TOP 1 DT6_TXMOED FROM " + RetSqlName("DT6") + " DT6 "
	cQuery += " WHERE DT6_FILIAL = '" + xFilial("DT6") + "' "
	cQuery += " AND DT6_PREFIX = '" + aCols[1][1] + "' "
	cQuery += " AND DT6_NUM    = '" + cFatura + "' "
	cQuery += " AND DT6_TIPO   = '" + cTipo   + "' "
	cQuery += " AND D_E_L_E_T_ = ' ' "
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
	
	//-- Apenas utiliza a cota็ใo dos CTR's se houver cota็ใo preenchida no CRT (por conven็ใo, 1 por fatura ou tds utilizarใo mesma taxa - conf. PE 850But)
	If (cAliasQry)->(!Eof()) .And. (cAliasQry)->DT6_TXMOED > 0 
		nValRet := Round(NoRound((nValor * (cAliasQry)->DT6_TXMOED),3),2)
		aMoedaFat := {cFatura,(cAliasQry)->DT6_TXMOED}
	EndIf
	(cAliasQry)->(DbCloseArea())

	RestArea(aAreaAux)
EndIf

Return nValRet                                     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ TxMoed850บAutor  ณ Experfite          บ Data ณ  02/05/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para retornar o cache da cota็ใo apurada para a     บฑฑ
ฑฑบ          ณ fatura TMS (variแvel estแtica)                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AMBIPAR                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function TxMoed850(cFatura)
Local nRet := 0

Default aMoedaFat := {"",0}

If !Empty(cFatura) .And. AllTrim(cFatura) == AllTrim(aMoedaFat[1])
	nRet := aMoedaFat[2] 
EndIf

Return nRet