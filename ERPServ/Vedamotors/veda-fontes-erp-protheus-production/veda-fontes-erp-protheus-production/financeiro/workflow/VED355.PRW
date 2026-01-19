/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED355    บAutor  Willian Wamser    บ Data ณ  21/08/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para criar workflow de aviso boleto em aberto para  บฑฑ
ฑฑบDesc.     ณ o cliente no dia do vencimento.                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

User Function VED355()
	
	Local cQuery:=""
    Local cTitulo:=""
    Local cParcela:=""
    Local aDados:={}
        
	RPCSETENV("01","01") 
	
	//cEmails:=AllTrim(SuperGetMV("VD352EMAIL",.F.,"/C/D/"))
    cProcess := "WFVD355"
	cStatus  := "WFVD355"
	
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
    cQuery+= " 	    E1_VENCTO,"
    cQuery+= " 	    A1_EMAIL, "
    cQuery+= " 	    E1_NUM "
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
    //cQuery+= " 	    AND	CAST(E1_VENCTO AS DATE) = CAST('"+DTOS(date())+"' AS DATE) "
    cQuery+= " 	    AND (CAST(E1_VENCTO AS DATE) = CAST('"+DTOS(DaySum(date(),3))+"' AS DATE)) "
        
    cQuery+= " 	ORDER BY "
    cQuery+= " 	    F2_EMISSAO "

    If Select("QYSF2VD355") <> 0
		QYSF2VD355->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QYSF2VD355"
    
	While(QYSF2VD355->(!Eof()))

        cTitulo:=AllTrim(QYSF2VD355->E1_NUM)
        cParcela:=AllTrim(QYSF2VD355->E1_PARCELA)
        cDescricao:="Aviso - Vencimento do titulo "+cTitulo+"-"+cParcela
        
		AAdd(aDados,{"titulo",cTitulo})
        AAdd(aDados,{"parcela",cParcela})
        AAdd(aDados,{"nomecliente",lower(AllTrim(QYSF2VD355->A1_NOME))})
		AAdd(aDados,{"saldo",AllTrim(TRANSFORM(QYSF2VD355->E1_SALDO, "@E 999,999,999.99"))})
		//AAdd(aDados,{"nota",AllTrim(QYSF2VD355->F2_DOC)})
        //AAdd(aDados,{"valornt",TRANSFORM(QYSF2VD355->F2_VALFAT, "@E 999,999,999.99")})
		//AAdd(aDados,{"dtvenc",DTOC(STOD(QYSF2VD355->E1_VENCREA))})
        AAdd(aDados,{"dtvenc",DTOC(STOD(QYSF2VD355->E1_VENCTO))})

		U_WorkFlow(cDescricao,AllTrim(QYSF2VD355->A1_EMAIL)+";CPD03@VEDAMOTORS.COM.BR","WFVD355",aDados)
        
        QYSF2VD355->(Dbskip())
    
    EndDo
    
	RpcClearEnv()

Return