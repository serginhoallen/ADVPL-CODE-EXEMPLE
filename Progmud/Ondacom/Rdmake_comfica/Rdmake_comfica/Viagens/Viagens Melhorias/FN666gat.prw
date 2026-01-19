#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWBROWSE.CH"
#include 'tbiconn.ch'
#Include "TopConn.ch"

/*
Melhorias:
Retornar opção 6-outros no tipo
Retornar participante, que é o usuário logado junto com rd0 e centro de custo
Porcentagem, retornar 100%
FLD_DTPREV tem que está com database + 5 dias

Origem do gatilho FW3_CODORI
*/

user function FN666gat(cCampo)

	Local oModel := FWLoadModel( 'FINA666' )
    /*
	Local oModelFW4	:= oModel:GetModel("FW4DETAIL")
	Local oModelFW5	:= oModel:GetModel("FW5DETAIL")
	Local oModelFW6	:= oModel:GetModel("FW6MASTER")
    */
	Local cRetCod := "" //posicione("RD0",10,xFilial("RD0")+__cUserID,"RD0_CODIGO")

/*
oModelFW4:setValue("FW4_TIPO","6")
oModelFW5:setValue("FW5_PARTIC",__cUserId)
oModelFW6:setValue("FW6_PROCEN",100)
*/

	cSql := " Select * from "+ retSqlName("RD0")
	cSql += " Where D_E_L_E_T_ != '*' "
	cSql += " and RD0_USER ='"+__cUserID+"' "

	nStatus := TCSqlExec(cSql)

	if (nStatus < 0)
		CONOUT("TCSQLError() " + TCSQLError())
	else
		If select('TMP') > 0
			TMP->(dbCloseArea())
		EndIf
		TCQuery cSql New Alias "TMP"
	endif
    
	DbSelectArea("TMP")
	if TMP->(!eof())

        do CASE
            case cCampo == "FW5_PARTIC"
                cRetCod := TMP->RD0_CODIGO
            case cCampo == "FW6_CC"
                cRetCod := TMP->RD0_CC
        endCase
		
	endIf
	
return cRetCod
