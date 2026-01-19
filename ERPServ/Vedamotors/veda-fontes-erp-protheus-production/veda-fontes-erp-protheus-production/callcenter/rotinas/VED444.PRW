#include "protheus.ch"
#include "topconn.ch"
#include "rwmake.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  TK271END    บAutor  Willian Wamser    บ Data ณ  25/10/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fonte criado para alimentar os registros na SUD010         บฑฑ
ฑฑบDesc.     ณ que estใo com o campo de FNC vazios e alimentar eles.      ฐฑฑ
ฑฑบFonte: TMKA271A.PRW													  ฐฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED444()

    RPCSETENV("01","01")

	//MsgRun("Aguarde, enviando e-mail..","Processando",{|| fExecuta()})
    
    fExecuta()
	
    RpcClearEnv()
    
Return


Static Function fExecuta()

    Local cQuery:=""

    cQuery+= " SELECT "
    cQuery+= "  QI2_FNC,QI2_NCHAMA "
    cQuery+= " FROM "
    cQuery+= " 	QI2010 "
    cQuery+= " WHERE "
    cQuery+= " 	D_E_L_E_T_<>'*' "
    cQuery+= " 	AND "
    cQuery+= " 	QI2_FILIAL='01' "
    cQuery+= " 	AND "
    cQuery+= " 	QI2_CONREA BETWEEN '20211018' AND '20211027' "
    cQuery+= " 	AND "
    cQuery+= " 	QI2_STATUS IN ('3','4') "
    cQuery+= " 	AND "
    cQuery+= " 	(QI2_NCHAMA<>'' AND QI2_NCHAMA IS NOT NULL) "

    If Select("QRYQI2WF") <> 0
        QRYQI2WF->(dbCloseArea())
    EndIf

    TCQUERY cQuery NEW ALIAS "QRYQI2WF"

    While (QRYQI2WF->(!Eof()))

        U_TK271WF(QRYQI2WF->QI2_NCHAMA,3,QRYQI2WF->QI2_FNC)

        QRYQI2WF->(DBSkip())
    EndDo

Return
