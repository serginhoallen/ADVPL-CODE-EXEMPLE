#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#Include "FWEditPanel.CH"
#Include "TopConn.ch"

User Function replaF28()

	Local cFilOrig := "02041"
	Local cQuery   := ""
	//Local cAliasNew:= GetNextAlias()
	Local aFilDest := {"02021"}//,"02023","02024","02048","02049","02052","02053","02054","02056","02060"}
	Local nX       := 0
	Local nRec     := 0
	Local nAtual := 0
	Local nTotal := 0


	For nX := 1 to Len(aFilDest)

		DbSelectArea("F28")
		cQuery := " SELECT * "
		cQuery += " FROM F28000 TAB "
		cQuery += " WHERE TAB.D_E_L_E_T_<> '*' "
		cQuery += " AND  TAB.F28_FILIAL = '"+cFilOrig+"'"
		cQuery += " AND  TAB.F28_CODIGO IN ( 'CBS001','IBS001' )"
		TCQuery cQuery New Alias "QRY_ORI"
		Count To nTotal
		ProcRegua(nTotal)
		Begin Transaction
			QRY_ORI->(dbgotop())
			while QRY_ORI->(!eof())
				nAtual++
				IncProc("Cadastro da F28 - Filial:" + aFilDest[nX]+" Registro: "+cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
				nRec := QRY_ORI->(Recno())

				cF28FIL   := aFilDest[nX]
				cF28Cod   := QRY_ORI->F28_CODIGO
				cF28Desc  := QRY_ORI->F28_DESC
				cF28Val   := QRY_ORI->F28_VALORI
				cF28TPA   := QRY_ORI->F28_TPALIQ
				nF28ALIQ  := QRY_ORI->F28_ALIQ
				cF28URF   := QRY_ORI->F28_URF
				//cF28DSURF := QRY_ORI->F28_DSURF
				nF28UFRP  := QRY_ORI->F28_UFRPER
				cF28ALT   := "2"
				//dF28DTALT := date()
				cF28HRALT := QRY_ORI->F28_HRALT
				cF28ID    := FWUUID("F28")
				cF28CHVD5 := GetChvMd5()

				if !Empty(cF28ID) .AND. !Empty(cF28CHVD5)
					DbSelectArea("F28")
					dbSetOrder(1)
					if !dbseek(avkey(cF28FIL,"F28_FILIAL")+avkey(cF28Cod,"F28_CODIGO")+	avkey(cF28ALT,"F28_ALTERA"))
						Reclock("F28",.T.)
						F28->F28_FILIAL :=  cF28FIL
						F28->F28_CODIGO :=  cF28Cod
						F28->F28_DESC   :=  cF28Desc
						F28->F28_VALORI :=  cF28Val
						F28->F28_TPALIQ :=  cF28TPA
						F28->F28_ALIQ   :=  nF28ALIQ
						F28->F28_URF    :=  cF28URF
						//F28->F28_DSURF   :=  cF28DSURF
						F28->F28_UFRPER :=  nF28UFRP
						F28->F28_ALTERA :=  cF28ALT
						//F28->F28_DTALT  :=  dF28DTALT
						F28->F28_HRALT  :=  cF28HRALT
						F28->F28_ID     :=  cF28ID
						F28->F28_CHVMD5 :=  cF28CHVD5
						MsUnlock()
					EndIf
					("F28")->(DbCloseArea())
				EndIf

				QRY_ORI->(DbGoTo(nRec)) // Volta pro registro da origem
				QRY_ORI->(DbSkip())     // Pula pro proximo

			endDo

			QRY_ORI->(DbCloseArea())

		End Transaction
	Next

	FWAlertSuccess("Processo finalizado!", "F28 Sucesso!")

	//if FWAlertYesNo("Chamar o proximo fontes?", "Seguir?")
	//	u_replcCJ2()
	//endif
Return

static function GetChvMd5()

	local oModel := FWLoadModel('FISA162')
	local cChave := ''
	local cPrefixo := 'CONFITRIB-'
	local cChvMd5 := ''
	local lIsClassification := FWIsInCallStack('IntegraRegras')

	DbSelectArea("F28")

	oModel:Activate()

	if ( lIsClassification )
		cPrefixo := 'CLASSTRIB-'
	endif

	cChave := oModel:GetValue('FISA162', 'F28_TPALIQ')
	cChave += xFisSYard(oModel:GetValue('FORMULALQ', 'CIN_FORMUL'))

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
