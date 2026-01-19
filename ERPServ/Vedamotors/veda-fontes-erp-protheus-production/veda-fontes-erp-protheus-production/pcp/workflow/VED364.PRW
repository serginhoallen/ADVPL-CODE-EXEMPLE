/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED364    บAutor  Willian Wamser    บ Data ณ  03/11/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para criar workflow de aviso de empenhos duplicados.บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

User Function VED364()
	
	Local cEmails:=""
    Local cQuery:=""
    //Local cDtOntem:=Dtoc(DaySub(date(),1))
        
	RPCSETENV("01","01") 
	
    Conout("Entrada VED364: "+cValToChar(Date())+"-"+cValToChar(Time()))
	
    cEmails:=AllTrim(SuperGetMV("VD364EMAIL",.F.,"/C/D/"))

    cProcess := "WFPROCOOAB"
	cStatus  := "WFPROCOOAB"

    cQuery+=" SELECT "
    cQuery+="   D4_OP, "
    cQuery+="   C2_QUANT, "
    cQuery+="   C2_EMISSAO, "
    cQuery+="   D4_COD, "
    cQuery+="   QTDEORI, "
    cQuery+="   CALC_ESTRUTURA, "
    cQuery+="   G1_QUANT "
    cQuery+=" FROM ( "
    cQuery+="     SELECT D4_OP, "
    cQuery+="       C2_QUANT, "
    cQuery+="       C2_EMISSAO, "
    cQuery+="       D4_COD, "
    cQuery+="       SUM(D4_QTDEORI) QTDEORI, "
    cQuery+="       MAX(ROUND(G1_QUANT * C2_QUANT, 6)) CALC_ESTRUTURA, "
    cQuery+="       G1_QUANT "
    cQuery+="     FROM "+RetSqlName("SD4")+" "
    cQuery+="       INNER JOIN "+RetSqlName("SC2")+" ON C2_FILIAL = '"+xFilial("SC2")+"' "
    cQuery+="       AND C2_NUM = SUBSTRING(D4_OP, 1, 6) "
    cQuery+="       AND C2_ITEM = SUBSTRING(D4_OP, 7, 2) "
    cQuery+="       AND C2_SEQUEN = SUBSTRING(D4_OP, 9, 3) "
    cQuery+="       AND SC2010.D_E_L_E_T_ <> '*' "
    cQuery+="       INNER JOIN "+RetSqlName("SG1")+" ON G1_FILIAL = '"+xFilial("SG1")+"' "
    cQuery+="       AND G1_COD = C2_PRODUTO "
    cQuery+="       AND G1_COMP = D4_COD "
    cQuery+="       AND G1_REVINI <= C2_REVISAO "
    cQuery+="       AND G1_REVFIM >= C2_REVISAO "
    cQuery+="       AND SG1010.D_E_L_E_T_ <> '*' "
    cQuery+="       INNER JOIN "+RetSqlName("SB1")+"  ON B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+="       AND B1_COD = D4_COD "
    cQuery+="       AND SB1010.D_E_L_E_T_ <> '*' "
    cQuery+="     WHERE D4_FILIAL = '"+xFilial("SD4")+"' "
    cQuery+="       AND D4_DATA >= '20201001' "
    cQuery+="       AND C2_DATRF = ' ' "
    cQuery+="       AND SD4010.D_E_L_E_T_ <> '*' "
    cQuery+="       AND C2_EMISSAO >= '20201001' "
    //cQuery+="       AND C2_EMISSAO = '' "
    cQuery+="     GROUP BY D4_OP, "
    cQuery+="       G1_QUANT, "
    cQuery+="       G1_PERDA, "
    cQuery+="       B1_QB, "
    cQuery+="       C2_QUANT, "
    cQuery+="       C2_BATROT, "
    cQuery+="       D4_COD, "
    cQuery+="       G1_COMP, "
    cQuery+="       C2_EMISSAO "
    cQuery+="   ) AS TB "
    cQuery+=" WHERE (CALC_ESTRUTURA / QTDEORI) = 0.5 "
			
	If Select("QRYVD364") <> 0
		QRYVD364->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYVD364"
    
	If(QRYVD364->(!Eof()))
		oProcess := TWFProcess():New("WFVD364",OemToAnsi("Empenhos duplicados"))
		oProcess:NewTask("WFVD364","\WORKFLOW\WFVD364.HTM")
		oProcess:cSubject := "Empenhos duplicados"
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML
		
		oHtml:ValByName("emissao",DTOC(Date()))
				
		oProcess:cTo := cEmails

		While (QRYVD364->(!Eof()))		

			AAdd(oHtml:ValByName("it.op"),AllTrim(QRYVD364->D4_OP))
			AAdd(oHtml:ValByName("it.qtdeop"),AllTrim(cValToChar(QRYVD364->C2_QUANT)))
			AAdd(oHtml:ValByName("it.dtemissao"),DTOC(STOD(QRYVD364->C2_EMISSAO)))
            AAdd(oHtml:ValByName("it.produto"),AllTrim(QRYVD364->D4_COD))
			AAdd(oHtml:ValByName("it.qtdeemp"),AllTrim(cValToChar(QRYVD364->QTDEORI)))
			AAdd(oHtml:ValByName("it.qtdecalc"),AllTrim(cValToChar(QRYVD364->CALC_ESTRUTURA)))
			AAdd(oHtml:ValByName("it.qtdeest"),AllTrim(cValToChar(QRYVD364->G1_QUANT)))
			
            QRYVD364->(Dbskip())
		
		EndDo	
        oProcess:Start()
	    oProcess:Finish()
    Else
        Conout("Worfkflow nใo trouxe resultados na consulta SQL.")    
	EndIf	
        
    Conout("Saida VED364: "+cValToChar(Date())+"-"+cValToChar(Time()))

	RpcClearEnv()

Return