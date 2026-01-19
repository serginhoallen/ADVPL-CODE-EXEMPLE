#INCLUDE "totvs.ch"
#INCLUDE "protheus.ch"                            
#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

User Function HDPFAT04(cCod)

	Local cCodProd	:= AllTrim(cCod)
	Local cQuery	:= ""
	Local cAliasTMP	:= GetNextAlias()

	cQuery += "SELECT MAX(B1_COD) + 1 COD FROM SB1010 WHERE D_E_L_E_T_ = '' AND B1_TIPO <> 'PA' AND LEN(B1_COD) < 6 AND B1_COD BETWEEN " 

	Do Case
		Case cCodProd $ "500/509"
			cQuery += "'50000' AND '50999'"	
		Case cCodProd $ "510/519"	
			cQuery += "'51000' AND '51999'"
		Case cCodProd $ "520/529"	
            cQuery += "'52000' AND '52999'"
		Case cCodProd $ "600/649"	
            cQuery += "'60000' AND '64999'"
		Case cCodProd $ "650/699"	
            cQuery += "'65000' AND '69999'"
		Case cCodProd $ "700/749"	
            cQuery += "'70000' AND '74999'"
		Case cCodProd $ "750/799"	
            cQuery += "'75000' AND '79999'"
		Case cCodProd $ "530/534"	
            cQuery += "'53000' AND '53499'"
		Case cCodProd $ "535/539"	
            cQuery += "'53500' AND '53999'"
		Case cCodProd $ "540/549"		
            cQuery += "'54000' AND '54999'"
		Case cCodProd $ "550/559"	
            cQuery += "'55000' AND '55999'"
		Case cCodProd $ "580/589"	
            cQuery += "'58000' AND '58999'"
		Case cCodProd $ "590/599"	
            cQuery += "'59000' AND '59999'"
		Case cCodProd $ "100/109"	
            cQuery += "'10000' AND '10999'"
		Case cCodProd $ "110/119"	
            cQuery += "'11000' AND '11999'"
		Case cCodProd $ "120/129"	
            cQuery += "'12000' AND '12999'"
		Case cCodProd $ "130/134"	
            cQuery += "'13000' AND '13499'"
		Case cCodProd $ "135/139"	
            cQuery += "'13500' AND '13999'"
		Case cCodProd $ "140/159"	
            cQuery += "'14000' AND '15999'"
		Case cCodProd $ "160/169"	
            cQuery += "'16000' AND '16999'"
		Case cCodProd $ "170/174"	
            cQuery += "'17000' AND '17499'"
		Case cCodProd $ "175/179"	
            cQuery += "'17500' AND '17999'"
		Case cCodProd $ "180/184"	
            cQuery += "'18000' AND '18499'"
		Case cCodProd $ "185/189"	
            cQuery += "'18500' AND '18999'"
		Case cCodProd $ "190/194"	
            cQuery += "'19000' AND '19499'"
		Case cCodProd $ "195/199"	
            cQuery += "'19500' AND '19999'"
		Case cCodProd $ "200/209"	
            cQuery += "'20000' AND '20999'"
		Case cCodProd $ "210/219"	
            cQuery += "'21000' AND '21999'"
		Case cCodProd $ "220/229"	
            cQuery += "'22000' AND '22999'"
		Case cCodProd $ "230/234"	
            cQuery += "'23000' AND '23499'"
		Case cCodProd $ "900/909"	
            cQuery += "'90000' AND '90999'"
		Case cCodProd $ "910/919"	
            cQuery += "'91000' AND '91999'"
		Case cCodProd $ "920/929"	
            cQuery += "'92000' AND '92999'"
		Case cCodProd $ "930/939"	
            cQuery += "'93000' AND '93999'"
		Case cCodProd $ "940/949"	
            cQuery += "'94000' AND '94999'"
		Case cCodProd $ "950/959"	
            cQuery += "'95000' AND '95999'"
		Case cCodProd $ "960/969"	
            cQuery += "'96000' AND '96999'"
		Case cCodProd $ "400/449"	
            cQuery += "'40000' AND '44999'"
		Case cCodProd $ "450/489"	
            cQuery += "'45000' AND '48999'"
		Case cCodProd $ "490/499"
			cQuery += "'49000' AND '49999'"
		OtherWise	 
		 	Return
	EndCase

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTMP, .F., .T.)
	
	DbSelectArea((cAliasTMP))
	If !Eof() 
		cCodProd := PADL(cValToChar((cAliasTMP)->COD) + SPACE(30), 30)
		FWFldPut("B1_COD",cCodProd)
	Endif
	
	(cAliasTMP)->(DbCloseArea())
	
Return