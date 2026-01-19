/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED352    บAutor  Willian Wamser    บ Data ณ  20/08/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para criar workflow de aviso boletos para gerar     บฑฑ
ฑฑบDesc.     ณ de pagamentos a vista 7 dias.                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

User Function VED352()
	
	Local cEmails:=""
    Local cCondPag:=""
    Local cCliente:=""
    Local cQuery:=""
    Local cDtOntem:=Dtoc(DaySub(date(),1))
        
	RPCSETENV("01","01") 
	
	cEmails:=AllTrim(SuperGetMV("VD352EMAIL",.F.,"/C/D/"))
    
    cCondPag:=AllTrim(SuperGetMV("VD352CONPG",.F.,"/C/D/"))
    cCondPag:=StrTran(cCondPag,",","','")
    
    cCliente:=AllTrim(SuperGetMV("VD352CLIEN",.F.,"/C/D/"))
    cCliente:=StrTran(cCliente,",","','")

    cProcess := "WFVD352"
	cStatus  := "WFVD352"
	
    cQuery+= " 	SELECT "
    cQuery+= " 	    F2_EMISSAO, "
    cQuery+= " 	    F2_DOC, "
    cQuery+= " 	    E1_PARCELA, "
    cQuery+= " 	    F2_CLIENTE, "
    cQuery+= " 	    F2_LOJA, "
    cQuery+= " 	    A1_NOME, "
    cQuery+= " 	    F2_COND, "
    cQuery+= " 	    E4_DESCRI, "
    cQuery+= " 	    F2_VALFAT, "
    cQuery+= " 	    E1_VENCREA, "
    cQuery+= " 	    E1_VENCTO, "
    cQuery+= " 	    A1_EST,  "
    cQuery+= " 	    CASE  "
    cQuery+= " 	        WHEN E1_VENCREA < GETDATE() THEN 'VENCIDO' "
    cQuery+= " 	    ELSE "
    cQuery+= " 	        'NORMAL' "
    cQuery+= " 	    END AS STATUS_TIT, "
    cQuery+= " 	    F2.F2_VEND1, "
    cQuery+= " 	    SA3.A3_NOME "
    cQuery+= " 	FROM  "
    cQuery+= " 	    "+RetSqlName("SF2")+" F2  "
    cQuery+= " 	        INNER JOIN "+RetSqlName("SA1")+" A1 ON  "
    cQuery+= " 	            A1_COD = F2_CLIENT  AND F2_LOJA = A1_LOJA "
    cQuery+= " 	        INNER JOIN "+RetSqlName("SE4")+" E4 ON "
    cQuery+= " 	            E4_CODIGO = F2_COND  "
    cQuery+= " 	        INNER JOIN "+RetSqlName("SE1")+" E1 ON "
    cQuery+= " 	            E1_NUM = F2_DOC   "
    cQuery+= " 	        LEFT JOIN "+RetSqlName("SA3")+" SA3 ON "
    cQuery+= " 	            SA3.A3_COD=F2.F2_VEND1 "
    cQuery+= " 	WHERE  "
     
    cQuery+= " 	    A1.D_E_L_E_T_ <> '*' "
    cQuery+= " 	    AND F2.D_E_L_E_T_ <> '*'  "
    cQuery+= " 	    AND E4.D_E_L_E_T_ <> '*'  "
    cQuery+= " 	    AND E1.D_E_L_E_T_ <> '*' "

    If((cCondPag<>"" .and. !Empty(cCondPag)) .and. (cCliente<>"" .and. !Empty(cCliente)))

        cQuery+= " 	AND (F2_COND IN ('"+cCondPag+"') OR F2_CLIENTE IN ('"+cCliente+"')) "
    
    ElseIf ((cCondPag <> "".and. !Empty(cCondPag)) .and. (cCliente=="" .or. Empty(cCliente)))
    
        cQuery+= " 	AND F2_COND IN ('"+cCondPag+"')"
    
    EndIf

    cQuery+= " 	    AND F2_FILIAL = '"+xFilial("SF2")+"'  "
    cQuery+= " 	    AND A1_FILIAL = '"+xFilial("SA1")+"' "
    cQuery+= " 	    AND E1_FILIAL ='"+xFilial("SE1")+"' "
    cQuery+= " 	    AND E4_FILIAL ='"+xFilial("SE4")+"'  "
    cQuery+= " 	    AND SA3.A3_FILIAL ='"+xFilial("SA3")+"'  "
    /*cQuery+= " 	    AND E1_SALDO > 0 "
    cQuery+= " 	    AND E1_BAIXA = ' ' "*/
    cQuery+= "      AND ((E1_SALDO > 0 AND E1_BAIXA = ' ')OR(E1_SALDO > 0 AND E1_BAIXA <> ' ')) "
    //cQuery+= " 	    AND (CAST(F2_EMISSAO AS DATE) BETWEEN CAST('20200101' AS DATE) AND CAST('20201009' AS DATE)) "
    cQuery+= " 	    AND (CAST(F2_EMISSAO AS DATE) BETWEEN CONVERT(VARCHAR(8), GETDATE()-1 , 112) AND CONVERT(VARCHAR(8), GETDATE()-1 , 112)) "
    cQuery+= " 	ORDER BY "
    cQuery+= " 	    F2_EMISSAO "
			
	If Select("QYSF2VD352") <> 0
		QYSF2VD352->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QYSF2VD352"
    
	If(QYSF2VD352->(!Eof()))
		oProcess := TWFProcess():New("WFVD352",OemToAnsi("Boletos para gerar ref. "+cDtOntem))
		oProcess:NewTask("WFVD352","\WORKFLOW\WFVD352.HTM")
		oProcess:cSubject := "Boletos para gerar ref. "+cDtOntem
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML
		
		oHtml:ValByName("emissao",DTOC(Date()))
		oHtml:ValByName("dtant",cDtOntem)
		
		oProcess:cTo := cEmails

		While (QYSF2VD352->(!Eof()))		

			AAdd(oHtml:ValByName("it.nota"),AllTrim(QYSF2VD352->F2_DOC))
			AAdd(oHtml:ValByName("it.cliente"),AllTrim(QYSF2VD352->F2_CLIENTE+' - '+QYSF2VD352->A1_NOME))
			AAdd(oHtml:ValByName("it.ljcliente"),AllTrim(QYSF2VD352->F2_LOJA))
			AAdd(oHtml:ValByName("it.cdpag"),AllTrim(QYSF2VD352->F2_COND+' - '+QYSF2VD352->E4_DESCRI))
			AAdd(oHtml:ValByName("it.vlfaturado"),TRANSFORM(QYSF2VD352->F2_VALFAT, "@E 999,999,999.99"))
			AAdd(oHtml:ValByName("it.dtemissao"),DTOC(STOD(QYSF2VD352->F2_EMISSAO)))
            AAdd(oHtml:ValByName("it.dtvenc"),DTOC(STOD(QYSF2VD352->E1_VENCTO)))
            AAdd(oHtml:ValByName("it.uf"),AllTrim(QYSF2VD352->A1_EST))
            AAdd(oHtml:ValByName("it.status"),AllTrim(QYSF2VD352->STATUS_TIT))
            If(!Empty(QYSF2VD352->F2_VEND1).and. QYSF2VD352->F2_VEND1<>"")
                AAdd(oHtml:ValByName("it.vendedor"),AllTrim(QYSF2VD352->F2_VEND1+' - '+QYSF2VD352->A3_NOME))
            Else
                AAdd(oHtml:ValByName("it.vendedor"),"")
            EndIf
            AAdd(oHtml:ValByName("it.parcela"),AllTrim(QYSF2VD352->E1_PARCELA))
            			
            QYSF2VD352->(Dbskip())
		
		EndDo	
    Else
		oProcess := TWFProcess():New("WFVD352",OemToAnsi("Boletos para gerar ref. "+cDtOntem))
		oProcess:NewTask("WFVD352","\WORKFLOW\WFVD352SRG.HTM")
		oProcess:cSubject :=  "Boletos para gerar ref. "+cDtOntem
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML
		
		oHtml:ValByName("emissao",DTOC(Date()))
		oHtml:ValByName("dtant",cDtOntem)
		
		oProcess:cTo := cEmails
	EndIf
    
    oProcess:Start()
    oProcess:Finish()
    
	RpcClearEnv()

Return
