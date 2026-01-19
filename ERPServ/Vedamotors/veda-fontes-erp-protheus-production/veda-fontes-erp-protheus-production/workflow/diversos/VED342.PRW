#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED342    บAutor  Willian Wamser    บ Data ณ  03/07/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo workflow de pedidos repetidos do DW no Protheus.	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED342()
	
    Local cQuery:=""
		
    RPCSETENV("01","01") 

    cQuery+= " SELECT "
    cQuery+= "      C5_XPEDDW, "
    cQuery+= "      COUNT(C5_NUM) QTDE "
    cQuery+= " FROM "
    cQuery+= "      "+RetSqlName("SC5")+" "
    cQuery+= " WHERE "
    cQuery+= "      D_E_L_E_T_<>'*' "
    cQuery+= "      AND "
    //cQuery+= "      C5_EMISSAO between '"+DTOS(DATE())+"' and '"+DTOS(DATE())+"' "
    cQuery+= "      C5_EMISSAO = '"+DTOS(DATE())+"' "
    cQuery+= "      AND "
    cQuery+= "      (C5_XPEDDW <>'' AND C5_XPEDDW IS NOT NULL) "
    cQuery+= " GROUP BY  "
    cQuery+= "      C5_XPEDDW "
    cQuery+= " HAVING "
    cQuery+= "      COUNT(C5_NUM)>1 "
    cQuery+= " ORDER BY QTDE DESC "
			
	If Select("QRYSC5") <> 0
		QRYSC5->(dbCloseArea())
	EndIf

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSC5"

	If (QRYSC5->(!Eof()))	
            
            oProcess := TWFProcess():New("WFPEDDUPLI",OemToAnsi("AVISO - Pedidos DW duplicados na base"))
			oProcess:NewTask("WFPEDDUPLI","\WORKFLOW\WFPEDDUPLI.HTM")
			oProcess:cSubject := "AVISO - Pedidos DW duplicados na base"
			oProcess:bReturn  := ""
			oHTML := oProcess:oHTML
            
            oHtml:ValByName("emissao",DTOC(Date()))
            oHtml:ValByName("data",DTOC(Date()))

            oProcess:cTo := "cpd03@vedamotors.com.br;informatica@vedamotors.com.br"

        While (QRYSC5->(!Eof()))

		    AAdd((oHtml:ValByName("it.pedidodw")), QRYSC5->C5_XPEDDW)
		    AAdd((oHtml:ValByName("it.qtderep")), cValToChar(QRYSC5->QTDE))

            QRYSC5->(DBSkip())	
        EndDo

        oProcess:Start()
	    oProcess:Finish()
		
	EndIf
    RpcClearEnv()
Return