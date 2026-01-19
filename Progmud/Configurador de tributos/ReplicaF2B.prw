#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#Include "FWEditPanel.CH"

user function recadF2B()

	Local cFilOrig := "02041"
	Local cQuery   := ""
	Local cAliasNew:= GetNextAlias()
	//Local aFilDest := {"02021","02023","02024","02048","02049","02052","02053","02054","02056","02060"}
	Local aFilDest := {"02021"}
	Local nX       := 0
	Local nRec       := 0

	For nX := 1 to Len(aFilDest)

		DbSelectArea("F2B")

		cAliasNew:= GetNextAlias()
		cQuery := " SELECT * "
		cQuery += " FROM F2B000 F2B "
		cQuery += " WHERE F2B.D_E_L_E_T_<> '*' "
		cQuery += " AND  F2B.F2B_FILIAL = '"+cFilOrig+"'"
		cQuery += " AND  F2B.F2B_REGRA IN ( 'TR0001','TR0002')"
		cQuery += " AND  F2B.F2B_ALTERA = '2' "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query

		(cAliasnew)->(dbgotop())

		While (cAliasnew)->(!eof())

			nRec      := (cAliasnew)->(Recno())
			cF2BFIL   := aFilDest[nX]
			cF2BID    := FWUUID("F2B")
			cF2BREGR  := (cAliasnew)->F2B_REGRA
			cF2BDESC  := (cAliasnew)->F2B_DESC
			cF2BTRIB  := (cAliasnew)->F2B_TRIB
			dF2BVINI  := date()
			dF2BVFIM  := STOD((cAliasnew)->F2B_VIGFIM)
			cF2BRBAS := (cAliasnew)->F2B_RBASE
			cF2BRALI := (cAliasnew)->F2B_RALIQ
			cF2BPEROD := (cAliasnew)->F2B_PEROD
			cF2BPERPA := (cAliasnew)->F2B_PERFPA
			cF2BPERFO := (cAliasnew)->F2B_PERFOP
			cF2BPERPR := (cAliasnew)->F2B_PERFPR
			cF2BRFIN  := (cAliasnew)->F2B_RFIN
			cF2BALT   := (cAliasnew)->F2B_ALTERA
			dF2BDALT  := date()
			cF2BHRALT := (cAliasnew)->F2B_HRALT
			cF2BTRMAJ := (cAliasnew)->F2B_TRBMAJ
			cF2BDEEP  := (cAliasnew)->F2B_DEDDEP
			cF2BDEDPR := (cAliasnew)->F2B_DEDPRO
			cF2BCODES := (cAliasnew)->F2B_CODESC
			cF2BMAXMI := (cAliasnew)->F2B_MAXMIN
			nF2BVLMIN := (cAliasnew)->F2B_VLRMIN
			nF2BVLMAX := (cAliasnew)->F2B_VLRMAX
			cF2BOPMIN := (cAliasnew)->F2B_OPRMIN
			cF2BOPMAX := (cAliasnew)->F2B_OPRMAX
			cF2BORIG  := (cAliasnew)->F2B_ORIGEM
			cF2BCVMD5 := GetChvMd5()
			nF2BRDBAS := (cAliasnew)->F2B_RDBASE
			cF2BRCUST := (cAliasnew)->F2B_RCUSTO
			cF2BSTATS :=  "1"
			cF2BACMAX := (cAliasnew)->F2B_ACMAX
			cF2BACMIN := (cAliasnew)->F2B_ACMIN

			if !Empty(cF2BID)
				DbSelectArea("F2B")
				DBSetOrder(5)
				if !dbseek(avkey(cF2BFIL,"F2B_FILIAL")+avkey(cF2BTRIB,"F2B_TRIB")+	avkey(cF2BREGR,"F2B_REGRA"))
					Reclock("F2B",.T.)
					F2B->F2B_FILIAL  := cF2BFIL
					F2B->F2B_ID      := cF2BID
					F2B->F2B_REGRA   := cF2BREGR
					F2B->F2B_DESC    := cF2BDESC
					F2B->F2B_TRIB    := cF2BTRIB
					F2B->F2B_RBASE   := cF2BRBAS
					F2B->F2B_RALIQ   := cF2BRALI
					//F2B->F2B_DTRIB   := cF2BDTRIB
					F2B->F2B_VIGINI  := dF2BVINI
					F2B->F2B_VIGFIM  := dF2BVFIM
					//F2B->F2B_DBASE   := cF2BDBAS
					//F2B->F2B_BBASE   := cF2BBBAS
					//F2B->F2B_DALIQ   := cF2BDALIQ
					//F2B->F2B_BALIQ   := cF2BBALIQ
					F2B->F2B_PEROD   := cF2BPEROD
					//F2B->F2B_DOD     := cF2BDOD
					F2B->F2B_PERFPA  := cF2BPERPA
					//F2B->F2B_DPA     := cF2BDPA
					F2B->F2B_PERFOP  := cF2BPERFO
					//F2B->F2B_DOP     := cF2BDOP
					F2B->F2B_PERFPR  := cF2BPERPR
					//F2B->F2B_DPR     := cF2BDPR
					F2B->F2B_RFIN    := cF2BRFIN
					//F2B->F2B_DFIN    := cF2BDFIN
					//F2B->F2B_DAPUR   := cF2BDAPUR
					//F2B->F2B_BND     := cF2BBND
					F2B->F2B_ALTERA  := cF2BALT
					F2B->F2B_DTALT   := dF2BDALT
					F2B->F2B_HRALT   := cF2BHRALT
					//F2B->F2B_BBASES  := cF2BBBAS
					//F2B->F2B_DBASES  := cF2BDBAS
					F2B->F2B_TRBMAJ  := cF2BTRMAJ
					//F2B->F2B_DETMAG  := cF2BDEMAG
					F2B->F2B_DEDDEP  := cF2BDEEP
					//F2B->F2B_DETDEP  := cF2BDETDE
					F2B->F2B_DEDPRO  := cF2BDEDPR
					//F2B->F2B_DETPRO  := cF2BDETPR
					F2B->F2B_CODESC  := cF2BCODES
					//F2B->F2B_DESESC  := cF2BDDESC
					F2B->F2B_MAXMIN  := cF2BMAXMI
					//F2B->F2B_RCGUIA  := cF2BRCGUI
					//F2B->F2B_DRUGIA  := cF2BDRUGI
					F2B->F2B_VLRMIN  := nF2BVLMIN
					F2B->F2B_VLRMAX  := nF2BVLMAX
					F2B->F2B_OPRMIN  := cF2BOPMIN
					F2B->F2B_OPRMAX  := cF2BOPMAX
					F2B->F2B_ORIGEM  := cF2BORIG
					F2B->F2B_CHVMD5  := cF2BCVMD5
					F2B->F2B_RDBASE  := nF2BRDBAS
					F2B->F2B_RCUSTO  := cF2BRCUST
					F2B->F2B_STATUS  := cF2BSTATS
					//F2B->F2B_DCUSTO  := cF2BDCUST
					//F2B->F2B_TPREG   := cF2BTPREG
					//F2B->F2B_TBRCONF := cF2BTBCON
					//F2B->F2B_CONREG  := cF2BCOREG
					F2B->F2B_ACMAX   := cF2BACMAX
					F2B->F2B_ACMIN   := cF2BACMIN
					MsUnlock()
				EndIf
				("F2B")->(DbCloseArea())
			EndIf

			(cAliasnew)->(DbGoTo(nRec)) // Volta pro registro da origem
			(cAliasnew)->(DbSkip())     // Pula pro proximo

		EndDo
	next
	(cAliasnew)->(DbCloseArea())

	NX := 0
//      REGRA DE CALCULO DE DOCUMENTO FISCAL. 
	For nX := 1 to Len(aFilDest)

		DbSelectArea("CIN")
		cAliasNew:= GetNextAlias()

		cQuery := " SELECT DISTINCT  F2B_ID, CIN_CODIGO, CIN_DESCR, CIN_TREGRA, CAST(CIN_FORMUL AS VARCHAR(8000)) AS FORMULA, CIN_REGRA, CIN_FNPI, CIN_ALTERA "
		cQuery += " FROM CIN000 TAB  "
		cQuery += " INNER JOIN F2B000 F2B ON  ( "
		cQuery += " CIN_REGRA = F2B_REGRA  "
		cQuery += " AND F2B_FILIAL = '"+aFilDest[nX]+"'  "
		cQuery += " AND F2B.D_E_L_E_T_<> '*' "
		cQuery += " AND F2B_ALTERA = '2' ) "
		cQuery += " WHERE TAB.D_E_L_E_T_<> '*'  "
		cQuery += " AND  TAB.CIN_FILIAL = '"+cFilOrig+"' "
		cQuery += " AND  TAB.CIN_REGRA IN ( 'TR0001' , 'TR0002') "
		cQuery += " AND TAB.CIN_ALTERA = '0' "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query

		(cAliasnew)->(dbgotop())

		While (cAliasnew)->(!eof())

			nRec := (cAliasnew)->(Recno())

			cCINFIL   := aFilDest[nX]
		//	cCINID    := FWUUID("CIN")
			cCINCOD   := (cAliasnew)->CIN_CODIGO
			cCINDESC  := (cAliasnew)->CIN_DESCR
			cCINTRGR  := (cAliasnew)->CIN_TREGRA
			cCINREGR  := (cAliasnew)->CIN_REGRA
			cCINIRGR  := (cAliasnew)->F2B_ID
			cCINFORM  := (cAliasnew)->FORMULA
			cCINFNPI  := (cAliasnew)->CIN_FNPI
			cCINALTER := (cAliasnew)->CIN_ALTERA

			if !Empty(cCINCOD)
				DbSelectArea("CIN")
				DBSetOrder(1)
				if !dbseek(avkey(cCINFIL,"CIN_FILIAL")+avkey(cCINCOD,"CIN_CODIGO")+	avkey(cCINALTER,"CIN_ALTERA"))
					Reclock("CIN",.T.)
					CIN->CIN_FILIAL  := cCINFIL
				//	CIN->CIN_ID      := cCINID
					CIN->CIN_CODIGO  := cCINCOD
					CIN->CIN_DESCR   := cCINDESC
					CIN->CIN_TREGRA  := cCINTRGR
					CIN->CIN_REGRA   := cCINREGR
					CIN->CIN_IREGRA  := cCINIRGR
					CIN->CIN_FORMUL  := cCINFORM
					CIN->CIN_FNPI    := cCINFNPI
					CIN->CIN_ALTERA  := cCINALTER
					//MSMM(, nTamObserv, , cObservacao, 1, , , "SB1", "B1_CODOBS")
					MsUnlock()
				EndIf
				("CIN")->(DbCloseArea())
			EndIf

			(cAliasnew)->(DbGoTo(nRec)) // Volta pro registro da origem
			(cAliasnew)->(DbSkip())     // Pula pro proximo

		endDo

		(cAliasnew)->(DbCloseArea())

	Next

	NX := 0
//      REGRA DE CALCULO DE DOCUMENTO FISCAL
	For nX := 1 to Len(aFilDest)

		DbSelectArea("CIN")
		cAliasNew:= GetNextAlias()

		cQuery := " SELECT DISTINCT  F27_ID ,CIN_CODIGO, CIN_DESCR, CIN_TREGRA, CAST(CIN_FORMUL AS VARCHAR(8000)) AS FORMULA,  CIN_REGRA, CIN_FNPI, CIN_ALTERA  "
		cQuery += " FROM CIN000 TAB   "
		cQuery += " INNER JOIN F27000 F27 ON  (  "
		cQuery += " CIN_REGRA = F27_CODIGO  "
		cQuery += " AND F27_FILIAL = '"+aFilDest[nX]+"'  "
		cQuery += " AND F27.D_E_L_E_T_<> '*' "
		cQuery += " AND F27_ALTERA = '2' )  "
		cQuery += " WHERE TAB.D_E_L_E_T_<> '*'   "
		cQuery += " AND  TAB.CIN_FILIAL = '02041'  "
		cQuery += " AND  TAB.CIN_REGRA IN ( 'TB0001')  "
		cQuery += " AND TAB.CIN_ALTERA = '0'  "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query

		(cAliasnew)->(dbgotop())

		While (cAliasnew)->(!eof())

			nRec := (cAliasnew)->(Recno())

			cCINFIL   := aFilDest[nX]
		//	cCINID    := FWUUID("CIN")
			cCINCOD   := (cAliasnew)->CIN_CODIGO
			cCINDESC  := (cAliasnew)->CIN_DESCR
			cCINTRGR  := (cAliasnew)->CIN_TREGRA
			cCINREGR  := (cAliasnew)->CIN_REGRA
			cCINIRGR  := (cAliasnew)->F27_ID
			cCINFORM  := (cAliasnew)->FORMULA
			cCINFNPI  := (cAliasnew)->CIN_FNPI
			cCINALTER := (cAliasnew)->CIN_ALTERA

			if !Empty(cCINCOD)
				DbSelectArea("CIN")
				DBSetOrder(1)
				if !dbseek(avkey(cCINFIL,"CIN_FILIAL")+avkey(cCINCOD,"CIN_CODIGO")+	avkey(cCINALTER,"CIN_ALTERA"))
					Reclock("CIN",.T.)
					CIN->CIN_FILIAL := cCINFIL
				//	CIN->CIN_ID      := cCINID
					CIN->CIN_CODIGO := cCINCOD
					CIN->CIN_DESCR   := cCINDESC
					CIN->CIN_TREGRA  := cCINTRGR
					CIN->CIN_REGRA   := cCINREGR
					CIN->CIN_IREGRA  := cCINIRGR
					CIN->CIN_FORMUL  := cCINFORM
					CIN->CIN_FNPI    := cCINFNPI
					CIN->CIN_ALTERA  := cCINALTER
					//MSMM(, nTamObserv, , cObservacao, 1, , , "SB1", "B1_CODOBS")
					MsUnlock()
				EndIf
				("CIN")->(DbCloseArea())
			EndIf

			(cAliasnew)->(DbGoTo(nRec)) // Volta pro registro da origem
			(cAliasnew)->(DbSkip())     // Pula pro proximo

		endDo

		(cAliasnew)->(DbCloseArea())

	Next

	NX := 0
	//Base de ALIQUOTA
	For nX := 1 to Len(aFilDest)

		DbSelectArea("CIN")
		cAliasNew:= GetNextAlias()

		cQuery := " SELECT DISTINCT  F28_ID ,CIN_CODIGO, CIN_DESCR, CIN_TREGRA, CAST(CIN_FORMUL AS VARCHAR(8000)) AS FORMULA,  CIN_REGRA, CIN_FNPI, CIN_ALTERA  "
		cQuery += " FROM CIN000 TAB   "
		cQuery += " INNER JOIN F28000 F28 ON  (  "
		cQuery += " CIN_REGRA = F28_CODIGO  "
		cQuery += " AND F28_FILIAL = '"+aFilDest[nX]+"'  "
		cQuery += " AND F28.D_E_L_E_T_<> '*' "
		cQuery += " AND F28_ALTERA = '2' )  "
		cQuery += " WHERE TAB.D_E_L_E_T_<> '*'   "
		cQuery += " AND TAB.CIN_FILIAL = '02041'  "
		cQuery += " AND TAB.CIN_REGRA IN ( 'CBS001', 'IBS001')  "
		cQuery += " AND CIN_CODIGO IN ('A:IBS001' ,  'A:CBS001') "
		cQuery += " AND TAB.CIN_ALTERA = '0'  "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query

		(cAliasnew)->(dbgotop())

		While (cAliasnew)->(!eof())

			nRec := (cAliasnew)->(Recno())

			cCINFIL   := aFilDest[nX]
			cCINID    := FWUUID("CIN")
			cCINCOD   := (cAliasnew)->CIN_CODIGO
			cCINDESC  := (cAliasnew)->CIN_DESCR
			cCINTRGR  := (cAliasnew)->CIN_TREGRA
			cCINREGR  := (cAliasnew)->CIN_REGRA
			cCINIRGR  := (cAliasnew)->F28_ID
			cCINFORM  := (cAliasnew)->FORMULA
			cCINFNPI  := (cAliasnew)->CIN_FNPI
			cCINALTER := (cAliasnew)->CIN_ALTERA

			if !Empty(cCINCOD)
				DbSelectArea("CIN")
				DBSetOrder(1)
				if !dbseek(avkey(cCINFIL,"CIN_FILIAL")+avkey(cCINCOD,"CIN_CODIGO")+	avkey(cCINALTER,"CIN_ALTERA"))
					Reclock("CIN",.T.)
					CIN->CIN_FILIAL  := cCINFIL
					CIN->CIN_ID      := cCINID
					CIN->CIN_CODIGO  := cCINCOD
					CIN->CIN_DESCR   := cCINDESC
					CIN->CIN_TREGRA  := cCINTRGR
					CIN->CIN_REGRA   := cCINREGR
					CIN->CIN_IREGRA  := cCINIRGR
					CIN->CIN_FORMUL  := cCINFORM
					CIN->CIN_FNPI    := cCINFNPI
					CIN->CIN_ALTERA  := cCINALTER
					MsUnlock()
				EndIf
				("CIN")->(DbCloseArea())
			EndIf

			(cAliasnew)->(DbGoTo(nRec)) // Volta pro registro da origem
			(cAliasnew)->(DbSkip())     // Pula pro proximo

		endDo

		(cAliasnew)->(DbCloseArea())

	Next





	FWAlertSuccess("Processo finalizado!", "F2B Sucesso!")

return


static function GetChvMd5()

	local oModel := FWLoadModel('FISA160')
	local cChave := ''
	local cPrefixo := 'CONFITRIB-'
	local cChvMd5 := ''
	local lIsClassification := FWIsInCallStack('IntegraRegras')

	DbSelectArea("F2B")

	oModel:Activate()

	if ( lIsClassification )
		cPrefixo := 'CLASSTRIB-'
	endif

	cChave := oModel:GetValue('FISA160', 'F2B_TRIB')
	cChave += oModel:GetValue('FISA160', 'F2B_RBASE')
	cChave += oModel:GetValue('FISA160', 'F2B_RALIQ')
	cChave += oModel:GetValue('FISA160', 'F2B_PEROD')
	cChave += oModel:GetValue('FISA160', 'F2B_PERFPA')
	cChave += oModel:GetValue('FISA160', 'F2B_PERFOP')
	cChave += oModel:GetValue('FISA160', 'F2B_PERFPR')
	cChave += oModel:GetValue('FISA160', 'F2B_RFIN')
	cChave += oModel:GetValue('FISA160', 'F2B_RAPUR')
	cChave += oModel:GetValue('FISA160', 'F2B_RND')
	cChave += oModel:GetValue('FISA160', 'F2B_RBASES')
	cChave += oModel:GetValue('FISA160', 'F2B_TRBMAJ')
	cChave += oModel:GetValue('FISA160', 'F2B_DEDDEP')
	cChave += oModel:GetValue('FISA160', 'F2B_DEDPRO')
	cChave += oModel:GetValue('FISA160', 'F2B_CODESC')
	cChave += oModel:GetValue('FISA160', 'F2B_MAXMIN')
	cChave += oModel:GetValue('FISA160', 'F2B_RGGUIA')
	cChave += CValToChar(oModel:GetValue('FISA160', 'F2B_VLRMAX'))
	cChave += CValToChar(oModel:GetValue('FISA160', 'F2B_VLRMIN'))
	cChave += oModel:GetValue('FISA160', 'F2B_OPRMIN')
	cChave += oModel:GetValue('FISA160', 'F2B_OPRMAX')

	cChvMd5 := cPrefixo + Md5(cChave)

	oModel:DeActivate()
	oModel:Destroy()

return cChvMd5


	aFilDest := {"01010","02021","02023","02024","02048","02049","02052","02053","02054","02056","02060","02061","02068","02070","02071","02072","06060","10001","10004","10005","10006","10007","10008","10009","12001","12002","13001","14140","14141","14143","14150","14151","14152","14153","14154","14156","16160","16175","22220","23230","26261","26263","27270","28280"}


//,"29290","31001","34001","38001","39001","39002","46001","51001","51003","51004","51005","51006","51007","51008","51009","51011","53001","54001","59001","60001","60002","62001","63001","64001","67001","67002","67003","67004","73001","76001","83001","99001","99002","B9001","C0001","D3001","D4001","D4002","D5001","D6001","D6002","D6003","D6004","E0001","E3001","E4001","E4002"}

//aFilDest := {"01010","02021","02023","02024","02048","02049","02052","02053","02054","02056","02060","02061","02068","02070","02071","02072","06060","10001","10004","10005","10006","10007","10008","10009","12001","12002","13001","14140","14141","14143","14150","14151","14152","14153","14154","14156","16160","16175","22220","23230","26261","26263","27270","28280","29290","31001","34001","38001","39001","39002","46001","51001","51003","51004","51005","51006","51007","51008","51009","51011","53001","54001","59001","60001","60002","62001","63001","64001","67001","67002","67003","67004","73001","76001","83001","99001","99002","B9001","C0001","D3001","D4001","D4002","D5001","D6001","D6002","D6003","D6004","E0001","E3001","E4001","E4002"}
