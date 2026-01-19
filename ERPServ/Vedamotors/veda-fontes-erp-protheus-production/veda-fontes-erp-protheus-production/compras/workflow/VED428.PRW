#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED428    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo cria workflow de aviso de garantia inconsistente    บฑฑ
ฑฑบDesc.     ณ de aviso aos responsaveis.                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED428()
	
    Local cUsuSemNot:=AllTrim(SuperGetMV("VD427USMNT",.F.,"/C/D/"))
    Local cUsuErrImp:=AllTrim(SuperGetMV("VD427UERIP",.F.,"/C/D/"))
    Local cUsuSDSGR:=AllTrim(SuperGetMV("VD427SDSGR",.F.,"/C/D/"))
    Local cUsuUSMFC:=AllTrim(SuperGetMV("VD427USMFC",.F.,"/C/D/"))
    Local cUsuUSMPC:=AllTrim(SuperGetMV("VD427USMPC",.F.,"/C/D/"))
    Local lUsuIgual:=U_VD427VPM()
    
    If(lUsuIgual)
        fWfGeral(Lower(AllTrim(UsrRetName(cUsuSemNot))),AllTrim(UsrRetMail(cUsuSemNot)))
    Else

        fWfSemNota(Lower(AllTrim(UsrRetName(cUsuSemNot))),AllTrim(UsrRetMail(cUsuSemNot)))
        fWfErroImp(Lower(AllTrim(UsrRetName(cUsuErrImp))),AllTrim(UsrRetMail(cUsuErrImp)))
        fWfSemFich(Lower(AllTrim(UsrRetName(cUsuUSMFC))),AllTrim(UsrRetMail(cUsuUSMFC)))
        fWfSmDsGrt(Lower(AllTrim(UsrRetName(cUsuSDSGR))),AllTrim(UsrRetMail(cUsuSDSGR)))
        fWfSemPeca(Lower(AllTrim(UsrRetName(cUsuUSMPC))),AllTrim(UsrRetMail(cUsuUSMPC)))
    EndIf

Return

/*
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED429    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo workflow de garantias com problema nใo resolvidas   บฑฑ
ฑฑบDesc.     ณ com erro de impostos ou sem nota.                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fWfGeral(cUsuario,cEmails)

	Local cQuery:=""
    
	RPCSETENV("01","01")
                
    cQuery+= " SELECT "
    cQuery+= "     Z43_CODIGO, "
    cQuery+= "     Z43_CLIENT, "
    cQuery+= "     Z43_LOJA, "
    cQuery+= "     Z43_NCLIEN, "
    cQuery+= "     Z43_DTCHEG, "
    cQuery+= "     Z43_DTCADA, "
    cQuery+= "     Z43_HRCADA, "
    cQuery+= "     Z43_ERRIMP, "
    cQuery+= "     Z43_SEMNOT, "
    cQuery+= "     Z43_SEMFIC, "
    cQuery+= "     Z43_SMDSGR, "
    cQuery+= "     Z43_SEMPEC, "
    cQuery+= "     Z43_DOC,  "
    cQuery+= "     SA1.A1_TEL  "
    cQuery+= " FROM "
    cQuery+= "     "+RetSqlName("Z43")

	cQuery+= "          INNER JOIN "+RetSqlName("SA1")+" SA1 ON "
	cQuery+= "              Z43.Z43_CLIENT=SA1.A1_COD AND SA1.A1_FILIAL='"+xFilial("SA1")+"' AND SA1.D_E_L_E_T_<>'*' "

    cQuery+= " WHERE "
    cQuery+= "     D_E_L_E_T_<>'*' "
    cQuery+= "     AND "
    cQuery+= "     Z43_FILIAL='"+xFilial("Z43")+"' "
    cQuery+= "     AND "
    cQuery+= "     Z43_RESOLV='N' "
    
	If Select("QRYVED429") <> 0
		QRYVED429->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYVED429"

	If (QRYVED429->(!Eof()))

		oProcess := TWFProcess():New("WFVD428",OemToAnsi("Garantias com incosistencia nao resolvida ("+DTOC(Date())+")"))
		oProcess:NewTask("WFVD428","\WORKFLOW\WFVD428.HTM")
		oProcess:cSubject := "Garantias com incosistencia nao resolvida ("+DTOC(Date())+")"
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML

		oHtml:ValByName("emissao",DTOC(Date()))
        oHtml:ValByName("mensagem","Segue abaixo a lista de garantias nใo resolvidas at้ hoje("+DTOC(Date())+")." )
        oHtml:ValByName("usuario",cUsuario)
		
        oProcess:cTo := cEmails

		While (QRYVED429->(!Eof()))
            			
            AAdd((oHtml:ValByName("it.codigo")), QRYVED429->Z43_CODIGO)
			AAdd((oHtml:ValByName("it.cliente")), (QRYVED429->Z43_CLIENT))
            AAdd((oHtml:ValByName("it.loja")), (QRYVED429->Z43_LOJA))
            AAdd((oHtml:ValByName("it.ncliente")), (QRYVED429->Z43_NCLIEN))
            AAdd((oHtml:ValByName("it.telefone")), (QRYVED429->A1_TEL))
            AAdd((oHtml:ValByName("it.dtcheg")), DTOC(STOD(QRYVED429->Z43_DTCHEG)))
            AAdd((oHtml:ValByName("it.dtcada")),  DTOC(STOD(QRYVED429->Z43_DTCADA))+" | "+QRYVED429->Z43_HRCADA)
            AAdd((oHtml:ValByName("it.erroimp")), (Iif(QRYVED429->Z43_ERRIMP=='S',"Sim","Nใo") ))
            AAdd((oHtml:ValByName("it.semnota")), (Iif(QRYVED429->Z43_SEMNOT=='S',"Sim","Nใo")))

            AAdd((oHtml:ValByName("it.semfic")), (Iif(QRYVED429->Z43_SEMFIC=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.smdsgr")), (Iif(QRYVED429->Z43_SMDSGR=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.sempec")), (Iif(QRYVED429->Z43_SEMPEC=='S',"Sim","Nใo")))

            AAdd((oHtml:ValByName("it.numdoc")), (QRYVED429->Z43_DOC))
            AAdd((oHtml:ValByName("it.qtdedias")), cValToChar(U_fDiaUtil(STOD(QRYVED429->Z43_DTCHEG), Date())))
			            
			QRYVED429->(DBSkip())
		EndDo

		oProcess:Start()
		oProcess:Finish()

	EndIf
	RpcClearEnv()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED429    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo workflow de garantias com problema nใo resolvidas   บฑฑ
ฑฑบDesc.     ณ com erro de impostos.                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fWfErroImp(cUsuario,cEmails)

	Local cQuery:=""
    
	RPCSETENV("01","01")
                
    cQuery+= " SELECT "
    cQuery+= "     Z43_CODIGO, "
    cQuery+= "     Z43_CLIENT, "
    cQuery+= "     Z43_LOJA, "
    cQuery+= "     Z43_NCLIEN, "
    cQuery+= "     Z43_DTCHEG, "
    cQuery+= "     Z43_DTCADA, "
    cQuery+= "     Z43_HRCADA, "
    cQuery+= "     Z43_ERRIMP, "
    cQuery+= "     Z43_SEMNOT, "
    cQuery+= "     Z43_SEMFIC, "
    cQuery+= "     Z43_SMDSGR, "
    cQuery+= "     Z43_SEMPEC, "
    cQuery+= "     Z43_DOC  "
    cQuery+= " FROM "
    cQuery+= "     "+RetSqlName("Z43")
    cQuery+= " WHERE "
    cQuery+= "     D_E_L_E_T_<>'*' "
    cQuery+= "     AND "
    cQuery+= "     Z43_FILIAL='"+xFilial("Z43")+"' "
    cQuery+= "     AND "
    cQuery+= "     Z43_RESOLV='N' "
    cQuery+= "     AND "
    cQuery+= "     Z43_ERRIMP='S' "

	If Select("QRYVED429") <> 0
		QRYVED429->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYVED429"

	If (QRYVED429->(!Eof()))

		oProcess := TWFProcess():New("WFVD428",OemToAnsi("Garantias com incosistencia de imposto ("+DTOC(Date())+")"))
		oProcess:NewTask("WFVD428","\WORKFLOW\WFVD428.HTM")
		oProcess:cSubject := "Garantias com incosistencia de imposto ("+DTOC(Date())+")"
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML

		oHtml:ValByName("emissao",DTOC(Date()))
        oHtml:ValByName("mensagem","Segue abaixo a lista de garantias com erro de imposto nใo resolvidas at้ hoje("+DTOC(Date())+")." )
        oHtml:ValByName("usuario",cUsuario)
       		
        oProcess:cTo := cEmails

		While (QRYVED429->(!Eof()))
                       			
            AAdd((oHtml:ValByName("it.codigo")), QRYVED429->Z43_CODIGO)
			AAdd((oHtml:ValByName("it.cliente")), (QRYVED429->Z43_CLIENT))
            AAdd((oHtml:ValByName("it.loja")), (QRYVED429->Z43_LOJA))
            AAdd((oHtml:ValByName("it.ncliente")), (QRYVED429->Z43_NCLIEN))
            AAdd((oHtml:ValByName("it.dtcheg")), DTOC(STOD(QRYVED429->Z43_DTCHEG)))
            AAdd((oHtml:ValByName("it.dtcada")),  DTOC(STOD(QRYVED429->Z43_DTCADA))+" | "+QRYVED429->Z43_HRCADA)
            AAdd((oHtml:ValByName("it.erroimp")), (Iif(QRYVED429->Z43_ERRIMP=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.semnota")), (Iif(QRYVED429->Z43_SEMNOT=='S',"Sim","Nใo")))
            
            AAdd((oHtml:ValByName("it.semfic")), (Iif(QRYVED429->Z43_SEMFIC=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.smdsgr")), (Iif(QRYVED429->Z43_SMDSGR=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.sempec")), (Iif(QRYVED429->Z43_SEMPEC=='S',"Sim","Nใo")))
            
            AAdd((oHtml:ValByName("it.numdoc")), (QRYVED429->Z43_DOC))
            AAdd((oHtml:ValByName("it.qtdedias")), cValToChar(U_fDiaUtil(STOD(QRYVED429->Z43_DTCHEG), Date())))
			
            
			QRYVED429->(DBSkip())
		EndDo

		oProcess:Start()
		oProcess:Finish()

	EndIf
	RpcClearEnv()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED429    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo workflow de garantias com problema nใo resolvidas   บฑฑ
ฑฑบDesc.     ณ sem nota.                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fWfSemNota(cUsuario,cEmails)

	Local cQuery:=""
    
	RPCSETENV("01","01")
                
    cQuery+= " SELECT "
    cQuery+= "     Z43_CODIGO, "
    cQuery+= "     Z43_CLIENT, "
    cQuery+= "     Z43_LOJA, "
    cQuery+= "     Z43_NCLIEN, "
    cQuery+= "     Z43_DTCHEG, "
    cQuery+= "     Z43_DTCADA, "
    cQuery+= "     Z43_HRCADA, "
    cQuery+= "     Z43_ERRIMP, "
    cQuery+= "     Z43_SEMNOT, "
    cQuery+= "     Z43_SEMFIC, "
    cQuery+= "     Z43_SMDSGR, "
    cQuery+= "     Z43_SEMPEC, "
    cQuery+= "     Z43_DOC  "
    cQuery+= " FROM "
    cQuery+= "     "+RetSqlName("Z43")
    cQuery+= " WHERE "
    cQuery+= "     D_E_L_E_T_<>'*' "
    cQuery+= "     AND "
    cQuery+= "     Z43_FILIAL='"+xFilial("Z43")+"' "
    cQuery+= "     AND "
    cQuery+= "     Z43_RESOLV='N' "
    cQuery+= "     AND "
    cQuery+= "     Z43_SEMNOT='S' "

	If Select("QRYVED429") <> 0
		QRYVED429->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYVED429"

	If (QRYVED429->(!Eof()))

		oProcess := TWFProcess():New("WFVD428",OemToAnsi("Garantias com incosistencia sem nota ("+DTOC(Date())+")"))
		oProcess:NewTask("WFVD428","\WORKFLOW\WFVD428.HTM")
		oProcess:cSubject := "Garantias com incosistencia sem nota ("+DTOC(Date())+")"
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML

		oHtml:ValByName("emissao",DTOC(Date()))
        oHtml:ValByName("mensagem","Segue abaixo a lista de garantias sem notas nใo resolvidas at้ hoje("+DTOC(Date())+")." )
        oHtml:ValByName("usuario",cUsuario)
		
        oProcess:cTo := cEmails

		While (QRYVED429->(!Eof()))
                        			
            AAdd((oHtml:ValByName("it.codigo")), QRYVED429->Z43_CODIGO)
			AAdd((oHtml:ValByName("it.cliente")), (QRYVED429->Z43_CLIENT))
            AAdd((oHtml:ValByName("it.loja")), (QRYVED429->Z43_LOJA))
            AAdd((oHtml:ValByName("it.ncliente")), (QRYVED429->Z43_NCLIEN))
            AAdd((oHtml:ValByName("it.dtcheg")), DTOC(STOD(QRYVED429->Z43_DTCHEG)))
            AAdd((oHtml:ValByName("it.dtcada")),  DTOC(STOD(QRYVED429->Z43_DTCADA))+" | "+QRYVED429->Z43_HRCADA)
            AAdd((oHtml:ValByName("it.erroimp")), (Iif(QRYVED429->Z43_ERRIMP=='S',"Sim","Nใo") ))
            AAdd((oHtml:ValByName("it.semnota")), (Iif(QRYVED429->Z43_SEMNOT=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.semfic")), (Iif(QRYVED429->Z43_SEMFIC=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.smdsgr")), (Iif(QRYVED429->Z43_SMDSGR=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.sempec")), (Iif(QRYVED429->Z43_SEMPEC=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.numdoc")), (QRYVED429->Z43_DOC))
            AAdd((oHtml:ValByName("it.qtdedias")), cValToChar(U_fDiaUtil(STOD(QRYVED429->Z43_DTCHEG), Date())))
			
            
			QRYVED429->(DBSkip())
		EndDo

		oProcess:Start()
		oProcess:Finish()

	EndIf
	RpcClearEnv()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED429    บAutor  Willian Wamser    บ Data ณ  02/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo workflow de garantias com problema nใo resolvidas   บฑฑ
ฑฑบDesc.     ณ sem ficha de garantia.                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fWfSemFich(cUsuario,cEmails)

	Local cQuery:=""
    
	RPCSETENV("01","01")
                
    cQuery+= " SELECT "
    cQuery+= "     Z43_CODIGO, "
    cQuery+= "     Z43_CLIENT, "
    cQuery+= "     Z43_LOJA, "
    cQuery+= "     Z43_NCLIEN, "
    cQuery+= "     Z43_DTCHEG, "
    cQuery+= "     Z43_DTCADA, "
    cQuery+= "     Z43_HRCADA, "
    cQuery+= "     Z43_ERRIMP, "
    cQuery+= "     Z43_SEMNOT, "
    cQuery+= "     Z43_SEMFIC, "
    cQuery+= "     Z43_SMDSGR, "
    cQuery+= "     Z43_SEMPEC, "
    cQuery+= "     Z43_DOC  "
    cQuery+= " FROM "
    cQuery+= "     "+RetSqlName("Z43")
    cQuery+= " WHERE "
    cQuery+= "     D_E_L_E_T_<>'*' "
    cQuery+= "     AND "
    cQuery+= "     Z43_FILIAL='"+xFilial("Z43")+"' "
    cQuery+= "     AND "
    cQuery+= "     Z43_RESOLV='N' "
    cQuery+= "     AND "
    cQuery+= "     Z43_SEMFIC='S' "

	If Select("QRYVED429") <> 0
		QRYVED429->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYVED429"

	If (QRYVED429->(!Eof()))

		oProcess := TWFProcess():New("WFVD428",OemToAnsi("Garantias com incosistencia sem ficha ("+DTOC(Date())+")"))
		oProcess:NewTask("WFVD428","\WORKFLOW\WFVD428.HTM")
		oProcess:cSubject := "Garantias com incosistencia sem ficha ("+DTOC(Date())+")"
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML

		oHtml:ValByName("emissao",DTOC(Date()))
        oHtml:ValByName("mensagem","Segue abaixo a lista de garantias sem ficha nใo resolvidas at้ hoje("+DTOC(Date())+")." )
        oHtml:ValByName("usuario",cUsuario)
		
        oProcess:cTo := cEmails

		While (QRYVED429->(!Eof()))
                        			
            AAdd((oHtml:ValByName("it.codigo")), QRYVED429->Z43_CODIGO)
			AAdd((oHtml:ValByName("it.cliente")), (QRYVED429->Z43_CLIENT))
            AAdd((oHtml:ValByName("it.loja")), (QRYVED429->Z43_LOJA))
            AAdd((oHtml:ValByName("it.ncliente")), (QRYVED429->Z43_NCLIEN))
            AAdd((oHtml:ValByName("it.dtcheg")), DTOC(STOD(QRYVED429->Z43_DTCHEG)))
            AAdd((oHtml:ValByName("it.dtcada")),  DTOC(STOD(QRYVED429->Z43_DTCADA))+" | "+QRYVED429->Z43_HRCADA)
            AAdd((oHtml:ValByName("it.erroimp")), (Iif(QRYVED429->Z43_ERRIMP=='S',"Sim","Nใo") ))
            AAdd((oHtml:ValByName("it.semnota")), (Iif(QRYVED429->Z43_SEMNOT=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.semfic")), (Iif(QRYVED429->Z43_SEMFIC=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.smdsgr")), (Iif(QRYVED429->Z43_SMDSGR=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.sempec")), (Iif(QRYVED429->Z43_SEMPEC=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.numdoc")), (QRYVED429->Z43_DOC))
            AAdd((oHtml:ValByName("it.qtdedias")), cValToChar(U_fDiaUtil(STOD(QRYVED429->Z43_DTCHEG), Date())))
			
            
			QRYVED429->(DBSkip())
		EndDo

		oProcess:Start()
		oProcess:Finish()

	EndIf
	RpcClearEnv()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED429    บAutor  Willian Wamser    บ Data ณ  02/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo workflow de garantias com problema nใo resolvidas   บฑฑ
ฑฑบDesc.     ณ sem pe็a.                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fWfSmDsGrt(cUsuario,cEmails)

	Local cQuery:=""
    
	RPCSETENV("01","01")
                
    cQuery+= " SELECT "
    cQuery+= "     Z43_CODIGO, "
    cQuery+= "     Z43_CLIENT, "
    cQuery+= "     Z43_LOJA, "
    cQuery+= "     Z43_NCLIEN, "
    cQuery+= "     Z43_DTCHEG, "
    cQuery+= "     Z43_DTCADA, "
    cQuery+= "     Z43_HRCADA, "
    cQuery+= "     Z43_ERRIMP, "
    cQuery+= "     Z43_SEMNOT, "
    cQuery+= "     Z43_SEMFIC, "
    cQuery+= "     Z43_SMDSGR, "
    cQuery+= "     Z43_SEMPEC, "
    cQuery+= "     Z43_DOC  "
    cQuery+= " FROM "
    cQuery+= "     "+RetSqlName("Z43")
    cQuery+= " WHERE "
    cQuery+= "     D_E_L_E_T_<>'*' "
    cQuery+= "     AND "
    cQuery+= "     Z43_FILIAL='"+xFilial("Z43")+"' "
    cQuery+= "     AND "
    cQuery+= "     Z43_RESOLV='N' "
    cQuery+= "     AND "
    cQuery+= "     Z43_SMDSGR='S' "

	If Select("QRYVED429") <> 0
		QRYVED429->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYVED429"

	If (QRYVED429->(!Eof()))

		oProcess := TWFProcess():New("WFVD428",OemToAnsi("Garantias com incosistencia sem descricao na ficha ("+DTOC(Date())+")"))
		oProcess:NewTask("WFVD428","\WORKFLOW\WFVD428.HTM")
		oProcess:cSubject := "Garantias com incosistencia sem descricao na ficha ("+DTOC(Date())+")"
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML

		oHtml:ValByName("emissao",DTOC(Date()))
        oHtml:ValByName("mensagem","Segue abaixo a lista de garantias sem descri็ใo do problema na ficha nใo resolvidas at้ hoje("+DTOC(Date())+")." )
        oHtml:ValByName("usuario",cUsuario)
		
        oProcess:cTo := cEmails

		While (QRYVED429->(!Eof()))
                        			
            AAdd((oHtml:ValByName("it.codigo")), QRYVED429->Z43_CODIGO)
			AAdd((oHtml:ValByName("it.cliente")), (QRYVED429->Z43_CLIENT))
            AAdd((oHtml:ValByName("it.loja")), (QRYVED429->Z43_LOJA))
            AAdd((oHtml:ValByName("it.ncliente")), (QRYVED429->Z43_NCLIEN))
            AAdd((oHtml:ValByName("it.dtcheg")), DTOC(STOD(QRYVED429->Z43_DTCHEG)))
            AAdd((oHtml:ValByName("it.dtcada")),  DTOC(STOD(QRYVED429->Z43_DTCADA))+" | "+QRYVED429->Z43_HRCADA)
            AAdd((oHtml:ValByName("it.erroimp")), (Iif(QRYVED429->Z43_ERRIMP=='S',"Sim","Nใo") ))
            AAdd((oHtml:ValByName("it.semnota")), (Iif(QRYVED429->Z43_SEMNOT=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.semfic")), (Iif(QRYVED429->Z43_SEMFIC=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.smdsgr")), (Iif(QRYVED429->Z43_SMDSGR=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.sempec")), (Iif(QRYVED429->Z43_SEMPEC=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.numdoc")), (QRYVED429->Z43_DOC))
            AAdd((oHtml:ValByName("it.qtdedias")), cValToChar(U_fDiaUtil(STOD(QRYVED429->Z43_DTCHEG), Date())))
			
            
			QRYVED429->(DBSkip())
		EndDo

		oProcess:Start()
		oProcess:Finish()

	EndIf
	RpcClearEnv()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED429    บAutor  Willian Wamser    บ Data ณ  02/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo workflow de garantias com problema nใo resolvidas   บฑฑ
ฑฑบDesc.     ณ sem descri็ใo do problema na ficha de garantia.            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fWfSemPeca(cUsuario,cEmails)

	Local cQuery:=""
    
	RPCSETENV("01","01")
                
    cQuery+= " SELECT "
    cQuery+= "     Z43_CODIGO, "
    cQuery+= "     Z43_CLIENT, "
    cQuery+= "     Z43_LOJA, "
    cQuery+= "     Z43_NCLIEN, "
    cQuery+= "     Z43_DTCHEG, "
    cQuery+= "     Z43_DTCADA, "
    cQuery+= "     Z43_HRCADA, "
    cQuery+= "     Z43_ERRIMP, "
    cQuery+= "     Z43_SEMNOT, "
    cQuery+= "     Z43_SEMFIC, "
    cQuery+= "     Z43_SMDSGR, "
    cQuery+= "     Z43_SEMPEC, "
    cQuery+= "     Z43_DOC  "
    cQuery+= " FROM "
    cQuery+= "     "+RetSqlName("Z43")
    cQuery+= " WHERE "
    cQuery+= "     D_E_L_E_T_<>'*' "
    cQuery+= "     AND "
    cQuery+= "     Z43_FILIAL='"+xFilial("Z43")+"' "
    cQuery+= "     AND "
    cQuery+= "     Z43_RESOLV='N' "
    cQuery+= "     AND "
    cQuery+= "     Z43_SEMPEC='S' "

	If Select("QRYVED429") <> 0
		QRYVED429->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYVED429"

	If (QRYVED429->(!Eof()))

		oProcess := TWFProcess():New("WFVD428",OemToAnsi("Garantias com incosistencia sem peca ("+DTOC(Date())+")"))
		oProcess:NewTask("WFVD428","\WORKFLOW\WFVD428.HTM")
		oProcess:cSubject := "Garantias com incosistencia sem peca ("+DTOC(Date())+")"
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML

		oHtml:ValByName("emissao",DTOC(Date()))
        oHtml:ValByName("mensagem","Segue abaixo a lista de garantias sem pe็a nใo resolvidas at้ hoje("+DTOC(Date())+")." )
        oHtml:ValByName("usuario",cUsuario)
		
        oProcess:cTo := cEmails

		While (QRYVED429->(!Eof()))
                        			
            AAdd((oHtml:ValByName("it.codigo")), QRYVED429->Z43_CODIGO)
			AAdd((oHtml:ValByName("it.cliente")), (QRYVED429->Z43_CLIENT))
            AAdd((oHtml:ValByName("it.loja")), (QRYVED429->Z43_LOJA))
            AAdd((oHtml:ValByName("it.ncliente")), (QRYVED429->Z43_NCLIEN))
            AAdd((oHtml:ValByName("it.dtcheg")), DTOC(STOD(QRYVED429->Z43_DTCHEG)))
            AAdd((oHtml:ValByName("it.dtcada")),  DTOC(STOD(QRYVED429->Z43_DTCADA))+" | "+QRYVED429->Z43_HRCADA)
            AAdd((oHtml:ValByName("it.erroimp")), (Iif(QRYVED429->Z43_ERRIMP=='S',"Sim","Nใo") ))
            AAdd((oHtml:ValByName("it.semnota")), (Iif(QRYVED429->Z43_SEMNOT=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.semfic")), (Iif(QRYVED429->Z43_SEMFIC=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.smdsgr")), (Iif(QRYVED429->Z43_SMDSGR=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.sempec")), (Iif(QRYVED429->Z43_SEMPEC=='S',"Sim","Nใo")))
            AAdd((oHtml:ValByName("it.numdoc")), (QRYVED429->Z43_DOC))
            AAdd((oHtml:ValByName("it.qtdedias")), cValToChar(U_fDiaUtil(STOD(QRYVED429->Z43_DTCHEG), Date())))
			
            
			QRYVED429->(DBSkip())
		EndDo

		oProcess:Start()
		oProcess:Finish()

	EndIf
	RpcClearEnv()
Return
