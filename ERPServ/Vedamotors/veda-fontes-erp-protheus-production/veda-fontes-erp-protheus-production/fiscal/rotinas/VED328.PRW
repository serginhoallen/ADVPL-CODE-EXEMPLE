#include "rwmake.ch"
#include "Totvs.ch"
#include "Protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED328    บAutor  ณWillian Wamser Rosa    บ Data ณ  24/03/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado para deletar os produtos do tipo ME na CFD010  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED328()
***********************
    Local cPerg:="VED328"
    Local nQtdeReg:=0
    fAjusSX1(cPerg)

    If Pergunte(cPerg,.T.)
        MsgRun("Aguarde, analisando e deletando os produtos ME e PX com FCI..",,{|| nQtdeReg:=fDelete()})
        Aviso("Processamento","Processamento realizado com sucesso! "+cValToChar(nQtdeReg)+" registros foram deletados.",{"Ok"})
    Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  fDelete    บAutor  ณWillian Wamser Rosa  บ Data ณ  24/03/20บ  ฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado para deletar os produtos do tipo ME na CFD010  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/



Static Function fDelete()
    
    Local cQueryCon:= ""
    Local cqueryDel:= ""
    Local nStatusDel:=0
    Local nQtdeReg:=0

    //Consulto para ver se existe registro nos parametros informados.
    cQueryCon+=" SELECT "
    cQueryCon+="	CFD_COD "
    cQueryCon+=" FROM "
    cQueryCon+="    "+RetSqlName("CFD")+" CFD "
    cQueryCon+="    INNER JOIN "+RetSqlName("SB1")+" B1 ON"
	cQueryCon+="        B1.B1_COD = CFD.CFD_COD AND B1.B1_FILIAL = '"+xFilial("SB1")+"' AND B1.D_E_L_E_T_<>'*' "
    cQueryCon+=" WHERE "
	cQueryCon+="    CFD.D_E_L_E_T_<>'*' "
	cQueryCon+="    AND "
	cQueryCon+="    CFD_PERCAL = '"+mv_par01+"' "
    cQueryCon+="    AND "
	cQueryCon+="    B1.B1_TIPO IN ('ME','PX')  "
    cQueryCon+="    AND "
    cQueryCon+="    CFD.CFD_FILIAL = '"+xFilial("CFD")+"' "
    cQueryCon+=" ORDER BY "
    cQueryCon+="    CFD_COD "

    If Select("QRYCON") > 0
        dbSelectARea("QRYCON")
        dbCloseArea()
    Endif
        
    cQueryCon := ChangeQuery(cQueryCon)
    TCQUERY cQueryCon NEW ALIAS "QRYCON"
    nQtdeReg:= QRYCON->(LASTREC())

    //Se tem registro realizo a exclusใo l๓gica.
    If (QRYCON->(!Eof()))

        cqueryDel+=" UPDATE "
	    cqueryDel+="    "+RetSqlName("CFD")+" "
        cqueryDel+=" SET "
    	cqueryDel+="    D_E_L_E_T_='*', "
	    cqueryDel+="    R_E_C_D_E_L_ = CFD.R_E_C_N_O_ "
        cqueryDel+=" FROM "
        cqueryDel+="    "+RetSqlName("CFD")+" CFD "
        cqueryDel+="    INNER JOIN "+RetSqlName("SB1")+" B1 ON "
	    cqueryDel+="        B1.B1_COD = CFD.CFD_COD AND B1.B1_FILIAL = '"+xFilial("SB1")+"' "
        cqueryDel+=" WHERE "
        cqueryDel+="    CFD.CFD_PERCAL = '"+mv_par01+"' "
        cqueryDel+="    AND "
        cqueryDel+="    B1.B1_TIPO IN ('ME','PX') "
        cqueryDel+="    AND "
        cqueryDel+="    CFD.CFD_FILIAL = '"+xFilial("CFD")+"' "
	    cqueryDel+="    AND "
	    cqueryDel+="    CFD.D_E_L_E_T_<>'*' "

        nStatusDel := TCSqlExec(cqueryDel)
   
        if (nStatusDel < 0)
            conout("TCSQLError() " + TCSQLError())
        endif

    EndIf

Return nQtdeReg

Static function fAjusSX1(cPerg)
*******************************
    Local aArea := GetArea()

    U_XPutSx1(cPerg,"01","Perํodo de Cแlculo"	            ,"","","mv_ch1","C",06,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe o periodo do cแlculo para excluํr, exemplo: 022020"},{""},{""})
    
    RestArea(aArea)

Return