
#Include 'Protheus.ch'
#Include "TOTVS.ch"
#include "rwmake.ch"
#include "TopConn.ch"
//-------------------------------------------------------------------
/*/{Protheus.doc} VEDWDC2
Rotina para ajuste das Normas do WMS - Picking Unitário
@author  Geison Cargnin
@since   28/10/2022
@version version
/*/
//-------------------------------------------------------------------

User Function VEDWDC2()
************************

Processa({|| fNewNormas() },"Gerando novas normas Picking Unitario...")

Return 

Static Function fNewNormas()
******************************

Local cQryDC3 := ""
Local cQryDC2 := ""
Local nCamada := 0
Local cNewNorma := ""
Local cPrxNorma := ""


cQryDC3 := "SELECT  DC3_CODPRO, "
cQryDC3+="		DC2_CODNOR , "
cQryDC3+="	    DC2_LASTRO, "
cQryDC3+="	     (CASE WHEN DC2_CAMADA = 0 THEN 1 ELSE DC2_CAMADA END) AS DC2_CAMADA , "
cQryDC3+="	    (CASE WHEN B1_CONV = 0 THEN 1 ELSE B1_CONV END) AS B1_CONV, "
cQryDC3+="		DC3.R_E_C_N_O_ AS REG "
cQryDC3+="FROM "+RetSQLName("DC3")+" DC3 "
cQryDC3+="JOIN "+RetSQLName("DC2")+" DC2 ON DC2_FILIAL = '"+xFilial("DC2")+"' AND DC2_CODNOR = DC3_CODNOR AND DC2.D_E_L_E_T_ <>'*' "
cQryDC3+="JOIN "+RetSQLName("SB1")+" SB1 ON B1_FILIAL = '"+xFilial("DC2")+"' AND B1_COD = DC3_CODPRO AND SB1.D_E_L_E_T_ <>'*' "
cQryDC3+="WHERE DC3_FILIAL = '"+xFilial("DC3")+"' AND "
cQryDC3+="DC3_TPESTR = '000004' AND "
cQryDC3+="DC3.D_E_L_E_T_ <>'*' "
cQryDC3+="ORDER BY DC3_CODPRO "

If Select("QRYDC3") <> 0
	QRYDC3->(DbCloseArea())
End 

TCQuery cQryDC3 Alias "QRYDC3" New 

Count To nTotal

ProcRegua(nTotal)

QRYDC3->(DbGoTop())

cQryMax := "SELECT MAX(DC2_CODNOR) AS ULTNOR FROM "+RetSQLName("DC2")+" DC2 "
cQryMax += "WHERE DC2_FILIAL = '"+xFilial("DC2")+"' AND "
cQryMax += "DC2.D_E_L_E_T_ <>'*' "

If Select("QryMax") <> 0
	QryMax->(DbCloseArea())
End 

TCQuery cQryMax Alias "QryMax" New 

cPrxNorma := QryMax->ULTNOR

While QRYDC3->(!Eof())

	nCamada := Round((QRYDC3->DC2_LASTRO/QRYDC3->B1_CONV),2)
	IncProc()

	cQryDC2 := "SELECT DC2_CODNOR, DC2_DESNOR FROM "+RetSQLName("DC2")+" DC2 "
	cQryDC2 += "WHERE DC2_FILIAL = '"+xFilial("DC2")+"' AND "
	cQryDC2 += "DC2_CAMADA = '"+cValToChar(nCamada)+"' AND  "
	cQryDC2 += "DC2_LASTRO = '1' AND  "
	cQryDC2 += "DC2.D_E_L_E_T_ <>'*' "

	If Select("QRYDC2") <> 0
		QRYDC2->(DbCloseArea())
	End 

	TCQuery cQryDC2 Alias "QRYDC2" New 

	If QRYDC2->(!Eof())
		cNewNorma := QRYDC2->DC2_CODNOR
		DC3->(DBGoTo(QRYDC3->REG))

		RecLock("DC3",.F.)
		DC3->DC3_CODNOR := cNewNorma
		DC3->DC3_PERREP := 100
		DC3->DC3_TIPREP := "2"
		DC3->DC3_TIPSEP := "3"
		DC3->DC3_QTDUNI := 1
		DC3->(MsUnlock())
	Else 
		cPrxNorma := Soma1(cPrxNorma,6)

		RecLock("DC2",.T.)
		DC2->DC2_FILIAL := xFilial("DC2")
		DC2->DC2_CODNOR := cPrxNorma
		DC2->DC2_DESNOR := "NORMA 1 X "+cValToChar(nCamada)+" "
		DC2->DC2_LASTRO := 1
		DC2->DC2_CAMADA := nCamada
		DC2->DC2_CODUNI := "000001"
		DC3->(MsUnlock())

		DC3->(DBGoTo(QRYDC3->REG))

		RecLock("DC3",.F.)
		DC3->DC3_CODNOR := cPrxNorma
		DC3->DC3_PERREP := 100
		DC3->DC3_TIPREP := "2"
		DC3->DC3_TIPSEP := "3"
		DC3->DC3_QTDUNI := 1
		DC3->(MsUnlock())
	End

	QRYDC3->(DbSkip())

EndDo 

Return
