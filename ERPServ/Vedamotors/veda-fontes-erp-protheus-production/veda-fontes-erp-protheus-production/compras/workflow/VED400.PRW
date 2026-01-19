/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED400    บAutor  Willian Wamser    บ Data ณ  18/03/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para criar workflow de aviso de provis๓rios do      บฑฑ
ฑฑบDesc.     ณ fornecedor em aberto.                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

User Function VED400(cFornecedor,cLoja,cNota)

	Local cQuery:=""
	Local cEmails:=""
	Local cFornDesc:=""

	//RPCSETENV("01","01")

	cEmails:=AllTrim(SuperGetMV("VD400EMAIL",.F.,"/C/D/"))
	cFornDesc:=AllTrim(SuperGetMV("VD400NCPVF",.F.,"/C/D/"))
	cFornDesc:=alltrim(StrTran(cFornDesc,",","','"))
	cProcess := "WFVD400"
	cStatus  := "WFVD400"

	cQuery+= " 	SELECT "
	cQuery+= " 	    SE2.E2_NUM,  "
	cQuery+= " 	    SE2.E2_PREFIXO, "
	cQuery+= " 	    SE2.E2_TIPO, "
	cQuery+= " 	    SE2.E2_NATDESC, "
	cQuery+= " 	    SE2.E2_VENCTO, "
	cQuery+= " 	    SE2.E2_VENCREA, "
	cQuery+= " 	    SE2.E2_VALOR, "
	cQuery+= " 	    SE2.E2_SALDO, "
	cQuery+= " 	    SE2.E2_FORNECE, "
	cQuery+= " 	    SE2.E2_LOJA, "
	cQuery+= " 	    SA2.A2_NOME "
	cQuery+= " 	FROM "
	cQuery+= " 	    "+RetSqlName("SE2")+" SE2 "
	cQuery+= " 	    INNER JOIN "+RetSqlName("SA2")+" SA2 ON "
	cQuery+= " 	        SA2.A2_COD = SE2.E2_FORNECE AND SA2.A2_LOJA = SE2.E2_LOJA AND SA2.D_E_L_E_T_<>'*' AND SA2.A2_FILIAL='"+xFilial("SA2")+"' "
	cQuery+= " 	WHERE "
	cQuery+= " 	    SE2.D_E_L_E_T_ <>'*'  "
	cQuery+= " 	    AND SE2.E2_FILIAL='"+xFilial("SE2")+"' "
	//cQuery+= " 	    AND SE2.E2_EMISSAO > = '20210301'  "
	cQuery+= " 	    AND SE2.E2_TIPO ='PR' "
	cQuery+= " 	    AND SE2.E2_FORNECE = '"+cFornecedor+"'  "
	If(cFornDesc<>'')
	cQuery+= " 	    AND SE2.E2_FORNECE NOT IN ('"+cFornDesc+"')  "
	EndIf
	//cQuery+= " 	    AND SE2.E2_LOJA = '"+cLoja+"' "
	cQuery+= " 	ORDER BY SE2.E2_VALOR "

	If Select("QYSF2VD400") <> 0
		QYSF2VD400->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QYSF2VD400"

	If(QYSF2VD400->(!Eof()))
		oProcess := TWFProcess():New("WFVD400",OemToAnsi("Provisorios do fornecedor"))
		oProcess:NewTask("WFVD400","\WORKFLOW\WFVD400.HTM")
		oProcess:cSubject := "Provisorios do fornecedor "+QYSF2VD400->E2_FORNECE+" - "+QYSF2VD400->A2_NOME 
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML

		oHtml:ValByName("emissao",DTOC(Date()))
        oHtml:ValByName("fornecedor",QYSF2VD400->E2_FORNECE+" - "+QYSF2VD400->A2_NOME)
        //oHtml:ValByName("loja",cLoja)
        oHtml:ValByName("notaforn",cNota)

		oProcess:cTo := cEmails

		While (QYSF2VD400->(!Eof()))
			
			AAdd(oHtml:ValByName("it.loja"),AllTrim(QYSF2VD400->E2_LOJA))
			AAdd(oHtml:ValByName("it.nome"),AllTrim(QYSF2VD400->A2_NOME))
			AAdd(oHtml:ValByName("it.documento"),AllTrim(QYSF2VD400->E2_NUM))
			AAdd(oHtml:ValByName("it.tipo"),AllTrim(QYSF2VD400->E2_TIPO))
			AAdd(oHtml:ValByName("it.natureza"),AllTrim(QYSF2VD400->E2_NATDESC))
			AAdd(oHtml:ValByName("it.vencimento"),DTOC(STOD(QYSF2VD400->E2_VENCTO)))
			AAdd(oHtml:ValByName("it.vencreal"),DTOC(STOD(QYSF2VD400->E2_VENCREA)))
			AAdd(oHtml:ValByName("it.valor"),TRANSFORM(QYSF2VD400->E2_VALOR, "@E 999,999,999.99"))
			AAdd(oHtml:ValByName("it.saldo"),TRANSFORM(QYSF2VD400->E2_SALDO, "@E 999,999,999.99"))
            
			QYSF2VD400->(Dbskip())

		EndDo

		oProcess:Start()
		oProcess:Finish()

	EndIf

	//RpcClearEnv()

Return
