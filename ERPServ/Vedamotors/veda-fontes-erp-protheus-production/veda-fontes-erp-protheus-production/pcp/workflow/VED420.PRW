#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED420    บAutor  Willian Wamser    บ Data ณ  22/06/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo workflow de divergencia entre saldo fisico		  บฑฑ
ฑฑบDesc.     ณ e requisicoes empenhada.									  บฑฑ	
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED420()

	Local cQuery:=""
    Local cQuery2:=""
    Local cEmails:=""

	RPCSETENV("01","01")
    
    cEmails:=AllTrim(SuperGetMV("VD420EMAIL",.F.,"/C/D/"))
    
    cQuery2+=" SELECT D4_OP, "
    cQuery2+=" 	C2_EMISSAO, "
    cQuery2+=" 	C2_DATRF, "
    cQuery2+=" 	D4_COD, "
    cQuery2+=" 	D4_QTDEORI, "
    cQuery2+=" 	D4_QUANT "
    cQuery2+=" FROM ( "
    cQuery2+=" 		SELECT C2_DATRF, "
    cQuery2+=" 			D4_OP, "
    cQuery2+=" 			D4_COD, "
    cQuery2+=" 			D4_QTDEORI, "
    cQuery2+=" 			D4_QUANT, "
    cQuery2+=" 			C2_EMISSAO "
    cQuery2+=" 		FROM "+RetSqlName("SD4")+" D4 "
    cQuery2+=" 			INNER JOIN "+RetSqlName("SC2")+" C2 ON C2_NUM + C2_ITEM + C2_SEQUEN = D4_OP "
    cQuery2+=" 			AND D4.D_E_L_E_T_ <>'*' "
    cQuery2+=" 			AND D4_QUANT > 0 "
    cQuery2+=" 		WHERE C2.D_E_L_E_T_ <> '*' "
    cQuery2+=" 			AND C2_FILIAL = '"+xFilial("SC2")+"' "
    cQuery2+=" 			AND D4_FILIAL = '"+xFilial("SD4")+"' "
    cQuery2+=" 	) AS TAB2 "
    cQuery2+=" WHERE C2_DATRF <> ' ' "
    cQuery2+=" 	AND D4_COD BETWEEN ' ' AND 'ZZZZZZZZZZZZZZZ' "

	cQuery+= " SELECT "
	cQuery+= " 	B2_COD, "
	cQuery+= " 	B2_LOCAL, "
	cQuery+= " 	ROUND (B2_QEMP, 6) B2_QEMP, "
	cQuery+= " 	ROUND(D4_QUANT, 6) D4_QUANT, "
	cQuery+= " 	B2_SALPEDI "
	cQuery+= " FROM ( "
	cQuery+= " 		SELECT B2_COD, "
	cQuery+= " 			B2_LOCAL, "
	cQuery+= " 			B2_QEMP, "
	cQuery+= " 			B2_SALPEDI, "
	cQuery+= " 			ISNULL( "
	cQuery+= " 				( "
	cQuery+= " 					SELECT SUM(D4_QUANT) "
	cQuery+= " 					FROM "+RetSqlName("SD4")+" SD4 "
	cQuery+= " 					WHERE D4_FILIAL = B2_FILIAL "
	cQuery+= " 						AND D4_COD = B2_COD "
	cQuery+= " 						AND D4_LOCAL = B2_LOCAL "
	cQuery+= " 						AND SD4.D_E_L_E_T_ <> '*' "
	cQuery+= " 				), "
	cQuery+= " 				0 "
	cQuery+= " 			) D4_QUANT "
	cQuery+= " 		FROM "+RetSqlName("SB2")+" SB2 "
	cQuery+= " 		WHERE B2_FILIAL = '"+xFilial("SB2")+"' "
	cQuery+= " 			AND SB2.D_E_L_E_T_ <> '*' "
	cQuery+= " 			AND B2_COD NOT LIKE 'MOD%' "
	cQuery+= " 	) AS TAB "
	cQuery+= " WHERE ROUND (B2_QEMP, 6) <> ROUND(D4_QUANT, 6) "

	If Select("QRYVED420") <> 0
		QRYVED420->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYVED420"

	If (QRYVED420->(!Eof()))

		oProcess := TWFProcess():New("WFVD420",OemToAnsi("AVISO - Divergencia entre saldo fisico e requisicoes empenhada"))
		oProcess:NewTask("WFVD420","\WORKFLOW\WFVD420.HTM")
		oProcess:cSubject := "AVISO - Divergencia entre saldo fisico e requisicoes empenhada"
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML

		oHtml:ValByName("emissao",DTOC(Date()))

		//oProcess:cTo := "cpd03@vedamotors.com.br;informatica@vedamotors.com.br"
        oProcess:cTo := cEmails //"cpd03@vedamotors.com.br"

		While (QRYVED420->(!Eof()))

			AAdd((oHtml:ValByName("it.codigo")), QRYVED420->B2_COD)
			AAdd((oHtml:ValByName("it.local")), (QRYVED420->B2_LOCAL))
			AAdd((oHtml:ValByName("it.qemp")), TRANSFORM(QRYVED420->B2_QEMP, "@E 999,999,999.999999"))
			AAdd((oHtml:ValByName("it.quant")), TRANSFORM(QRYVED420->D4_QUANT, "@E 999,999,999.999999"))
			AAdd((oHtml:ValByName("it.sldped")), TRANSFORM(QRYVED420->B2_SALPEDI, "@E 999,999,999.999999"))
            
			QRYVED420->(DBSkip())
		EndDo

        cQuery2 := ChangeQuery(cQuery2)
	    TCQUERY cQuery2 NEW ALIAS "QRYVED4202"

        While (QRYVED4202->(!Eof()))
            
			AAdd((oHtml:ValByName("it2.op")), QRYVED4202->D4_OP)
			AAdd((oHtml:ValByName("it2.emissao")), DTOC(STOD(QRYVED4202->C2_EMISSAO)))
            AAdd((oHtml:ValByName("it2.datrf")), DTOC(STOD(QRYVED4202->C2_DATRF)))
            AAdd((oHtml:ValByName("it2.codigo")), (QRYVED4202->D4_COD))
			AAdd((oHtml:ValByName("it2.qtdeori")), TRANSFORM(QRYVED4202->D4_QTDEORI, "@E 999,999,999.999999"))
			AAdd((oHtml:ValByName("it2.quant")), TRANSFORM(QRYVED4202->D4_QUANT, "@E 999,999,999.999999"))
			            
			QRYVED4202->(DBSkip())
		EndDo

		oProcess:Start()
		oProcess:Finish()

	EndIf
	RpcClearEnv()
Return
