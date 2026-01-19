#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED440    บAutor  Willian Wamser    บ Data ณ  28/09/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo validar se o pedido tem item com FCI desatualizado, บฑฑ
ฑฑบDesc.     ณ caso tiver dispara um email para o responsavel verificar.  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED440(cDoc)

	Local cQuery:=""
	Local cEmails:=""
	
	//cDoc:="132428"
	//RPCSETENV("01","01") 

	cProcess := "WFVD440"
	cStatus  := "WFVD440"

	cEmails:=AllTrim(SuperGetMV("VD440EMAIL",.F.,"/C/D/"))

	cQuery+=" SELECT "
    cQuery+="   C6.C6_PRODUTO, "
	cQuery+="   B1.B1_DESC, "
	cQuery+="   CASE WHEN B1_ORIGEM = 0 THEN '0 - NACIONAL, EXCETO AS INDICADAS NOS CODIGOS 3, 4, 5 E 8 ' "
	cQuery+=" 	   WHEN B1_ORIGEM = 1 THEN '1 - ESTR.(IMPORTACAO DIRETA) EXCETO INDICADA NO CODIGO 6' "
	cQuery+="      WHEN B1_ORIGEM = 2 THEN '2 - ESTR.(ADQUIRIDA MERC. INTERNO)EXCETO INDICADA NO COD 7 ' "
	cQuery+="      WHEN B1_ORIGEM = 3 THEN '3 - NACIONAL-MER/BEM CONT DE IMPORT SUP 40% E INF/IGUAL 70%' "
	cQuery+="      WHEN B1_ORIGEM = 4 THEN '4 - NACIONAL, CFE. LEI 288/67; LEI8248/91 8387/91 10/176/01' "
	cQuery+="      WHEN B1_ORIGEM = 5 THEN '5 - NACIONAL, CONTEUDO DE IMPORTACAO INFERIOR OU IGUAL 40% ' "
	cQuery+=" 	   WHEN B1_ORIGEM = 6 THEN '6 - ESTR. IMPORTACAO DIRETA SEM SIMILAR NAC.- LISTA CAMEX ' "
	cQuery+=" 	   WHEN B1_ORIGEM = 7 THEN '7 - ESTR. ADQ. MERC. INTERNO SEM SIMILAR NAC.- LISTA CAMEX ' "
	cQuery+=" 	   WHEN B1_ORIGEM = 8 THEN '8 - NACIONAL, MERCADORIA OU BEM CONTEUDO  IMPORT. SUP. 70%' "
	cQuery+="   END B1_ORIGEM, "
	cQuery+="   C6.C6_NUM, "
	cQuery+="   C6.C6_ITEM, "
	cQuery+="   D2.D2_ITEM "
	cQuery+=" FROM "+retSqlName("SC6")+" C6 " 
	cQuery+=" 	INNER JOIN "+retSqlName("SB1")+" B1 ON "
	cQuery+=" 		B1.B1_COD=C6.C6_PRODUTO AND B1.B1_FILIAL='"+xFilial("SB1")+"' AND B1.D_E_L_E_T_<>'*' AND B1_ORIGEM IN ('3','5','8') AND B1_TIPO IN ('PA','ME') "
	cQuery+=" 	INNER JOIN "+retSqlName("SD2")+" D2 ON "
	cQuery+=" 		D2.D2_PEDIDO=C6.C6_NUM AND D2.D2_COD=C6.C6_PRODUTO AND D2.D2_FILIAL='"+xFilial("SD2")+"' AND D2.D_E_L_E_T_<>'*' AND D2.D2_DOC='"+cDoc+"' "
	cQuery+=" WHERE  "
    cQuery+=" 	C6.D_E_L_E_T_<>'*'  "
	cQuery+="   AND C6.C6_FILIAL ='"+xFilial("SC6")+"'  "
	cQuery+="   AND (C6.C6_FCICOD='' OR C6.C6_FCICOD IS NULL) "
	cQuery+=" ORDER BY C6_ITEM "

	If Select("QRYVED440") <> 0
		QRYVED440->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYVED440"

	If(QRYVED440->(!Eof()))
		oProcess := TWFProcess():New("WFVD440",OemToAnsi("Nota "+cDoc+" transmitida mas com itens sem FCI"))
		oProcess:NewTask("WFVD440","\WORKFLOW\WFVD440.HTM")
		oProcess:cSubject := "Nota "+cDoc+" transmitida mas com itens sem FCI"

		oProcess:cTo := cEmails
        
        oProcess:oHtml:ValByName("documento",cDoc)
		oProcess:oHtml:ValByName("emissao",DTOC(Date()))

		While (QRYVED440->(!Eof()))
            			           
			AAdd(oProcess:oHtml:ValByName("it.produto"),AllTrim(QRYVED440->C6_PRODUTO)+" - "+AllTrim(QRYVED440->B1_DESC))
			AAdd(oProcess:oHtml:ValByName("it.origem"),AllTrim(QRYVED440->B1_ORIGEM))
			AAdd(oProcess:oHtml:ValByName("it.pedido"),AllTrim(QRYVED440->C6_NUM))
			AAdd(oProcess:oHtml:ValByName("it.itemsc6"),AllTrim(QRYVED440->C6_ITEM))
			AAdd(oProcess:oHtml:ValByName("it.itemsd2"),AllTrim(QRYVED440->D2_ITEM))
						
			QRYVED440->(Dbskip())

		EndDo
		
		oProcess:Start()
		oProcess:Finish()

	EndIf

	//RpcClearEnv()

Return
