#include "protheus.ch"
#include "topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GetHistSRK  บAutor  ณ Diego Bueno  บ Data ณ  07/12/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtem o hist๓rios das multas de transito no cadastro de    บฑฑ
ฑฑบ          ณ lan็amentos futuros (SRK)                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Concebra                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function GetHistSRK(cFilSRZ,cMatSRZ,cPdSRZ)
	Local aArea		  := GetArea()
	Local cQry		  := "" 
	Local cHistorico  := ""

	Default cFilSRZ:= ""
	Default cMatSRZ:= ""
	Default cPdSRZ := ""     

	cHistorico  := cMatSRZ+" \ " + ALLTRIM(Posicione("SRA",1,xFilial("SRA") + cMatSRZ,"RA_NOME")) + " \ VLR  " + TRIM(Posicione("SRV",1,xFilial("SRV")+cPdSRZ,"RV_DESC"))   

	cQry+=" SELECT RK_FILIAL, RK_MAT, RK_VALORPA, RK_PARCELA, RK_DTVENC, RK_DOCUMEN 
	cQry+=" FROM " + RetSQLName("SRK") + " SRK "
	cQry+=" INNER JOIN " + RetSQLName("SRZ") + " SRZ ON RZ_FILIAL = RK_FILIAL AND RZ_MAT = RK_MAT  "
	cQry+=" 	AND RZ_PD = RK_PD AND SRZ.D_E_L_E_T_ = SRK.D_E_L_E_T_ "
	cQry+=" INNER JOIN " + RetSQLName("SRA") + " SRA ON RA_FILIAL = RZ_FILIAL AND RA_MAT = RZ_MAT "
	cQry+=" 	AND SRZ.D_E_L_E_T_ = SRA.D_E_L_E_T_ "
	cQry+=" WHERE SRK.D_E_L_E_T_ <> '*' AND RK_FILIAL = '" + cFilSRZ + "' AND RK_MAT = '" + cMatSRZ + "' AND RK_PD = '" + cPdSRZ + "' "
	cQry+=" 	AND SUBSTRING(RK_DTVENC,5,2) + SUBSTRING(RK_DTVENC,1,4) >= '" + mv_par01 + "' "
	cQry+=" 	AND RK_VLRPAGO < RK_VALORTO " 

//	MemoWrite("C:\temp\GetHistSRK"+AllTrim(cMatSRZ)+".sql",cQry)

	cQry := ChangeQuery(cQry)

	if Select("TRB") > 0
		TRB->(DbCloseArea())
	endif

	TcQuery cQry New Alias "TRB"

	TcSetField("TRB","RK_DTVENC","D",8,0)
	TcSetField("TRB","RK_VALORPA","N",17,2)
	
	dbSelectArea("TRB")
	TRB->(dbGoTop())

	While !TRB->(EOF())
		cHistorico += " - Infr. " + AllTrim( TRB->RK_DOCUMEN ) + " R$ " + AllTrim(Transform(TRB->RK_VALORPA,"@E 999,999.99"))
		TRB->(DbSkip())
	End

	RestArea(aArea)
Return(cHistorico + " CFE FL")