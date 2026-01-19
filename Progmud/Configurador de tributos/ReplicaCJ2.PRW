#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#Include "FWEditPanel.CH"

User Function replcCJ2()

	Local cFilOrig := "02041"
	Local cQuery   := ""
	Local cAliasNew:= GetNextAlias()
	Local aFilDest := {"02021"}
	//Local aFilDest := {"02021","02023","02024","02048","02049","02052","02053","02054","02056","02060"}

	Local nX       := 0
	Local nRec     := 0

	For nX := 1 to Len(aFilDest)

		DbSelectArea("CJ2")
		cAliasNew:= GetNextAlias()

		cQuery := " SELECT *"
		cQuery += " FROM CJ2000 TAB "
		cQuery += " WHERE TAB.D_E_L_E_T_<> '*' "
		cQuery += " AND  TAB.CJ2_FILIAL = '"+cFilOrig+"'"
		cQuery += " AND  TAB.CJ2_CODIGO = '000006' "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query

		(cAliasnew)->(dbgotop())

		While (cAliasnew)->(!eof())

			nRec := (cAliasnew)->(Recno())

			cCJ2FIL   := aFilDest[nX]
			cCJ2COD   := (cAliasnew)->CJ2_CODIGO
			cCJ2ID    := FWUUID("CJ2")
			cCJ2DES   := (cAliasnew)->CJ2_DESCR
			cCJ2INI   := (cAliasnew)->CJ2_INCIDE
			cCJ2STO   := (cAliasnew)->CJ2_STOTNF
			cCJ2PER   := (cAliasnew)->CJ2_PERDIF
			cCJ2CSTC  := (cAliasnew)->CJ2_CSTCAB
			cCJ2CST   := (cAliasnew)->CJ2_CST
			cCJ2DTAL  := DATE()
			cCJ2HRALT := (cAliasnew)->CJ2_HRALT
			cCJ2ALT   := (cAliasnew)->CJ2_ALTERA
			cCJ2IRED  := (cAliasnew)->CJ2_IREDBS
			cCJ2CSDV  := (cAliasnew)->CJ2_CSTDEV
			cCJ2MD5   := GetChvMd5()
			cCJ2CSTT  := (cAliasnew)->CJ2_CSTCCT
			cCJ2CCT   := (cAliasnew)->CJ2_CCT
			cCJ2CCTV  := DATE()

			if !Empty(cCJ2COD) .AND. !Empty(cCJ2FIL)
				DbSelectArea("CJ2")
				DBSetOrder(1)
				if !dbseek(avkey(cCJ2FIL,"CJ2_FILIAL")+avkey(cCJ2COD,"CJ2_CODIGO")+avkey(cCJ2ALT,"CJ2_ALTERA"))
					Reclock("CJ2",.T.)
					CJ2->CJ2_FILIAL := cCJ2FIL
					CJ2->CJ2_CODIGO := cCJ2COD
					CJ2->CJ2_ID     := cCJ2ID
					CJ2->CJ2_DESCR  := cCJ2DES
					CJ2->CJ2_INCIDE := cCJ2INI
					CJ2->CJ2_STOTNF := cCJ2STO
					CJ2->CJ2_PERDIF := cCJ2PER
					CJ2->CJ2_CSTCAB := cCJ2CSTC
					CJ2->CJ2_CST    := cCJ2CST
					CJ2->CJ2_DTALT  := cCJ2DTAL
					CJ2->CJ2_HRALT  := cCJ2HRALT
					CJ2->CJ2_ALTERA := cCJ2ALT
					CJ2->CJ2_IREDBS := cCJ2IRED
					CJ2->CJ2_CSTDEV := cCJ2CSDV
					CJ2->CJ2_CHVMD5 := cCJ2MD5
					CJ2->CJ2_CSTCCT := cCJ2CSTT
					CJ2->CJ2_CCT    := cCJ2CCT
					CJ2->CJ2_CCTVIG := cCJ2CCTV
					MsUnlock()

				EndIf
				("CJ2")->(DbCloseArea())
			EndIf

			(cAliasnew)->(DbGoTo(nRec)) // Volta pro registro da origem
			(cAliasnew)->(DbSkip())     // Pula pro proximo

		endDo

		(cAliasnew)->(DbCloseArea())

	Next

	FWAlertSuccess("Processo finalizado!", "CJ2 Sucesso!")

	//if FWAlertYesNo("Chamar o proximo fontes?", "Seguir?")
	//	u_recadF2B()
	//endif


Return

Static function GetChvMd5()

	local oModel := FWLoadModel('FISA160J')
	local cChave := ''
	local cPrefixo := 'CONFITRIB-'
	local cChvMd5 := ''
	local lIsClassification := FWIsInCallStack('IntegraRegras')

	DbSelectArea("CJ2")

	oModel:Activate()

	if ( lIsClassification )
		cPrefixo := 'CLASSTRIB-'
	endif

	cChave := oModel:GetValue('FISA160J', 'CJ2_INCIDE')
	cChave += oModel:GetValue('FISA160J', 'CJ2_STOTNF')
	cChave += CValToChar(oModel:GetValue('FISA160J', 'CJ2_PERDIF'))
	cChave += oModel:GetValue('FISA160J', 'CJ2_IREDBS')
	cChave += oModel:GetValue('FISA160J', 'CJ2_CSTCAB')
	cChave += oModel:GetValue('FISA160J', 'CJ2_CST')
	cChave += oModel:GetValue('FISA160J', 'CJ2_CSTDEV')

	if fisExtCmp('12.1.2510', .T., 'CJ2', 'CJ2_CSTCCT')
		cChave += oModel:GetValue('FISA160J', 'CJ2_CSTCCT')
		cChave += dToS(oModel:GetValue('FISA160J', 'CJ2_CCTVIG'))
	endIf

	cChvMd5 := cPrefixo + Md5(cChave)

	oModel:DeActivate()
	oModel:Destroy()


return cChvMd5






//aFilDest := { { ;
//		"14143","06060","02021","02024","02023","02029","02049","02022","02020","02042",;
//	"02041","02040","14140","14142","14141","14144","16160","02050","02051","02047",;
//	"02048","02052","02053","14147","14148","14149","22220","02054","02055","02056",;
//	"02057","01000","23230","02058","14150","02060","01010","26261","26262","26263",;
//	"02061","02062","14151","27270","28280","29290","29291","30001","60001","14152",;
//	"51001","54001","53001","55002","31001","02063","02064","51002","38001","39001",;
//	"42001","44001","45001","51003","62001","63001","64001","51004","14153","65001",;
//	"67001","51005","51006","73001","76001","77001","83001","46001","14154","51007",;
//	"98001","39002","99001","10001","02065","12001","13001","51008","02068","67002",;
//	"67003","67004","12002","14155","14156","59001","B9001","C1001","99002","10002",;
//	"10004","10005","10006","10003","D1001","D2001","99003","D3001","34001","51009",;
//	"51011","51010","C0001","02069","60002","D1002","02030","14157","14158","73002",;
//	"44002","44003","16161","D4001","D5001","13002","D6001","D7001","10007","10008",;
//	"D8001","D4002","26264","10009","E0001","E2001","02070","D6002","D6006","D6003",;
//	"D6004","E3001","E4001","E5001","02999","E4002","E6001","D4003","D4004","E7001",;
//	"E8001","E9001","F0001","F1001","16164","16165","16166","16167","16169","16171",;
//	"16173","16175","D6005","D4005","02071","02072","E0002","16177","F2001","16176",;
//	"16178","16179","16180","16181","16184","16182","16183","E7002" ;
//		}
