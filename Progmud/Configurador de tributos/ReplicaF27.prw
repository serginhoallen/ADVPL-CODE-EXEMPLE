#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#Include "FWEditPanel.CH"
user function repcadF27()

	Local cFilOrig := "02041"
	Local cQuery   := ""
	Local cAliasNew:= GetNextAlias()
	//Local aFilDest := {"02021","02023","02024","02048","02049","02052","02053","02054","02056","02060"}
	Local aFilDest := {"02021"}//,"02023","02024","02048","02049","02052","02053","02054","02056","02060"}
	Local nX       := 0
	Local nRec     := 0


	For nX := 1 to Len(aFilDest)

		DbSelectArea("F27")
		cAliasNew:= GetNextAlias()

		cQuery := " SELECT * "
		cQuery += " FROM F27000 F27 "
		cQuery += " WHERE F27.D_E_L_E_T_<> '*' "
		cQuery += " AND  F27.F27_FILIAL = '"+cFilOrig+"' "
		cQuery += " AND  F27.F27_CODIGO = 'TB0001' "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query

		(cAliasnew)->(dbgotop())

		while (cAliasnew)->(!eof())

			nRec      :=  (cAliasnew)->(Recno())
			cF27FIL   :=  aFilDest[nX]
			cF27Cod   :=  (cAliasnew)->F27_CODIGO
			cF27Desc  :=  (cAliasnew)->F27_DESC
			cF27Val   :=  (cAliasnew)->F27_VALORI
			cF27DSC   :=  (cAliasnew)->F27_DESCON
			cF27FRT   :=  (cAliasnew)->F27_FRETE
			cF27SEG   :=  (cAliasnew)->F27_SEGURO
			cF27DES   :=  (cAliasnew)->F27_DESPE
			cF27ICMD  :=  (cAliasnew)->F27_ICMDES
			cF27ICMR  :=  (cAliasnew)->F27_ICMRET
			nF27RBAS  :=  (cAliasnew)->F27_REDBAS
			cF27TPRE  :=  (cAliasnew)->F27_TPRED
			cF27UM    :=  (cAliasnew)->F27_UM
			//cF27UMDS  :=  (cAliasnew)->F27_UMDESC
			cF27ALT   :=  "2"
			cF27ID    := FWUUID("F27")
			cF27CHVD5 := GetChvMd5()

			if !Empty(cF27ID) .AND. !Empty(cF27CHVD5)
				DbSelectArea("F27")
				DBSetOrder(1)
				if !dbseek(avkey(cF27FIL,"F27_FILIAL")+avkey(cF27Cod,"F27_CODIGO")+avkey(cF27ALT,"F27_ALTERA"))
					Reclock("F27",.T.)
					F27->F27_FILIAL := cF27FIL
					F27->F27_CODIGO := cF27Cod
					F27->F27_DESC   := cF27Desc
					F27->F27_VALORI := cF27Val
					F27->F27_DESCON := cF27DSC
					F27->F27_FRETE  := cF27FRT
					F27->F27_SEGURO := cF27SEG
					F27->F27_DESPE  := cF27DES
					F27->F27_ICMDES := cF27ICMD
					F27->F27_ICMRET := cF27ICMR
					F27->F27_REDBAS := nF27RBAS
					F27->F27_TPRED  := cF27TPRE
					F27->F27_UM     := cF27UM
					//F27->F27_UMDESC := cF27UMDS
					F27->F27_ALTERA := cF27ALT
					F27->F27_ID     := cF27ID
					F27->F27_CHVMD5 := cF27CHVD5
					MsUnlock()
				EndIf
				("F27")->(DbCloseArea())
			EndIf

			(cAliasnew)->(DbGoTo(nRec)) // Volta pro registro da origem
			(cAliasnew)->(DbSkip())     // Pula pro proximo

		Enddo
		(cAliasnew)->(DbCloseArea())
	next

	FWAlertSuccess("Processo finalizado!", "F27 Sucesso!")

	//if FWAlertYesNo("Chamar o proximo fontes?", "Seguir?")
	//	u_replaF28()
	//endif

return
static function GetChvMd5()

	local oModel := FWLoadModel('FISA161')
	local cChave := ''
	local cPrefixo := 'CONFITRIB-'
	local cChvMd5 := ''
	local lIsClassification := FWIsInCallStack('IntegraRegras')

	DbSelectArea("F27")

	oModel:Activate()

	if ( lIsClassification )
		cPrefixo := 'CLASSTRIB-'
	endif

	cChave := xFisSYard(oModel:GetValue('FORMULBAS', 'CIN_FORMUL'))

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
