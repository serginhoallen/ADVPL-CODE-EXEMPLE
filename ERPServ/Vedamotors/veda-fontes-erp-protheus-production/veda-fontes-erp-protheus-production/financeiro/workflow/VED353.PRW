/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED353    บAutor  Willian Wamser    บ Data ณ  21/08/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para criar workflow de aviso boleto em aberto para  บฑฑ
ฑฑบDesc.     ณ o cliente dois dias ap๓s vencimento.                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

User Function VED353()
	
	Local cQuery:=""
    Local cTitulo:=""
    Local cParcela:=""
    Local aDados:={}
    Local cEmails:=""
    Local cEmailCorp:=""
        
	RPCSETENV("01","01") 
	
	cEmails:=AllTrim(SuperGetMV("VD353EMAIL",.F.,"/C/D/"))
    cEmailCorp:=AllTrim(SuperGetMV("VD353EMCPO",.F.,"/C/D/"))
    cProcess := "WFVD353"
	cStatus  := "WFVD353"
	
    cQuery+= " 	SELECT "
    cQuery+= " 	    F2_EMISSAO,"
    cQuery+= " 	    F2_DOC,"
    cQuery+= " 	    F2_VALFAT,"
    cQuery+= " 	    F2_CLIENTE,"
    cQuery+= " 	    A1_NOME,"
    cQuery+= " 	    F2_LOJA,"
    cQuery+= " 	    F2_COND,"
    cQuery+= " 	    E4_DESCRI,"
    cQuery+= " 	    E1_PARCELA,"
    cQuery+= " 	    E1_SALDO,	"
    cQuery+= " 	    E1_VENCREA,"
    cQuery+= " 	    A1_EMAIL2, "
    cQuery+= " 	    E1_NUM,"
    cQuery+= " 	    E1_VENCTO "
    cQuery+= " 	FROM  "
    cQuery+= " 	    "+RetSqlName("SF2")+" F2  "
    cQuery+= " 	        INNER JOIN "+RetSqlName("SA1")+" A1 ON  "
    cQuery+= " 	            A1_COD = F2_CLIENT  AND F2_LOJA = A1_LOJA "
    cQuery+= " 	        INNER JOIN "+RetSqlName("SE4")+" E4 ON "
    cQuery+= " 	            E4_CODIGO = F2_COND  "
    cQuery+= " 	        INNER JOIN "+RetSqlName("SE1")+" E1 ON "
    cQuery+= " 	            E1_NUM = F2_DOC   "
    cQuery+= " 	WHERE  "
    cQuery+= " 	    A1.D_E_L_E_T_ <> '*' "
    cQuery+= " 	    AND F2.D_E_L_E_T_ <> '*'  "
    cQuery+= " 	    AND E4.D_E_L_E_T_ <> '*'  "
    cQuery+= " 	    AND E1.D_E_L_E_T_ <> '*' "
    cQuery+= " 	    AND F2_FILIAL = '"+xFilial("SF2")+"'  "
    cQuery+= " 	    AND A1_FILIAL = '"+xFilial("SA1")+"' "
    cQuery+= " 	    AND E1_FILIAL ='"+xFilial("SE1")+"' "
    cQuery+= " 	    AND E4_FILIAL ='"+xFilial("SE4")+"'  "
    cQuery+= " 	    AND E1_SALDO > 0 "
    cQuery+= " 	    AND E1_BAIXA = ' ' "
    cQuery+= " 	    AND E1_SITUACA = '1' "
    
    cQuery+= " 	    AND E1_PORTADO IN ('001','341') "
        
    cQuery+= " 	    AND (CAST(E1_VENCREA AS DATE) = CAST('"+DTOS(date())+"' AS DATE)) "
   /*If(DOW(date())<>2)
        cQuery+= " 	    AND (CAST(E1_VENCREA AS DATE) = CAST('"+DTOS(DaySub(date(),2))+"' AS DATE)) "
    Else
        cQuery+= " 	    AND ((CAST(E1_VENCREA AS DATE) = CAST('"+DTOS(DaySub(date(),3))+"' AS DATE)) "
        cQuery+= " 	    OR (CAST(E1_VENCREA AS DATE) = CAST('"+DTOS(DaySub(date(),4))+"' AS DATE))) "
    EndIf*/

    /*If(DOW(date())=3)
        cQuery+= " 	    AND ((CAST(E1_VENCREA AS DATE) = CAST('"+DTOS(DaySub(date(),5))+"' AS DATE)) "
        cQuery+= " 	    OR (CAST(E1_VENCREA AS DATE) = CAST('"+DTOS(DaySub(date(),4))+"' AS DATE))) "
    EndIf*/

    cQuery+= " 	ORDER BY "
    cQuery+= " 	    F2_EMISSAO "

    If Select("QYSF2VD353") <> 0'
		QYSF2VD353->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QYSF2VD353"
    
	While(QYSF2VD353->(!Eof()))

        cTitulo:=AllTrim(QYSF2VD353->E1_NUM)
        cParcela:=AllTrim(QYSF2VD353->E1_PARCELA)
        cDescricao:="Aviso - Titulo "+cTitulo+"-"+cParcela+" em atraso"
        
		AAdd(aDados,{"titulo",cTitulo})
		AAdd(aDados,{"parcela",cParcela})
        AAdd(aDados,{"nomecliente",Upper(AllTrim(QYSF2VD353->A1_NOME))})
		AAdd(aDados,{"saldo",AllTrim(TRANSFORM(QYSF2VD353->E1_SALDO, "@E 999,999,999.99"))})
		AAdd(aDados,{"dtvenc",DTOC(STOD(QYSF2VD353->E1_VENCTO))})
        AAdd(aDados,{"emailcorpo",AllTrim(cEmailCorp)})
        
		U_WorkFlow(cDescricao,AllTrim(QYSF2VD353->A1_EMAIL2)+";"+cEmails,"WFVD353",aDados)
        
        QYSF2VD353->(Dbskip())
    
    EndDo
    
	RpcClearEnv()

Return
