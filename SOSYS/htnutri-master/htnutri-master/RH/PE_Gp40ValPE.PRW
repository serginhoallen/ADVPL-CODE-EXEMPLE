#INCLUDE 'PROTHEUS.CH'
User Function Gp40ValPE()
Local lRet := .T.
//Alert( "Passou pelo PE Gp40ValPE" )
If SRV->RV_CODFOL == "031"
	lRet := .F.
EndIf
Return(lRet) 