#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#Include "FWEditPanel.CH"

User Function repF25()

	Local cFilOrig := "02041"
	Local cQuery   := ""
	Local cAliasNew:= GetNextAlias()
	//Local aFilDest := {"02021","02023","02024","02048","02049","02052","02053","02054","02056","02060"}
	Local aFilDest := {"02021"}//,"02023","02024","02048","02049","02052","02053","02054","02056","02060"}
	Local nX       := 0
	Local nRec     := 0

	For nX := 1 to Len(aFilDest)

		DbSelectArea("F25")
		cAliasNew:= GetNextAlias()

		cQuery := " SELECT * "
		cQuery += " FROM F25000 TAB "
		cQuery += " WHERE TAB.D_E_L_E_T_<> '*' "
		cQuery += " AND  TAB.F25_FILIAL = '"+cFilOrig+"'"
		cQuery += " AND  TAB.F25_CODIGO = 'TPP001'"
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query

		(cAliasnew)->(dbgotop())

		While (cAliasnew)->(!eof())

			nRec := (cAliasnew)->(Recno())

			cF25FIL   := aFilDest[nX]
			cF25COD   := (cAliasnew)->F25_CODIGO
			cF25ORIG  := (cAliasnew)->F25_ORIGEM
			cF25TIPF  := (cAliasnew)->F25_TIPOPF

			if !Empty(cF25COD) .AND. !Empty(cF25ORIG)
				DbSelectArea("F25")
				DBSetOrder(1)
				if !dbseek(avkey(cF25FIL,"F25_FILIAL")+avkey(cF25COD,"F25_CODIGO")+avkey(cF25ORIG,"F25_ORIGEM"))
					Reclock("F25",.T.)
					F25->F25_FILIAL:= cF25FIL
					F25->F25_CODIGO:= cF25COD
					F25->F25_ORIGEM:= cF25ORIG
					F25->F25_TIPOPF:= cF25TIPF
					MsUnlock()
				EndIf
				("F25")->(DbCloseArea())
			EndIf

			(cAliasnew)->(DbGoTo(nRec)) // Volta pro registro da origem
			(cAliasnew)->(DbSkip())     // Pula pro proximo

		endDo

		(cAliasnew)->(DbCloseArea())

	Next

	FWAlertSuccess("Processo finalizado!", "F25 Sucesso!")

	//if FWAlertYesNo("Chamar o proximo fontes?", "Seguir?")
	//	u_repcadF27()
	//endif
Return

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
