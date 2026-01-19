#include "protheus.ch"
#include "topconn.ch"
#include "rwmake.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED446    บAutor  Willian Wamser    บ Data ณ  29/10/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fonte que faz corre็ใo de registros com o mesmo Z17_IDENTI บฑฑ
ฑฑบDesc.     ณ e pega o registro mais novo e gera um novo identificador   ฐฑฑ
ฑฑบDesc.     ณ arrumando os registros filhos dele na Z17 e Z18 com o novo ฐฑฑ
ฑฑบDesc.     ณ identificador.                                             ฐฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*
OBSERVAวรO: Fonte para ser utilizado somente via VSCODE, para chamar ele 
conectar no ambiente que esta conectado a base de produ็ใo e depois clicar 
no F5 e colocar o U_VED446.
*/

User Function VED446()

	RPCSETENV("01","01")
    //Conout("Entrada VED446 Data: "+DTOC(Date())+" | Hora: "+Time())
    FWLogMsg("INFO", /*cTransactionId*/, "VED446", /*cCategory*/, /*cStep*/, /*cMsgId*/, "Entrada VED446 Data: "+DTOC(Date())+" | Hora: "+Time(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	fExecuta()
    //Conout("Saida VED446 Data: "+DTOC(Date())+" | Hora: "+Time())
    FWLogMsg("INFO", /*cTransactionId*/, "VED446", /*cCategory*/, /*cStep*/, /*cMsgId*/, "Saida VED446 Data: "+DTOC(Date())+" | Hora: "+Time(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	RpcClearEnv()

Return


Static Function fExecuta()

	Local cQuery:=""
    Local j:=1
    	
    cQuery+= " SELECT "
    cQuery+= " 	Z17_IDENTI,  "
    cQuery+= " 	COUNT(Z17_IDENTI) QUANTIDADE "
    cQuery+= " FROM "
    cQuery+= " 	Z17010 Z17 "
    cQuery+= " WHERE "
    cQuery+= "  RTRIM(LTRIM(Z17_IDENTI))<>'' AND Z17_IDENTI IS NOT NULL"
    //cQuery+= " 	D_E_L_E_T_<>'*' "
    //cQuery+= " 	AND Z17_IDENTI = '00001671' "
    cQuery+= " GROUP BY "
    cQuery+= " 	Z17_IDENTI "
    cQuery+= " HAVING "
    cQuery+= " 	COUNT(Z17_IDENTI)>1 "
    cQuery+= " ORDER BY "
    cQuery+= " 	Z17_IDENTI DESC "

	If Select("QRYZ17") <> 0
		QRYZ17->(dbCloseArea())
	EndIf

	TCQUERY cQuery NEW ALIAS "QRYZ17"

	While (QRYZ17->(!Eof()))

            fAlteraZ17(QRYZ17->Z17_IDENTI,QRYZ17->QUANTIDADE)

		QRYZ17->(DBSkip())
        j+=1
	EndDo
    //Conout(cvalToChar(j-1)+" registros alterados de identificador.")
    FWLogMsg("INFO", /*cTransactionId*/, "VED446", /*cCategory*/, /*cStep*/, /*cMsgId*/, cvalToChar(j-1)+" registros alterados de identificador.", /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
Return

/*/{Protheus.doc} Function Name
@Description 
@author 	 
@since  	 29/10/2021
/*/
Static Function fAlteraZ17(cIdenti,nQuant)
    
    Local cQuery:=""
    Local i:=1
    Local cNewIdenti:=""
    
    cQuery+= " SELECT "
    cQuery+= "  Z17_CODPRO,Z17_IDENTI,R_E_C_N_O_ RECNO "
    cQuery+= " FROM "
    cQuery+= "  Z17010 "
    cQuery+= " WHERE "
    cQuery+= "  Z17_IDENTI='"+cIdenti+"' "
    cQuery+= " ORDER BY  "
    cQuery+= " 	Z17_CODPRO DESC,R_E_C_N_O_ DESC "

    If Select("QRYZ172") <> 0
		QRYZ172->(dbCloseArea())
	EndIf

	TCQUERY cQuery NEW ALIAS "QRYZ172"

	While i<=(nQuant-1)

        cNewIdenti:=U_grIDZ17()   

        DbSelectArea('Z17')

        Z17->(DbGoTo(QRYZ172->RECNO))

        Reclock("Z17" , .F.)

        Z17->Z17_IDENTI:=cNewIdenti
        Z17->Z17_DTALTE:=Date()
        Z17->Z17_HRALTE:=Time()
        Z17->Z17_NUSUAL:="WILLIANROSA"
        Z17->(MSUnlock())  

        fAlteraZ19(cIdenti,QRYZ172->Z17_CODPRO,cNewIdenti)
        fAlteraZ18(cIdenti,QRYZ172->Z17_CODPRO,cNewIdenti)

        //Conout("Identificacao: "+cIdenti+" Projeto: "+QRYZ172->Z17_CODPRO+" > "+cNewIdenti)
        FWLogMsg("INFO", /*cTransactionId*/, "VED446", /*cCategory*/, /*cStep*/, /*cMsgId*/, "Identificacao: "+cIdenti+" Projeto: "+QRYZ172->Z17_CODPRO+" > "+cNewIdenti, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
        
        QRYZ172->(DBSkip())
		i+=1
	EndDo

Return

/*/{Protheus.doc} Function Name
@Description 
@author 	 
@since  	 29/10/2021
/*/
Static Function fAlteraZ19(cIdenti,cProjeto,cNewIdenti)

    Local cQuery:=""
            
    cQuery+= " SELECT "
    cQuery+= "  R_E_C_N_O_ RECNO "
    cQuery+= " FROM "
    cQuery+= "  Z19010 "
    cQuery+= " WHERE "
    cQuery+= "  Z19_IDEETA='"+cIdenti+"' "
    cQuery+= "  AND "
    cQuery+= "  Z19_CODPRO='"+cProjeto+"' "

    If Select("QRYZ19") <> 0
		QRYZ19->(dbCloseArea())
	EndIf

	TCQUERY cQuery NEW ALIAS "QRYZ19"

	While (QRYZ19->(!Eof()))

        DbSelectArea('Z19')

        Z19->(DbGoTo(QRYZ19->RECNO))

        Reclock("Z19" , .F.)

        Z19->Z19_IDEETA:=cNewIdenti
        Z19->Z19_DTALTE:=Date()
        Z19->Z19_HRALTE:=Time()
        Z19->Z19_NUSUAL:="WILLIANROSA"
        Z19->(MSUnlock())  

		QRYZ19->(DBSkip())
	EndDo
    
Return

/*/{Protheus.doc} Function Name
@Description 
@author 	 
@since  	 01/11/2021
/*/
Static Function fAlteraZ18(cIdenti,cProjeto,cNewIdenti)

    Local cQuery:=""
            
    cQuery+= " SELECT "
    cQuery+= "  R_E_C_N_O_ RECNO "
    cQuery+= " FROM "
    cQuery+= "  Z18010 "
    cQuery+= " WHERE "
    cQuery+= "  Z18_IDEETA='"+cIdenti+"' "
    cQuery+= "  AND "
    cQuery+= "  Z18_CODPRO='"+cProjeto+"' "

    If Select("QRYZ18") <> 0
		QRYZ18->(dbCloseArea())
	EndIf

	TCQUERY cQuery NEW ALIAS "QRYZ18"

	While (QRYZ18->(!Eof()))

        DbSelectArea('Z18')

        Z18->(DbGoTo(QRYZ18->RECNO))

        Reclock("Z18" , .F.)

        Z18->Z18_IDEETA:=cNewIdenti
        Z18->Z18_DTALTE:=Date()
        Z18->Z18_HRALTE:=Time()
        Z18->Z18_NUSUAL:="WILLIANROSA"
        Z18->(MSUnlock())  

		QRYZ18->(DBSkip())
	EndDo
    
Return
